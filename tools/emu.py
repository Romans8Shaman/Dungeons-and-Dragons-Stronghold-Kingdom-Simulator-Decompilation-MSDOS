#!/usr/bin/env python3
"""Unicorn 16-bit real-mode harness for differential testing of reconstructed
functions against the original STRONG.EXE code (flattened image, overlays resident).
Load base segment LB=0x1000 (matches Ghidra). Segment values in names (f_SSSS_OOOO)
are load-relative; physical seg = LB+SSSS."""
import struct, random, sys, os
from unicorn import *
from unicorn.x86_const import *
ROOT='/workspace/stronghold_ks'
LB=0x1000
DGROUP=0x1410
SCRATCH_SEG=0xF800   # compiled replacement code lives at F800:0000 (phys 0xF8000)
STACK_SEG=0x9000; STACK_TOP=0xFF00
RET_SEG=0x0050; RET_OFF=0x0000   # sentinel return address (phys 0x500)
MEMSZ=0x110000
SIG={}      # flat phys target -> (nwords, bytemask, is_near)
SCRATCH_FLAT=None  # flat phys base that the scratch window mirrors

def load_image():
    d=open(ROOT+'/analysis/STRONG_FLAT.EXE','rb').read()
    hs=struct.unpack_from('<H',d,8)[0]*16
    img=bytearray(d[hs:])
    nrel=struct.unpack_from('<H',d,6)[0]
    for i in range(nrel):
        off,seg=struct.unpack_from('<HH',d,0x40+4*i)
        a=seg*16+off
        struct.pack_into('<H',img,a,(struct.unpack_from('<H',img,a)[0]+LB)&0xffff)
    return img
_IMG=None
def image():
    """Full physical memory image (MEMSZ) with the flat program at LB:0000."""
    global _IMG
    if _IMG is None:
        m=bytearray(MEMSZ); im=load_image(); m[LB*16:LB*16+len(im)]=im; _IMG=m
    return _IMG

import os as _os
TF_CLEAR=_os.environ.get('EMU_KEEP_TF','')==''   # r16z: set EMU_KEEP_TF=1 for the old behaviour

class TraceBuf:
    """r16z: memory-bounded call/int/port trace. Keeps the first KEEP events as a list (for
    DIFF reports) and a running SHA-1 over the repr of every event plus the count, so two traces
    compare equal exactly when the full event sequences are equal (up to SHA-1 collisions).
    A trial that does millions of OUTs no longer holds millions of tuples (filter runs hit 4 GB+)."""
    KEEP=4000
    def __init__(s):
        import hashlib
        s.head=[]; s.n=0; s.h=hashlib.sha1()
    def append(s,e):
        if e[0]=='call' and e[2]:
            # same normalisation difftest applied afterwards: far pointers into the stack -> 'STK'
            w=list(e[2])
            for q in range(len(w)-1):
                if w[q+1]==STACK_SEG and 0xE000<=w[q]<=STACK_TOP: w[q]='STK'
            e=(e[0],e[1],tuple(w))
        if s.n<s.KEEP: s.head.append(e)
        s.h.update(repr(e).encode()); s.n+=1
    def __len__(s): return s.n
    def __eq__(s,o): return isinstance(o,TraceBuf) and s.n==o.n and s.h.digest()==o.h.digest()
    def __ne__(s,o): return not s.__eq__(o)
    def __getitem__(s,k): return s.head[k]
    def __iter__(s): return iter(s.head)

