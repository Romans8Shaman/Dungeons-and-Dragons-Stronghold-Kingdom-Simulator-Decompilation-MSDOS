#!/usr/bin/env python3
# Parse STRONG.EXE MZ + Borland FBOV (VROOMM) segment table. Read-only.
import struct,sys
P='original/STRONG/STRONG.EXE'
d=open(P,'rb').read()
cblp,cp,crlc,hdrp=struct.unpack_from('<4H',d,2)
size=(cp-1)*512+cblp
hdr=hdrp*16
img=d[hdr:size]
relo=[struct.unpack_from('<HH',d,0x3e+4*i) for i in range(crlc)] if False else None
lfarlc=struct.unpack_from('<H',d,0x18)[0]
relo=[struct.unpack_from('<HH',d,lfarlc+4*i) for i in range(crlc)]
fb=d[size:size+16]
magic,ovsz,segtab,nseg=struct.unpack('<4sIII',fb)
print(magic,hex(ovsz),hex(segtab),nseg)
segs=[]
for i in range(nseg):
    seg,maxoff,flags,minoff=struct.unpack_from("<HHHH",d,segtab+8*i)
    segs.append((seg,maxoff,flags,minoff))
    print(i,hex(seg),hex(maxoff),hex(flags),hex(minoff))
