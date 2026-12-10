#!/usr/bin/env python3
"""patch_resident.py IN.EXE OUT.EXE LIST (r16z): put verified C for RESIDENT (main-program)
functions into a hybrid EXE built by build_exe.py. In place: the C (linked at the function's own
offset) overwrites the start of the original function when it fits in the original's extent
(next Ghidra function start); MZ relocations inside the overwritten bytes are dropped and the
C's segment fixups are added as new MZ relocations (the header has slack for them). Functions
that do not fit are reported and skipped. LIST lines: <name> <obj>."""
import sys, os, struct, bisect
ROOT='/workspace/stronghold_ks'
inp, outp, lst = sys.argv[1:4]
# build_exe.py's segment table + normalize/remap hooks (its top part only; it reads the original)
src=open(ROOT+'/tools/build_exe.py').read().split("man=[l.split()")[0]
g={'__file__':ROOT+'/tools/build_exe.py','__name__':'be'}; exec(compile(src,'build_exe_top','exec'),g)
omf=g['omf']; segs=g['segs']; seg_index=g['seg_index']
d=bytearray(open(inp,'rb').read())
crlc,hdrp=struct.unpack_from('<HH',d,6); relo=struct.unpack_from('<H',d,0x18)[0]; hdr=hdrp*16
rels=[struct.unpack_from('<HH',d,relo+4*i) for i in range(crlc)]
starts=sorted({(int(p[1].split(':')[0],16)-0x1000)*16+int(p[1].split(':')[1],16)
               for p in (l.rstrip('\n').split('\t') for l in open(ROOT+'/ghidra_out/data_v3.tsv')) if p[0]=='F'})
DG=0x1410
sys.path.insert(0,ROOT+'/tools'); import retuse
CALLT=set(retuse.all_calls())
from capstone import x86_const as X86C
def body_end(lin):
    # end of the original function's code reached from its entry: follow jumps, stop at returns
    seen=set(); todo=[lin]; hi=lin
    while todo:
        k=todo.pop()
        while k not in seen and k-lin<0x2000:
            seen.add(k)
            ins=next(retuse.MD.disasm(retuse.IMG[k:k+16],k),None)
            if ins is None: break
            hi=max(hi,k+ins.size); m=ins.mnemonic
            if m in ('ret','retf','iret','ljmp'): break
            if (m.startswith('j') or m.startswith('loop')) and ins.operands and ins.operands[0].type==X86C.X86_OP_IMM:
                todo.append(ins.operands[0].imm)
                if m=='jmp': break
            elif m=='jmp': break   # indirect jump: stop (conservative)
            k+=ins.size
    return hi
DTO={l.split()[0] for l in open(ROOT+'/analysis/difftest_only.txt') if l.strip() and not l.startswith('#')}
# Mandate M2 (CHANGES.md, owner decision 2026-12-10): a resident function whose
# verified.tsv row carries the 'fit-waived (M2)' marker may also be skipped in
# place -- it counts in the FUNCTIONAL count, so the build must not stop on it.
for l in open(ROOT+'/analysis/verified.tsv'):
    p=l.rstrip('\n').split('\t')
    if len(p)>6 and 'fit-waived' in p[6]: DTO.add(p[0])
done=[]
for l in open(lst):
    if not l.strip(): continue
    name,obj=l.split()
    sg,of=int(name[2:6],16),int(name[7:11],16); lin=sg*16+of
    ext=starts[bisect.bisect_right(starts,lin)]-lin
    # r16z: a Ghidra function start is not the only entry: e.g. 0403:07c2 (a far routine right
    # after x_0403_07aa) has no Ghidra function. Any call target inside also ends the extent.
    inside=[t for t in CALLT if lin<t<lin+ext]
    if inside: ext=min(inside)-lin
    ext=min(ext,body_end(lin)-lin)   # and never past the original's own code (recursive descent)
    omf.SAME_SEG=sg
    try: r=omf.link([obj],base_off=of)          # Watcom helpers only when the C needs them
    except omf.LinkError: r=omf.link([obj,ROOT+'/build/wchelp.obj'],base_off=of)
    c=bytearray(r['code'])
    pn='_'+name if '_'+name in r['publics'] else name
    if r['publics'][pn]!=of or len(c)>ext:
        print('SKIP',name,'C',len(c),'> original',ext,'or entry not first')
        if name not in DTO: raise SystemExit(name+' does not fit and is not in analysis/difftest_only.txt')
        continue
    new=[]
    for at,t in r['segfix']:
        if t[0]=='far':
            v=t[1]
            if v in g['flat2idx']: v=segs[seg_index(v)][0]   # overlay target -> its resident stub segment
        elif t[0]=='dg': v=DG
        elif t[0]=='code': v=sg
        struct.pack_into('<H',c,at-of,(struct.unpack_from('<H',c,at-of)[0]+v)&0xffff)
        new.append((at,sg))
    lo,hi=lin,lin+len(c)
    drop=[x for x in rels if lo<=x[1]*16+x[0]<hi]
    rels=[x for x in rels if not lo<=x[1]*16+x[0]<hi]+new
    d[hdr+lin:hdr+lin+len(c)]=c
    done.append((name,len(c),ext,len(drop),len(new)))
if relo+4*len(rels)>hdr: raise SystemExit('relocation table does not fit in the header')
for i,(o,s) in enumerate(rels): struct.pack_into('<HH',d,relo+4*i,o,s)
struct.pack_into('<H',d,6,len(rels))
open(outp,'wb').write(d)
print('patched',done,'relocs',crlc,'->',len(rels))
