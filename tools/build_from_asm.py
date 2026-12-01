#!/usr/bin/env python3
"""Reassemble every code segment from src/asm/seg_XXXX.asm (NASM) and splice the result
into a copy of STRONG.EXE (resident code segments into the load image, overlay code into
the VROOMM overlay area). Data segments, DGROUP, MZ header, relocation tables and the
segment table stay binary. Output: build/STRONG_asm.EXE (must equal the original)."""
import json, struct, subprocess, sys, hashlib
ROOT='/workspace/stronghold_ks'
d=bytearray(open(ROOT+'/original/STRONG/STRONG.EXE','rb').read())
OV=json.load(open(ROOT+'/analysis/overlays.json'))
cblp,cp,crlc,hdrp=struct.unpack_from('<4H',d,2); size=(cp-1)*512+cblp; hdr=hdrp*16; ovbase=size+16
out=bytearray(d); n=0
def asm(seg):
    src=ROOT+'/src/asm/seg_%04x.asm'%seg; b=ROOT+'/build/asm_%04x.bin'%seg
    subprocess.run(['nasm','-f','bin','-I',ROOT+'/src/asm/','-o',b,src],check=True)
    return open(b,'rb').read()
for s in OV['segs']:
    if s[2]==1:
        code=asm(s[0]); a=hdr+s[0]*16; out[a:a+len(code)]=code; n+=1
for o in OV['overlays']:
    if o['codesize']==0: continue
    code=bytearray(asm(o['flatseg']))
    # flat image had VROOMM seg words translated; restore original index*8 words at reloc sites
    fo=o['fileoff']; orig=d[ovbase+fo:ovbase+fo+o['codesize']]
    rel=[struct.unpack_from('<H',d,ovbase+fo+o['codesize']+2*k)[0] for k in range(o['nrel'])]
    for r in rel: code[r:r+2]=orig[r:r+2]
    out[ovbase+fo:ovbase+fo+len(code)]=code; n+=1
open(ROOT+'/build/STRONG_asm.EXE','wb').write(out)
print(n,'segments reassembled; identical to original:',out==d, hashlib.sha256(out).hexdigest())
