#!/usr/bin/env python3
"""fixframes.py OBJ : make Watcom -of+ frames VROOMM-compatible, in place.
The Borland VROOMM overlay manager walks the BP chain to find return addresses into
overlays (it expects [bp]=caller bp, [bp+2]=far return address). Watcom -of+ gives every
function `inc bp; push bp; mov bp,sp ... pop bp; dec bp; retf` (the inc/dec is a Windows
far-frame marker, which breaks the chain). This turns the inc/dec into nops, leaving the
plain Borland frame. Lengths and fixup offsets are unchanged; checksums are recomputed.
Fails loudly if any frame byte pattern is left unpaired."""
import sys
p=sys.argv[1]; b=bytearray(open(p,'rb').read())
# map every LEDATA byte: (seg, offset) -> file position, per segment image (patterns may span records)
i=0; recs=[]; img={}
while i<len(b):
    t=b[i]; ln=b[i+1]|b[i+2]<<8; body=i+3; end=body+ln  # end-1 = checksum
    if t in (0xa0,0xa1):
        q=body
        if b[q]<0x80: sg=b[q]; q+=1
        else: sg=((b[q]&0x7f)<<8)|b[q+1]; q+=2
        off=int.from_bytes(b[q:q+(2 if t==0xa0 else 4)],'little'); q+=2 if t==0xa0 else 4
        m=img.setdefault(sg,{})
        for k in range(q,end-1): m[off+k-q]=k
        recs.append((i,end))
    i=end
pro=epi=0; left=False
for sg,m in img.items():
    n=max(m)+1 if m else 0
    code=bytes(b[m[k]] if k in m else 0 for k in range(n))
    for pat,at in ((b'\x45\x55\x89\xe5',0),(b'\x5d\x4d\xcb',1)):
        j=code.find(pat)
        while j>=0:
            b[m[j+at]]=0x90
            if at: epi+=1
            else: pro+=1
            j=code.find(pat,j+1)
    code=bytes(b[m[k]] if k in m else 0 for k in range(n))
    if b'\x45\x55\x89\xe5' in code or b'\x5d\x4d' in code: left=True
for i,end in recs: b[end-1]=(-sum(b[i:end-1]))&0xff
# near functions get push bp; mov bp,sp without inc bp: nothing to change
if left or epi<pro:
    sys.exit('fixframes: unpaired frame pattern in %s (pro %d epi %d)'%(p,pro,epi))
open(p,'wb').write(b)