class Run:
    def __init__(s, mem, budget=2_000_000, inport=None, watch=(), mock=None, cover=None, stkalias=None, keys=None):
        s.mu=Uc(UC_ARCH_X86, UC_MODE_16)
        s.mu.mem_map(0, 0x200000)
        s.mu.mem_write(0, bytes(mem))
        s.trace=TraceBuf(); s.budget=budget; s.n=0; s.err=None
        s.inval=0
        # r16z: optional keyboard feed (audit option --keys): int 16h AH=0/10h returns these
        # keys in order, then Enter (0x1c0d); without it every int returns AX=0 as before
        s.keys=list(keys) if keys is not None else None
        s.mock=mock   # None or random.Random: mocked callees return random AX/DX
        s.mu.hook_add(UC_HOOK_INTR, s._intr)
        for a in watch: s.mu.hook_add(UC_HOOK_CODE, s._watch, None, a, a)
        s.cov=set()
        if cover: s.mu.hook_add(UC_HOOK_CODE, lambda mu,a,sz,u: s.cov.add(a), None, cover[0], cover[1]-1)
        s.mu.hook_add(UC_HOOK_INSN, s._in, None, 1, 0, UC_X86_INS_IN)
        s.mu.hook_add(UC_HOOK_INSN, s._out, None, 1, 0, UC_X86_INS_OUT)
        # audit only (r16o): stkalias=(lo,hi) code range. Every explicit memory operand of an
        # instruction executed in that range is checked; if it reaches the live stack at or above SP
        # (this function's own frame and argument slots) through a segment value other
        # than the stack segment, it is logged (= a random far pointer aliasing the call stack).
        # Uses a code hook only (memory-access hooks perturb unicorn 2.1.4 in 16-bit mode).
        s.alias=[]
        # r16v: a 3rd element 'callees' (--stk-filter-callees) limits the checked window to the
        # frames built after entry (current SP up to the entry SP), which are the only ones whose layout
        # depends on the compiler; the harness-built argument frame above is identical on both sides.
        s.stk_entry_only = bool(stkalias and len(stkalias)>2 and stkalias[2]=='callees'); s.sp_entry=None
        if stkalias: s.mu.hook_add(UC_HOOK_CODE, s._stkchk, None, stkalias[0], stkalias[1]-1)
    _dis={}
    _md=None
    _R16={'ax':UC_X86_REG_AX,'bx':UC_X86_REG_BX,'cx':UC_X86_REG_CX,'dx':UC_X86_REG_DX,'si':UC_X86_REG_SI,
          'di':UC_X86_REG_DI,'bp':UC_X86_REG_BP,'sp':UC_X86_REG_SP,'ds':UC_X86_REG_DS,'es':UC_X86_REG_ES,
          'ss':UC_X86_REG_SS,'cs':UC_X86_REG_CS,'fs':UC_X86_REG_FS,'gs':UC_X86_REG_GS}
    def _stkchk(s,mu,addr,size,u):
        # r16z: for an undecodable instruction unicorn reports a bogus size (e.g. ~3.9e9);
        # reading that much allocated GBs per call (the filter runs' OOM). x86 instructions are <= 15 bytes.
        if size>15: size=15
        code=bytes(mu.mem_read(addr,size)); key=(addr,code)
        ops=Run._dis.get(key)
        if ops is None:
            import capstone
            from capstone import x86 as cx
            # r16z: one shared disassembler (a new Cs per instruction leaked GBs in filter runs)
            md=Run._md
            if md is None: md=Run._md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16); md.detail=True
            ops=[]
            ins=next(md.disasm(code,addr),None)
            if ins is not None and ins.mnemonic!='lea':
                for o in ins.operands:
                    if o.type!=cx.X86_OP_MEM: continue
                    m=o.mem; b=ins.reg_name(m.base) if m.base else None; ix=ins.reg_name(m.index) if m.index else None
                    sg=ins.reg_name(m.segment) if m.segment else ('ss' if b in ('bp','sp') else 'ds')
                    acc=('W' if o.access & capstone.CS_AC_WRITE else '')+('R' if o.access & capstone.CS_AC_READ else '')
                    ops.append((sg,b,ix,m.disp,o.size,acc or '?',ins.mnemonic+' '+ins.op_str))
            Run._dis[key]=ops
        for sg,b,ix,disp,sz,acc,txt in ops:
            # r16w: random bytes run as code can decode to 32-bit forms (fs:/gs:, eax...);
            # registers outside the 16-bit set are skipped instead of crashing the run
            if sg not in Run._R16 or (b and b not in Run._R16) or (ix and ix not in Run._R16): continue
            sv=mu.reg_read(Run._R16[sg])
            if sv==STACK_SEG: continue
            off=disp+(mu.reg_read(Run._R16[b]) if b else 0)+(mu.reg_read(Run._R16[ix]) if ix else 0)
            lin=sv*16+(off&0xffff)
            # live frame only: from the current SP (this function's locals, saved registers,
            # return address) up to its argument slots; dead stack below SP is not counted
            hi_=STACK_SEG*16+(s.sp_entry-1 if (s.stk_entry_only and s.sp_entry) else 0xFFFF)
            if STACK_SEG*16+mu.reg_read(UC_X86_REG_SP)<=lin+sz-1 and lin<=hi_ and len(s.alias)<8:
                s.alias.append((acc,hex(addr),txt,'%04x:%04x'%(sv,off&0xffff),hex(lin)))
    def _code(s,mu,addr,size,u):
        s.n+=1
        if s.n>s.budget: s.err='budget'; mu.emu_stop()
    def _watch(s,mu,addr,size,u):
        sp=mu.reg_read(UC_X86_REG_SP); ss=mu.reg_read(UC_X86_REG_SS)
        if SCRATCH_FLAT is not None and SCRATCH_SEG*16<=addr<SCRATCH_SEG*16+0x10000:
            addr=SCRATCH_FLAT+addr-SCRATCH_SEG*16
        nw,mask,near=SIG.get(addr,(0,None,False))
        w=struct.unpack('<%dH'%nw,bytes(mu.mem_read(ss*16+sp+(2 if near else 4),2*nw)))
        if mask: w=tuple(x&m for x,m in zip(w,mask))
        s.trace.append(('call',addr,w))
        if s.mock is not None:
            r=s.mock
            ax=r.choice((0,1,2,0xffff,r.randrange(0,40),r.randrange(0,0x10000),r.randrange(0,256),r.randrange(0,256)))
            dx=r.choice((0,r.randrange(0,0x10000)))
            mu.reg_write(UC_X86_REG_AX,ax); mu.reg_write(UC_X86_REG_DX,dx)
            if near:
                ip=struct.unpack('<H',bytes(mu.mem_read(ss*16+sp,2)))[0]
                mu.reg_write(UC_X86_REG_SP,(sp+2)&0xffff); mu.reg_write(UC_X86_REG_IP,ip)
            else:
                ip,cs=struct.unpack('<HH',bytes(mu.mem_read(ss*16+sp,4)))
                mu.reg_write(UC_X86_REG_SP,(sp+4)&0xffff)
                mu.reg_write(UC_X86_REG_CS,cs); mu.reg_write(UC_X86_REG_IP,ip)
    def _intr(s,mu,intno,u):
        r=[mu.reg_read(x) for x in (UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_CX,UC_X86_REG_DX,UC_X86_REG_DS,UC_X86_REG_ES,UC_X86_REG_SI,UC_X86_REG_DI)]
        s.trace.append(('int',intno,tuple(r)))
        # return CF=0 via IRET frame flags on stack (unicorn already pushed? no: real-mode INTR hook replaces the int)
        # deterministic response: AX=0, clear carry
        ax=0
        if intno==0x16 and s.keys is not None and (r[0]>>8) in (0,0x10):
            ax=s.keys.pop(0) if s.keys else 0x1c0d
        mu.reg_write(UC_X86_REG_AX, ax)
        fl=mu.reg_read(UC_X86_REG_EFLAGS)
        # r16z (PROOF part 20): the game never runs with the trace flag. TF can only come from an
        # IRET/POPF of random stack data (trials start with FLAGS 0x0202). The first single-step trap
        # is still recorded as an event, then TF is cleared, so there is no trap after every
        # instruction (that made traces depend on instruction counts). Same on both sides.
        if intno==1 and TF_CLEAR: fl&=~0x100
        mu.reg_write(UC_X86_REG_EFLAGS, fl & ~1)
    def _in(s,mu,port,size,u):
        s.inval^=0xffff
        s.trace.append(('in',port,size))
        return s.inval & (0xff if size==1 else 0xffff)
    def _out(s,mu,port,size,val,u):
        s.trace.append(('out',port,size,val))
    def call(s, seg, off, args_words, regs=None, near_ret=None):
        mu=s.mu
        sp=STACK_TOP
        words=list(args_words)+[]
        # push args right-to-left => memory order = args in order above return address
        frame=([RET_OFF,RET_SEG] if near_ret is None else [near_ret])+words
        sp-=2*len(frame); s.sp_entry=sp
        mu.mem_write(STACK_SEG*16+sp, struct.pack('<%dH'%len(frame),*frame))
        if near_ret is None:
            stop=RET_SEG*16+RET_OFF
        else:
            stop=seg*16+near_ret
        mu.mem_write(stop, b'\xf4')
        mu.reg_write(UC_X86_REG_SS, STACK_SEG); mu.reg_write(UC_X86_REG_SP, sp)
        mu.reg_write(UC_X86_REG_DS, LB+DGROUP); mu.reg_write(UC_X86_REG_ES, LB+DGROUP)
        mu.reg_write(UC_X86_REG_BP, 0x1234); mu.reg_write(UC_X86_REG_SI, 0x5a5a); mu.reg_write(UC_X86_REG_DI, 0xa5a5)
        mu.reg_write(UC_X86_REG_EFLAGS, 0x0202)
        for k,v in (regs or {}).items(): mu.reg_write(k,v)
        mu.reg_write(UC_X86_REG_CS, seg); mu.reg_write(UC_X86_REG_IP, off)
        try:
            mu.emu_start(seg*16+off, stop, count=s.budget)
        except UcError as e:
            s.err='uc:%s cs:ip=%04x:%04x'%(e, mu.reg_read(UC_X86_REG_CS), mu.reg_read(UC_X86_REG_IP))
        cs=mu.reg_read(UC_X86_REG_CS); ip=mu.reg_read(UC_X86_REG_IP)
        if s.err is None and cs*16+ip!=stop: s.err='budget'
        out={k:mu.reg_read(r) for k,r in (('ax',UC_X86_REG_AX),('dx',UC_X86_REG_DX),('si',UC_X86_REG_SI),('di',UC_X86_REG_DI),('bp',UC_X86_REG_BP),('ds',UC_X86_REG_DS),('sp',UC_X86_REG_SP),('ss',UC_X86_REG_SS))}
        out['cf']=mu.reg_read(UC_X86_REG_EFLAGS)&1
        for k,r in (('bx',UC_X86_REG_BX),('cx',UC_X86_REG_CX),('es',UC_X86_REG_ES)): out[k]=mu.reg_read(r)   # r16z: difftest --cmp-regs   # r16z: carry at return (used only by difftest --cmp-dxcf)
        out['sp_delta']=out['sp']-sp+(2 if near_ret is not None else 0)
        return out
    def mem(s): return s.mu.mem_read(0, MEMSZ)
