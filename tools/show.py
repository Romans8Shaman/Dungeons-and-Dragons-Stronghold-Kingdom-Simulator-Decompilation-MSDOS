#!/usr/bin/env python3
"""show.py x_SSSS_OOOO... : print size, full disassembly, current src/auto C and r7 status
for a function (the helper for hand conversion)."""
import sys,glob,struct,capstone,json,os
ROOT='/workspace/stronghold_ks'
d=open(ROOT+'/analysis/STRONG_FLAT.EXE','rb').read(); hs=struct.unpack_from('<H',d,8)[0]*16; img=d[hs:]
rel=set()
for i in range(struct.unpack_from('<H',d,6)[0]):
    o,s=struct.unpack_from('<HH',d,0x40+4*i); rel.add(s*16+o)
sz={}
for l in open(sorted(glob.glob(ROOT+'/ghidra_out/funcs_v*.tsv'))[-1]):
    a,lin,s,nm,cc=l.rstrip('\n').split('\t'); sz[int(lin,16)]=(int(s),cc)
st={}
for l in open(ROOT+'/analysis/status_r7.tsv'):
    p=l.rstrip('\n').split('\t'); st[p[0]]=p[1:]
md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
for n in sys.argv[1:]:
    s=int(n[2:6],16); o=int(n[7:11],16); lin=(s+0x1000)*16+o
    size,cc=sz.get(lin,(200,'?'))
    print('=====',n,'size',size,cc,'status',st.get(n) or st.get('%08x.c'%lin))
    for ins in md.disasm(img[s*16+o:s*16+o+size],o):
        r=' R' if any(s*16+ins.address+k in rel for k in range(ins.size)) else ''
        print('  %04x  %-14s %s %s%s'%(ins.address,ins.bytes.hex(),ins.mnemonic,ins.op_str,r))
    p=ROOT+'/src/auto/%s.c'%n
    if os.path.exists(p): print(''.join(open(p).readlines()[:int(os.environ.get('CLINES','50'))]))
    else:
        p=ROOT+'/ghidra_out/code_v3/%08x.c'%lin
        if os.path.exists(p): print(''.join(open(p).readlines()[:int(os.environ.get('CLINES','50'))]))
