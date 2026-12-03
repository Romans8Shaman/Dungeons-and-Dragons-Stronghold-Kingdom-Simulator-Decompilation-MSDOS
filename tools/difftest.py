#!/usr/bin/env python3
"""difftest.py ORIG(SSSS:OOOO load-relative) OBJ... [--name x_SSSS_OOOO] [--trials N] [--ret void|ax|dxax] [--nargs N]
Runs the original function and the compiled replacement on identical randomized
states and compares: return regs, preserved regs (si,di,bp,ds), SP balance,
interrupt/port trace, and all memory except the callee's own stack frame."""
import sys, os, struct, random, argparse, json, gc
sys.path.insert(0, os.path.dirname(__file__))
import emu, omf
import numpy as np

def seg_code_end(seg):
    import json
    o=json.load(open(os.path.join(emu.ROOT,'analysis/overlays.json')))
    for ov in o['overlays']:
        if ov['flatseg']==seg: return ov['codesize']
    for (s_,mx,fl,mn) in o['segs']:
        if s_==seg and fl==1: return mx
    return None
def place(objs, name, seg=None):
    """Link objs to run in a scratch copy of segment `seg` (code appended after the
    segment's original code). Returns (window bytes 64K, entry offset)."""
    end=seg_code_end(seg) if seg is not None else None
    if end is None: end=0xC000
    base=((end+15)&~15)+16     # [end, end+16) is free for the near-return hlt
    r=omf.link(list(objs)+[os.path.join(emu.ROOT,'build/wchelp.obj')], base_off=base)
    code=bytearray(r['code'])

    for at,t in r['segfix']:
        if t[0]=='far': v=emu.LB+t[1]
        elif t[0]=='dg': v=emu.LB+emu.DGROUP
        elif t[0]=='code': v=emu.SCRATCH_SEG
        struct.pack_into('<H',code,at-base,(struct.unpack_from('<H',code,at-base)[0]+v)&0xffff)
    pubs=r['publics']
    if name not in pubs and '_'+name in pubs: name='_'+name
    img=emu.image()
    win=bytearray(img[(emu.LB+seg)*16:(emu.LB+seg)*16+0x10000]) if seg is not None else bytearray(0x10000)
    win+=bytes(0x10000-len(win))
    # relocate near-self references? original code copy uses cs-relative only; far self refs point to flat copy (fine)
    assert base+len(code)<=0x10000,'code too large for scratch window'
    win[base:base+len(code)]=code
    return win, pubs[name]

