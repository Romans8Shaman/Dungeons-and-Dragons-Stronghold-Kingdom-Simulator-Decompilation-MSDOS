#!/usr/bin/env python3
"""retuse.py: decide whether callers of a function use AH/DX after the call.
ret_kind(seg,off) -> 'al' if every call site only reads AL before AH is clobbered,
'ax' if no call site reads DX, else 'dxax'. Conservative bounded path search."""
import struct, json, os, capstone
from capstone import x86
ROOT='/workspace/stronghold_ks'
_d=open(ROOT+'/analysis/STRONG_FLAT.EXE','rb').read()
_hs=struct.unpack_from('<H',_d,8)[0]*16; IMG=_d[_hs:]
OV=json.load(open(ROOT+'/analysis/overlays.json'))
MD=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16); MD.detail=True
CODE=[(s[0],s[1]) for s in OV['segs'] if s[2]==1]+[(o['flatseg'],o['codesize']) for o in OV['overlays']]
_calls=None
def all_calls():
    global _calls
    if _calls is not None: return _calls
    _calls={}
    for sg,sz in CODE:
        b=IMG[sg*16:sg*16+sz]
        for ins in MD.disasm(b,0):
            if ins.bytes[0]==0x9a:
                o,s=struct.unpack_from('<HH',ins.bytes,1); t=s*16+o
                if IMG[t]==0xea: o2,s2=struct.unpack_from('<HH',IMG,t+1); t=s2*16+o2
                _calls.setdefault(t,[]).append(sg*16+ins.address+ins.size)
            elif ins.bytes[0]==0xe8:
                t=sg*16+((ins.address+ins.size+struct.unpack_from('<h',ins.bytes,1)[0])&0xffff)
                _calls.setdefault(t,[]).append(sg*16+ins.address+ins.size)
    return _calls
def names(regs): return {MD.reg_name(r) for r in regs}
def scan(lin, depth, need):
    """returns set of uses among {'ah','dx'} reachable before clobber"""
    used=set(); seen=0; pending={'ah','dx'}&need
    k=lin
    while seen<12 and pending:
        ins=next(MD.disasm(IMG[k:k+16],k),None)
        if ins is None: return {'ah','dx'}&pending
        rr,ww=ins.regs_access(); rd=names(rr); wr=names(ww)
        m=ins.mnemonic
        if m in ('ret','retf','iret'):
            # returning: our caller's caller could use it -> conservative
            used|=pending; break
        if m.startswith('call') or m.startswith('lcall'):
            # callee args don't read AX; but callee may return in AX: treat as clobber of ax/dx
            break
        if 'ax' in rd or 'ah' in rd: used.add('ah') if 'ah' in pending else None
        if ('dx' in rd or 'dh' in rd or 'dl' in rd) and 'dx' in pending: used.add('dx')
        if m in ('push',) and ins.op_str in ('ax',): used.add('ah') if 'ah' in pending else None
        if m=='push' and ins.op_str=='dx' and 'dx' in pending: used.add('dx')
        if 'ah' in pending and ('ax' in wr or 'ah' in wr) and not ('ax' in rd or 'ah' in rd): pending.discard('ah')
        if m=='cbw' or (m=='cwde' and ins.bytes==b'\x98'): pending.discard('ah')
        if 'dx' in pending and 'dx' in wr and not ('dx' in rd): pending.discard('dx')
        if m in ('cwd','cdq') and ins.bytes==b'\x99': pending.discard('dx')
        if m.startswith('j') or m.startswith('loop'):
            if ins.operands and ins.operands[0].type==x86.X86_OP_IMM and ins.bytes[0] not in (0xea,):
                seg=k-ins.address
                t=seg+(ins.operands[0].imm&0xffff)
                if depth>0: used|=scan(t,depth-1,set(pending))
                else: used|=pending
                if m=='jmp': break
            else: used|=pending; break
        pending-=used
        k+=ins.size; seen+=1
    return used
def ret_kind(seg,off):
    t=seg*16+off; sites=all_calls().get(t,[])
    if not sites: return None
    used=set()
    for s in sites: used|=scan(s,3,{'ah','dx'})
    if not used: return 'al'
    if 'dx' not in used: return 'ax'
    return 'dxax'
if __name__=='__main__':
    import sys
    s,o=[int(x,16) for x in sys.argv[1].split(':')]
    print(ret_kind(s,o), len(all_calls().get(s*16+o,[])))

_fp=None
def far_ptr_consts():
    """(seg,off) pairs that look like far function pointer constants anywhere in the image"""
    global _fp
    if _fp is not None: return _fp
    _fp=set()
    nrel=struct.unpack_from('<H',_d,6)[0]
    for i in range(nrel):
        o,s=struct.unpack_from('<HH',_d,0x40+4*i); r=s*16+o
        if r<4 or r+5>len(IMG) or IMG[r-3]==0xea: continue
        v=struct.unpack_from("<H",IMG,r)[0]
        _fp.add((v,struct.unpack_from('<H',IMG,r-2)[0]))          # dd off,seg
        if IMG[r+2]==0x68: _fp.add((v,struct.unpack_from('<H',IMG,r+3)[0]))  # push seg; push off
        if IMG[r-1]==0x68 and IMG[r-4]==0x68: _fp.add((v,struct.unpack_from('<H',IMG,r-3)[0]))
        if 0xb8<=IMG[r-1]<=0xbf: 
            # mov reg,seg ; mov reg2,off  (either order)
            if 0xb8<=IMG[r+2]<=0xbf: _fp.add((v,struct.unpack_from('<H',IMG,r+3)[0]))
            if 0xb8<=IMG[r-4]<=0xbf: _fp.add((v,struct.unpack_from('<H',IMG,r-3)[0]))
    return _fp
def address_taken(seg,off):
    """True if the function (or its overlay stub entry) appears as a far pointer constant"""
    cands={(seg,off)}
    for o in OV['overlays']:
        if o['flatseg']==seg:
            for k,e in enumerate(o['entries']):
                if e==off: cands.add((OV['segs'][o['idx']][0],0x20+5*k))
    fp=far_ptr_consts()
    return any(c in fp for c in cands)