def nargs_of(seg,off,img,near=False):
    # scan disassembly for max [bp+N]
    import capstone,re
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
    lin=(emu.LB+seg)*16+off; mx=4
    for ins in md.disasm(bytes(img[lin:lin+4000]),0):
        for m in re.finditer(r'\[bp \+ (0x[0-9a-f]+|\d+)\]',ins.op_str):
            v=int(m.group(1),0)
            if v<64: mx=max(mx,v+(4 if (ins.mnemonic in ('les','lds') or 'dword' in ins.op_str) else 1 if 'byte' in ins.op_str else 2))
        if ins.mnemonic in ('retf','ret','iret') : break
    base=4 if near else 6
    n=max(0,(mx-base+1)//2)
    # Ghidra's parameter list (byte sizes) as a floor
    try:
        for l in open(os.path.join(emu.ROOT,'ghidra_out/data_%s.tsv'%os.environ.get('GV','v3'))):
            if l.startswith('F\t'):
                p=l.rstrip('\n').split('\t')
                sg,of=[int(x,16) for x in p[1].split(':')]
                if sg-emu.LB==seg and of==off:
                    tot=sum(int(x) for x in p[5].split(',') if x)
                    n=max(n,(tot+1)//2); break
    except FileNotFoundError: pass
    return n

VALS=[0,1,2,3,-1,-2,4,5,7,8,10,15,16,0x7f,0x80,0xff,0x100,0x7fff,-0x8000,100,200,319,199]
def rarg(rng):
    c=rng.random()
    if c<0.55: return rng.choice(VALS)&0xffff
    if c<0.8: return rng.randrange(0,64)
    return rng.randrange(0,0x10000)

def ptrbase(oseg):
    # r16s: see run_trial
    if PTRHI: return 0xB000
    if oseg is None: return 0x8000
    import json
    for o in json.load(open(os.path.join(emu.ROOT,'analysis/overlays.json')))['overlays']:
        if o['flatseg']==oseg:
            lo=(emu.LB+oseg)*16
            if lo<0x90000 and lo+o['codesize']>0x80000: return 0xB000
    return 0x8000
PTRHI=False
DEEP=None
OVL_CODE_LO=(0x1000+0x1e00)*16
PLANT=None
KEYS=False
KEYSET=None  # r16z: --key-set V|W|...: keystrokes drawn from these scan/ASCII words
CMPDXCF=False   # r16z: --cmp-dxcf
CMPREGS=False   # r16z: --cmp-regs
def run_trial(img, oseg, ooff, code, coff, nargs, rng, randglob, retkind, budget, watch=(), mock=False, cov=None, near=False, stkalias=False):
    mem=bytearray(img)
    # random data region for pointer args
    rnd=bytes(rng.getrandbits(8) for _ in range(0x1000))
    # r16s: the random pointer-data region (normally phys 0x80000-0x8ffff, segs 8000-8f00)
    # lies on top of the flat image's last overlays (flat segs 6f7b, 73f0, 77fd, phys 0x7f7b0-0x87930),
    # so testing a function in those overlays ran random bytes instead of the original code.
    # For such functions only, the region moves to phys 0xb0000 (segs b000-bf00). Same RNG draws;
    # every other function is tested exactly as before.
    pb=ptrbase(oseg)
    for k in range(16): mem[pb*16+k*0x1000:pb*16+0x1000+k*0x1000]=rnd
    if DEEP and randglob:
        # audit mode (r14): randomize whole data segments so far-pointer chases and
        # table walks reach non-zero data. Stricter than the default; not used for counting.
        for lo,hi in DEEP:
            r=rng.randbytes(hi-lo)
            if rng.random()<0.5: r=bytes(x&3 for x in r)
            mem[lo:hi]=r
    if randglob:
        for a in randglob:
            if rng.random()<0.5:
                v=rng.getrandbits(8) if rng.random()<0.5 else rng.choice((0,1,2,0xff))
                # r16q: the flat image puts the overlay code (ov28 at flat 1e00 onward,
                # phys 0x2e000+) inside DGROUP's 64K window, so a "global" read by a callee there
                # is really a read of overlay code; randomizing it rewrote callee code (both sides
                # then ran garbage). Same RNG draws, but code bytes are left alone.
                if a<OVL_CODE_LO: mem[a]=v
    args=[]
    while len(args)<nargs:
        if rng.random()<0.15 and len(args)+2<=nargs:
            args+= [rng.randrange(0,0xff0), pb+rng.randrange(0,16)*0x100]
        else: args.append(rarg(rng))
    if PLANT:
        # audit only (r16q, --plant): steer trials into rarely reached branches by
        # writing chosen words (pK=V: at offset K of every far-pointer arg; dA=V: DGROUP word A).
        ptrs=[(args[i],args[i+1]) for i in range(len(args)-1) if pb<=args[i+1]<pb+0x1000 and args[i]<0xff0]
        for kind,k,vr in PLANT:
            req=kind.startswith('!'); kind=kind.lstrip('!')
            # r16z rule (18:09 ET): a plant marked required (!) is applied in every trial;
            # its value must still be a random range or choice (checked at parse time)
            if rng.random()<0.3 and not req: continue
            v=rng.choice(vr[1:]) if vr[0]=='|' else vr[0] if len(vr)==1 else rng.randint(vr[0],vr[1])
            if kind=='d': mem[(emu.LB+0x1410)*16+k:(emu.LB+0x1410)*16+k+2]=v.to_bytes(2,'little')
            elif kind=='a': mem[k:k+2]=v.to_bytes(2,'little')
            elif kind=='f': mem[k>>16:(k>>16)+(k&0xffff)]=bytes([v&0xff])*(k&0xffff)  # r16z: fPHYS<<16|LEN=V fills LEN bytes at phys PHYS with byte V
            elif kind=='r':
                if k<len(args): args[k]=v
            else:
                for o,sg in ptrs: mem[sg*16+o+k:sg*16+o+k+2]=v.to_bytes(2,'little')
    # both runs see the same bytes in the scratch window (random far pointers can reach it)
    mem[emu.SCRATCH_SEG*16:emu.SCRATCH_SEG*16+0x10000]=code
    mem2=bytearray(mem)
    ms=rng.randrange(1<<30)
    # r16v: --stk-filter-callees checks every instruction executed (the function and all its
    # callees, both sides), not only the function's own code
    sa_o=ALLCODE if STKCALLEES else COVR; sa_c=ALLCODE if STKCALLEES else (emu.SCRATCH_SEG*16,emu.SCRATCH_SEG*16+0x10000)
    keys=None
    if KEYSET:
        # audit option --key-set (r16z): random sequence (0-12 keys) from the given words,
        # identical for both sides (own RNG)
        kr=random.Random(ms^0x5eed); keys=[kr.choice(KEYSET) for _ in range(kr.randrange(0,13))]
    elif KEYS:
        # audit option --keys (r16z): the same random keystrokes for both sides (own RNG, so
        # the trial data are unchanged): printable keys, Backspace, sometimes Esc, then Enter
        kr=random.Random(ms^0x5eed); keys=[]
        for _ in range(kr.randrange(0,90)):
            c=kr.random()
            keys.append(0x0e08 if c<0.15 else 0x011b if c<0.17 else kr.choice((0x1e61,0x3062,0x0231,0x3920,0x1c0d if kr.random()<0.05 else 0x1f73,kr.randrange(0,0x10000))))
    a=emu.Run(mem,budget,watch=watch,mock=random.Random(ms) if mock else None,cover=COVR,stkalias=sa_o if stkalias else None,keys=keys); nr=seg_code_end(oseg) if near else None
    ra=a.call(emu.LB+oseg,ooff,args,near_ret=nr)
    b=emu.Run(mem2,budget,watch=watch,mock=random.Random(ms) if mock else None,stkalias=sa_c if stkalias else None,keys=keys); rb=b.call(emu.SCRATCH_SEG,coff,args,near_ret=nr)
    if cov is not None: cov|=a.cov
    diffs=[]
    if stkalias and (a.alias or b.alias):
        # audit only (--stk-filter): a random far pointer wrote into the call stack through a
        # non-SS segment; frame layouts differ between compilers, so the trial is excluded.
        STKLOG.append((args,a.alias,b.alias)); return 'stkalias',args,[]
    if a.err or b.err:
        if a.err=='budget' and b.err=='budget': return 'budget',args,[]
        if a.err!=b.err: diffs.append(('err',a.err,b.err))
    keys=['si','di','bp','ds','sp_delta']
    if retkind in ('ax','dxax'): keys.append('ax')
    if retkind=='al': 
        if ra['ax']&0xff!=rb['ax']&0xff: diffs.append(('al',ra['ax'],rb['ax']))
    if retkind=='dxax': keys.append('dx')
    # r16z: opt-in --cmp-dxcf also compares DX and the carry flag at return (both sides), for
    # functions whose callers read DX or CF (register-convention routines, long/far returns)
    if CMPDXCF:
        for k in (('dx',) if CMPDXCF=='dx' else ('dx','cf')):
            if k not in keys: keys.append(k)
    # --cmp-regs (r16z): also BX, CX and ES, for register-convention routines whose callers
    # keep using them (e.g. the 0403 overlay-manager helpers)
    if CMPREGS:
        for k in ('bx','cx','es'):
            if k not in keys: keys.append(k)
    for k in keys:
        if ra[k]!=rb[k]: diffs.append((k,ra[k],rb[k]))
    # far pointers into the stack (address of a local) legitimately differ in offset between
    # compilers' frame layouts: compare them as 'STK'
    def ntr(tr):
        o=[]
        for e in tr:
            if e[0]=='call' and e[2]:
                w=list(e[2])
                for q in range(len(w)-1):
                    if w[q+1]==emu.STACK_SEG and 0xE000<=w[q]<=emu.STACK_TOP: w[q]='STK'
                e=(e[0],e[1],tuple(w))
            o.append(e)
        return o
    # r16z: emu.TraceBuf already applies this normalisation as events arrive
    if not isinstance(a.trace,emu.TraceBuf): a.trace=ntr(a.trace); b.trace=ntr(b.trace)
    if a.trace!=b.trace:
        k=0
        while k<min(len(a.trace),len(b.trace),emu.TraceBuf.KEEP) and a.trace[k]==b.trace[k]: k+=1
        diffs.append(('trace@%d/%d/%d'%(k,len(a.trace),len(b.trace)),a.trace[max(0,k-1):k+3],b.trace[max(0,k-1):k+3]))
    ma=np.frombuffer(a.mem(),np.uint8).copy(); mb=np.frombuffer(b.mem(),np.uint8).copy()
    if nr is not None:
        # r16z: near functions return onto a hlt that emu.call writes at seg:code_end of the
        # original's segment (and of the scratch segment for the C); that harness byte is not a
        # memory write of either function, so it is reset to the trial's starting byte on both sides
        x=(emu.LB+oseg)*16+nr; ma[x]=mb[x]=mem[x]
    if DEEP:
        # audit mode only: a random far pointer that lands on the code under test makes either side
        # rewrite its own instructions; such a trial says nothing about the C, so it is not counted
        lo=emu.SCRATCH_SEG*16; olo=(emu.LB+oseg)*16
        if nr is not None: mb[lo+nr]=code[nr]   # r16z: the C side's near-return hlt (harness byte)
        if (ma[lo:lo+0x10000].tobytes()!=bytes(code) or mb[lo:lo+0x10000].tobytes()!=bytes(code)
                or ma[olo:olo+0x10000].tobytes()!=bytes(mem[olo:olo+0x10000])):
            # r16z: compared with the trial's own starting bytes (not the pristine image): the
            # 64K window after the code can hold data segments that --deep itself randomized, which
            # made every trial of such functions (e.g. 663c:215a) look self-modifying
            return 'budget',args,[]
    # exclude: stack below entry sp (callee frames), scratch code
    # the whole call stack (callee frames + its own argument slots) is callee-owned under cdecl
    sp0=emu.STACK_SEG*16+emu.STACK_TOP
    ma[emu.STACK_SEG*16:sp0]=0; mb[emu.STACK_SEG*16:sp0]=0
    ma[emu.SCRATCH_SEG*16:emu.SCRATCH_SEG*16+0x10000]=0; mb[emu.SCRATCH_SEG*16:emu.SCRATCH_SEG*16+0x10000]=0
    nz=np.nonzero(ma!=mb)[0]
    if len(nz): diffs.append(('mem',[(hex(int(x)),int(ma[x]),int(mb[x])) for x in nz[:6]],len(nz)))
    return ('ok' if not diffs else 'DIFF'),args,diffs

COVR=None
STKLOG=[]
STKCALLEES=False
ALLCODE=(0,0x200000,'callees')
NEAR_RET=None
SIG=emu.SIG   # phys addr -> (nwords, bytemask list)
def resolve_jmp(img,a):
    # follow stub jmp far
    if img[a]==0xea:
        o_,s_=struct.unpack_from('<HH',img,a+1); return s_*16+o_
    return a
def callee_bytemask(img,a,nw,near=False):
    import capstone,re
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
    a=resolve_jmp(img,a)
    used={}
    for ins in md.disasm(bytes(img[a:a+3000]),0):
        for m in re.finditer(r'(byte|word|dword) ptr (?:ss:)?\[bp \+ (0x[0-9a-f]+|\d+)\]',ins.op_str):
            n=int(m.group(2),0); used.setdefault(n,set()).add(m.group(1))
        if ins.mnemonic in ('retf','iret'): break
    mask=[]
    for w in range(nw):
        off=(4 if near else 6)+2*w
        kinds=used.get(off,set())
        mask.append(0x00ff if kinds=={'byte'} and (off+1) not in used else 0xffff)
    return mask
def is_near_fn(phys):
    func_size(0,0)
    return NEARFN.get(phys,False)
def orig_callees(img,oseg,ooff,size=0x3000,_c={}):
    """Callees of the original function (resolved through stubs) with arg word counts
    from the caller's stack cleanup. Fills SIG; returns list of watch addresses
    (flat targets plus their scratch-window mirrors)."""
    k=(oseg,ooff)
    if k in _c: return _c[k]
    import capstone
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
    segp=(emu.LB+oseg)*16
    lin=segp+ooff; out=set()
    ins_l=list(md.disasm(bytes(img[lin:lin+size]),ooff))
    for i,ins in enumerate(ins_l):
        tgt=None
        if ins.mnemonic=='lcall' and ins.bytes[0]==0x9a:
            o_,s_=struct.unpack_from('<HH',ins.bytes,1); tgt=resolve_jmp(img,s_*16+o_)
        elif ins.mnemonic=='call' and ins.bytes[0]==0xe8:
            tgt=segp+int(ins.op_str,0)
        if tgt is None: continue
        out.add(tgt)
        nb=0; j=i+1
        if j<len(ins_l) and ins_l[j].mnemonic=='add' and ins_l[j].op_str.startswith('sp, '):
            nb=int(ins_l[j].op_str[4:],0)
        else:
            while j<len(ins_l) and ins_l[j].mnemonic=='pop' and ins_l[j].op_str=='cx': nb+=2; j+=1
        nw=nb//2
        if tgt in SIG: nw=max(nw,SIG[tgt][0])
        SIG[tgt]=(nw,None,False)
    # Borland RTL register-arg helpers (LXMUL@, LXLSH@, ...) in resident seg 0000: no stack
    # args at any site -> not observable as calls (Watcom inlines/uses its own helpers); run them.
    rtl_end=(emu.LB+0x301)*16
    out={a for a in out if not (emu.LB*16<=a<rtl_end and SIG[a][0]==0)}
    for a in out:
        nw,_,_=SIG[a]; near=is_near_fn(a)
        SIG[a]=(nw,callee_bytemask(img,a,nw,near),near)
    w=set(out)
    for a in out:
        if segp<=a<segp+0x10000: w.add(emu.SCRATCH_SEG*16+a-segp)
    _c[k]=sorted(w); return _c[k]

NEARFN={}
def func_size(oseg,ooff,_m={}):
    if not _m:
        import glob
        f=sorted(glob.glob(os.path.join(emu.ROOT,'ghidra_out','funcs_v*.tsv')))[-1]
        for l in open(f):
            a,lin,sz,nm,cc=l.rstrip('\n').split('\t')
            sg,of=[int(x,16) for x in a.split(':')]
            _m[(sg-emu.LB)*16+of]=int(sz)
            NEARFN[sg*16+of]='near' in cc
    # function extent: Ghidra body size, but use distance to next function start as upper bound
    k=oseg*16+ooff
    return max(_m.get(k,0x400),16)+8

def globals_read(img,oseg,ooff,nargs):
    """addresses in DGROUP read by orig on a default run"""
    from unicorn import UC_HOOK_MEM_READ
    rng=random.Random(1); reads=set()
    for t in range(4):
        mem=bytearray(img); r=emu.Run(mem,300000)
        lo=(emu.LB+emu.DGROUP)*16
        def h(mu,acc,addr,size,val,u):
            if lo<=addr<lo+0x10000:
                for k in range(size): reads.add(addr+k)
        r.mu.hook_add(UC_HOOK_MEM_READ,h)
        r.call(emu.LB+oseg,ooff,[rarg(rng) for _ in range(nargs)],near_ret=NEAR_RET)
    return sorted(reads)

def _rss_guard(cap_mb):
    """r16z: memory guard for long audit runs. A watchdog thread reads this process's RSS
    every second and exits with status 3 (printing RSS-CAP) when it passes cap_mb, so a runaway
    trial cannot take the box's memory. Set with --rss-cap-mb or DIFFTEST_RSS_CAP_MB."""
    import threading, time
    pg=os.sysconf('SC_PAGE_SIZE')
    def w():
        while True:
            try: rss=int(open('/proc/self/statm').read().split()[1])*pg>>20
            except Exception: rss=0
            if rss>cap_mb:
                sys.stdout.write('RSS-CAP %d MB > %d MB, aborted\n'%(rss,cap_mb)); sys.stdout.flush(); os._exit(3)
            time.sleep(1)
    threading.Thread(target=w,daemon=True).start()
# ---- r16z (PROOF part 22): narrow return-address exclusion (--ret-filter, audit only) ----
RECORD=[]; RECS=[]; _KNOWN=[None]
_RG=None
def _rec_init_patch():
    from unicorn import UC_HOOK_CODE
    from unicorn.x86_const import (UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_CX,UC_X86_REG_DX,UC_X86_REG_SI,
        UC_X86_REG_DI,UC_X86_REG_ES,UC_X86_REG_SP,UC_X86_REG_BP,UC_X86_REG_DS,UC_X86_REG_SS,UC_X86_REG_EFLAGS)
    RG=(UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_CX,UC_X86_REG_DX,UC_X86_REG_SI,UC_X86_REG_DI,UC_X86_REG_ES,UC_X86_REG_SP,UC_X86_REG_BP,UC_X86_REG_DS,UC_X86_REG_SS)
    orig=emu.Run.__init__
    def init(s,*a,**k):
        orig(s,*a,**k)
        if not RECORD: return
        L=[]; RECS.append(L); ex=list(RECEX)
        def hk(mu,addr,size,u):
            if len(L)>=400000: return
            for lo,hi in ex:
                if lo<=addr<hi: return
            L.append((addr,tuple(mu.reg_read(x) for x in RG),bytes(mu.mem_read(addr,size))))
        s.mu.hook_add(UC_HOOK_CODE,hk)
    emu.Run.__init__=init
RECEX=[]
REGN=('ax','bx','cx','dx','si','di','es','sp','bp','ds','ss')
def _known():
    if _KNOWN[0] is None:
        import fnextent; k=set()
        for l in open('/workspace/stronghold_ks/analysis/status_r15.tsv'):
            n=l.split('\t')[0]
            if not n.startswith('x_'): continue
            try:
                base=(emu.LB+int(n[2:6],16))*16
                for o in (fnextent.reach(n) or []): k.add(base+o)
            except Exception: pass
        _KNOWN[0]=k
    return _KNOWN[0]
def retaddr_check(oseg,ooff,covr,coff,csize,name):
    """True only when (a) both runs agree on every instruction and register outside own code up to
    the first divergence, which is at the same instruction on both sides; (b) the previous
    instruction read the stack (pop/popa/iret/retf, or an SS-based [bp]/[sp] operand) and every
    register that differs holds the function's own code address: CS (orig LB+seg vs C SCRATCH_SEG) or
    a return IP inside the function (orig extent vs C code); (c) that instruction lies outside
    every known function's instructions (random code reached through a random pointer)."""
    import capstone
    if len(RECS)<2: return False,'no-record'
    A,B=RECS[0],RECS[1]; i=0; n=min(len(A),len(B))
    while i<n and A[i]==B[i]: i+=1
    if i>=n or i==0: return False,'no-divergence-in-record i=%d'%i
    if A[i][0]!=B[i][0] or A[i][2]!=B[i][2]: return False,'a:address-diverges i=%d %05x/%05x'%(i,A[i][0],B[i][0])
    pa,pb=A[i-1],B[i-1]
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16); md.detail=False
    ins=list(md.disasm(pa[2],pa[0]))
    txt=(ins[0].mnemonic+' '+ins[0].op_str) if ins else '?'
    stk=bool(ins) and (ins[0].mnemonic.rstrip('wd') in ('pop','popa','popal','iret','retf','les','lds') and ('[' not in ins[0].op_str or 'bp' in ins[0].op_str or 'ss:' in ins[0].op_str)
        or ('[' in ins[0].op_str and ('bp' in ins[0].op_str or 'sp' in ins[0].op_str or 'ss:' in ins[0].op_str) and not any(x+':' in ins[0].op_str for x in ('es','ds','cs'))))
    if not stk: return False,'b:not-a-stack-read %05x %s'%(pa[0],txt)
    ocs=emu.LB+oseg; diffs=[]
    for k,(x,y) in enumerate(zip(A[i][1],B[i][1])):
        if x==y: continue
        cs_ok=(x==ocs and y==emu.SCRATCH_SEG)
        ip_ok=(covr[0]<=ocs*16+x<covr[1] and coff<=y<coff+csize)
        if not (cs_ok or ip_ok): return False,'b:value %s %04x/%04x is not own code address (after %05x %s)'%(REGN[k],x,y,pa[0],txt)
        diffs.append('%s=%04x/%04x(%s)'%(REGN[k],x,y,'CS' if cs_ok else 'IP'))
    if not diffs: return False,'b:no-register-differs'
    pr=ptrbase(oseg)*16
    if pr<=pa[0]<pr+0x10000: where='random pointer-data region'   # bytes there are random in every trial
    elif pa[0] in _known(): return False,'c:stack read at %05x is a known function instruction'%pa[0]
    else: where='outside every known function'
    return True,'i=%d read %05x "%s" (%s) -> %s'%(i,pa[0],txt,where,' '.join(diffs))

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('orig'); ap.add_argument('objs',nargs='+')
    ap.add_argument('--name'); ap.add_argument('--trials',type=int,default=300)
    ap.add_argument('--ret',default='ax'); ap.add_argument('--nargs',type=int)
    ap.add_argument('--budget',type=int,default=150000); ap.add_argument('--seed',type=int,default=1234)
    ap.add_argument('--json',action='store_true'); ap.add_argument('--near',action='store_true'); ap.add_argument('--size',type=lambda x:int(x,0),default=None)
    ap.add_argument('--deep',action='store_true')
    ap.add_argument('--ptr-hi',action='store_true',help='audit only (r16t): put the pointer-data region at b000 for every function, so callee code in overlays 6f7b/73f0/77fd stays intact')
    ap.add_argument('--stk-filter-callees',action='store_true',help='audit only (r16v, requires --deep): like --stk-filter, but callee instructions are checked too')
    ap.add_argument('--rss-cap-mb',type=int,default=int(os.environ.get('DIFFTEST_RSS_CAP_MB','0')),help='abort (exit 3) above this RSS (r16z)')
    ap.add_argument('--cmp-dx',action='store_true',help='like --cmp-dxcf but DX only, for functions with DX- but no CF-reading callers (r16z)')
    ap.add_argument('--cmp-regs',action='store_true',help='also compare BX, CX and ES at return (r16z)')
    ap.add_argument('--cmp-dxcf',action='store_true',help='also compare DX and the carry flag at return (r16z)')
    ap.add_argument('--key-set',default=None,help='audit: feed int 16h a random sequence of these hex key words, V|W|... (r16z)')
    ap.add_argument('--keys',action='store_true',help='audit: feed random keystrokes to int 16h (r16z)')
    ap.add_argument('--ret-filter',action='store_true',help='audit only (r16z, PROOF part 22): exclude a DIFF trial when tools/firstdiv-style tracing proves the first divergence outside own code is the function\'s own code address (CS or return IP) read off the stack by code outside every known function')
    ap.add_argument('--stk-filter',action='store_true',help='audit only (requires --deep): exclude trials where a non-SS pointer writes into the stack')
    ap.add_argument('--force-ret',default=None,help='audit only: compare this return width, no narrowing')
    ap.add_argument('--plant',default=None,help='audit only: pK=V (ptr args +K), dA=V (DGROUP), aP=V (phys addr), fPPPPPLLLL=V (fill LLLL bytes at phys PPPPP with byte V), rI=V (arg word I); hex, V, a range LO-HI or a choice V|W|X (random per trial), each in 70%% of trials; a leading ! marks a required plant: applied in every trial, value must be a range or choice')
    a=ap.parse_args()
    global PLANT, PTRHI
    PTRHI=a.ptr_hi
    # r16z: V may be a range LO-HI (hex): a fresh random value in [LO,HI] each trial
    # r16z: V|W|X picks one of the listed values per trial
    if a.plant:
        PLANT=[]
        for e in a.plant.split(','):
            rq='!' if e.startswith('!') else ''; e=e.lstrip('!')
            vr=(('|',)+tuple(int(x,16) for x in e.split('=')[1].split('|'))) if '|' in e else tuple(int(x,16) for x in e.split('=')[1].split('-'))
            if rq and (len(set(vr[1:] if vr[0]=='|' else vr))<2):
                sys.exit('required plant !%s must be a random range or choice (r16z rule)'%e)
            PLANT.append((rq+e[0],int(e[1:].split('=')[0],16),vr))
    global STKCALLEES
    if a.stk_filter_callees: a.stk_filter=True; STKCALLEES=True
    if a.rss_cap_mb: _rss_guard(a.rss_cap_mb)
    global KEYS, KEYSET; KEYS=a.keys; KEYSET=[int(x,16) for x in a.key_set.split('|')] if a.key_set else None
    global CMPDXCF; CMPDXCF='dx' if a.cmp_dx else a.cmp_dxcf
    global CMPREGS; CMPREGS=a.cmp_regs
    if a.stk_filter and not a.deep: sys.exit('--stk-filter is audit-only and requires --deep')
    global DEEP
    if a.deep:
        import struct as _s
        d=open('/workspace/stronghold_ks/original/STRONG/STRONG.EXE','rb').read()
        cblp,cp=_s.unpack_from('<2H',d,2); size=(cp-1)*512+cblp
        _,_,segtab,nseg=_s.unpack_from('<4sIII',d,size)
        DEEP=[]
        for i in range(nseg):
            sg,mx,fl,mn=_s.unpack_from('<HHHH',d,segtab+8*i)
            if fl==0 and sg!=0x1d5a: lo=(emu.LB+sg)*16; DEEP.append((lo,lo+max(mx,16)))
    oseg,ooff=[int(x,16) for x in a.orig.split(':')]
    # r9: the callee scan uses the Ghidra body only. func_size() adds 8 bytes of slack,
    # which could pick up the NEXT function's first call (often a call back to this function),
    # putting this function's own entry on the watch list (false trace DIFFs, never false PASS).
    auto_size=a.size is None
    if a.size is None: a.size=func_size(oseg,ooff)
    scan_size=a.size-8 if auto_size else a.size
    name=a.name or 'x_%04x_%04x'%(oseg,ooff)
    img=emu.image()
    code,coff=place(a.objs,name,oseg)
    emu.SCRATCH_FLAT=(emu.LB+oseg)*16
    nargs=a.nargs if a.nargs is not None else nargs_of(oseg,ooff,img,a.near)
    # narrow the compared return width to what callers can observe (no indirect callers)
    narrowed=None
    if a.ret in ('ax','dxax'):
        import retuse
        if not retuse.address_taken(oseg,ooff):
            rk=retuse.ret_kind(oseg,ooff)
            order={'al':0,'ax':1,'dxax':2}
            if rk and order[rk]<order[a.ret]: narrowed=(a.ret,rk); a.ret=rk
    if a.force_ret: narrowed=('force',a.force_ret); a.ret=a.force_ret
    global NEAR_RET
    NEAR_RET=seg_code_end(oseg) if a.near else None
    rg=globals_read(img,oseg,ooff,nargs)
    rng=random.Random(a.seed)
    res={'ok':0,'DIFF':0,'budget':0}
    first=None
    if a.stk_filter: res['stkalias']=0
    if a.ret_filter: res['retaddr']=0
    global COVR
    lin=(emu.LB+oseg)*16+ooff; covsz=a.size
    # r16z: the coverage window also reaches the function's last instruction found by
    # recursive descent (tools/fnextent.py), in case Ghidra's body size is short; audit only
    try:
        import fnextent; _r=fnextent.reach(name)
        if _r: covsz=max(covsz,_r[-1]-ooff+8)
    except Exception: pass
    COVR=(lin,lin+covsz); cov=set()
    if a.ret_filter:
        RECEX[:]=[COVR,(emu.SCRATCH_SEG*16,emu.SCRATCH_SEG*16+0x10000)]; _rec_init_patch()
    for t in range(a.trials):
        st0=rng.getstate()
        st,args,d=run_trial(img,oseg,ooff,code,coff,nargs,rng,rg if t%2 else None,a.ret,a.budget,orig_callees(img,oseg,ooff,scan_size),mock=(t%4>=2),cov=cov,near=a.near,stkalias=a.stk_filter)
        if st=='DIFF' and a.ret_filter:
            # r16z (PROOF part 22): re-run the same trial (same RNG state) with instruction
            # recording outside own code and check the narrow return-address rule
            st1=rng.getstate(); rng.setstate(st0)
            RECORD[:]=[1]; RECS.clear()
            run_trial(img,oseg,ooff,code,coff,nargs,rng,rg if t%2 else None,a.ret,a.budget,orig_callees(img,oseg,ooff,scan_size),mock=(t%4>=2),cov=None,near=a.near,stkalias=a.stk_filter)
            RECORD[:]=[]; rng.setstate(st1)
            ok,why=retaddr_check(oseg,ooff,COVR,coff,len(code),name)
            RECS.clear()
            open('/workspace/stronghold_ks/analysis/stkfilter/retaddr.tsv','a').write('%s\t%d\t%s\t%s\t%s\n'%(name,t,'excluded' if ok else 'kept-DIFF',str(args)[:80],why))
            if ok: st='retaddr'; d=[]
        res[st]+=1
        # r16z: each trial's two Unicorn instances sit in reference cycles (code hooks bound
        # to the Run object); collect them now so long --deep/--stk-filter runs do not grow to GBs.
        # Results are unchanged (same rng sequence, same trials).
        gc.collect()
        if os.environ.get('TRIALLOG'): open(os.environ['TRIALLOG'],'a').write('%d %s\n'%(t,st))
        if st=='DIFF' and first is None: first=(args,d)
    import capstone
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
    allins=[]
    for ins in md.disasm(bytes(img[lin:lin+covsz]),lin):
        allins.append(ins.address)
    tot=len([x for x in allins]) or 1
    covpct=round(100*len(cov&set(allins))/tot,1)
    if os.environ.get('COVDUMP'): open(os.environ['COVDUMP'],'w').write(' '.join('%x'%(x-(emu.LB+oseg)*16) for x in allins if x not in cov)+'\n')  # audit (r16z): uncovered offsets
    out=dict(func=a.orig,name=name,nargs=nargs,res=res,cov=covpct,narrowed=narrowed,first=str(first)[:1500] if first else None,nglob=len(rg))
    if a.stk_filter: out['stkalias_ex']=[str(x)[:400] for x in STKLOG[:3]]
    print(json.dumps(out))
    sys.exit(0 if res['DIFF']==0 and res['ok']>0 else 1)
if __name__=='__main__': main()
