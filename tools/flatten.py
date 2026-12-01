#!/usr/bin/env python3
"""Build an analysis-only, overlay-free MZ from STRONG.EXE (read-only input).
Each VROOMM overlay is placed in its own new segment after the resident image;
each stub entry `int 3Fh; dw off; db 0` is rewritten to `jmp far ovseg:off`.
Writes analysis/STRONG_FLAT.EXE and analysis/overlays.json."""
import struct, json, sys
SRC='original/STRONG/STRONG.EXE'
d=open(SRC,'rb').read()
cblp,cp,crlc,hdrp=struct.unpack_from('<4H',d,2)
minalloc,maxalloc,ss,sp,csum,ip,cs,lfarlc=struct.unpack_from('<8H',d,0x0a)
size=(cp-1)*512+cblp; hdr=hdrp*16
img=bytearray(d[hdr:size])
relocs=[struct.unpack_from('<HH',d,lfarlc+4*i) for i in range(crlc)]
magic,ovsz,segtab,nseg=struct.unpack_from('<4sIII',d,size)
assert magic==b'FBOV'
ovbase=size+16
segs=[struct.unpack_from('<HHHH',d,segtab+8*i) for i in range(nseg)]
# memory needed beyond image: minalloc paragraphs
end_par=(len(img)+15)//16 + minalloc
newseg=(end_par+0x100)&~0xff  # leave headroom, align
ovs=[]
extra=bytearray()
newrel=list(relocs)
for idx,(seg,maxoff,flags,minoff) in enumerate(segs):
    if flags&3!=3: continue
    so=seg*16
    assert img[so:so+2]==b'\xcd\x3f',hex(seg)
    saveret,fileoff,codesz,relsz,nent=struct.unpack_from('<HIHHH',img,so+2)
    code=bytearray(d[ovbase+fileoff:ovbase+fileoff+codesz])
    rel=[struct.unpack_from('<H',d,ovbase+fileoff+codesz+2*k)[0] for k in range(relsz//2)]
    nseg_par=newseg
    # place code
    off=(nseg_par*16)-len(img)
    while len(extra)<off: extra.append(0)
    assert len(extra)==off
    codepos=len(extra)
    for r in rel:
        v=struct.unpack_from('<H',code,r)[0]
        assert v%8==0 and v//8<nseg, (hex(seg),hex(r),hex(v))
        tseg=segs[v//8][0]
        if tseg==seg: tseg=nseg_par      # own segment -> loaded overlay copy
        struct.pack_into('<H',code,r,tseg)
        newrel.append((r,nseg_par))
    extra+=code
    ents=[]
    for k in range(nent):
        eo=so+0x20+5*k
        assert img[eo:eo+2]==b'\xcd\x3f'
        tgt=struct.unpack_from('<H',img,eo+2)[0]
        ents.append(tgt)
        img[eo:eo+5]=b'\xea'+struct.pack('<HH',tgt,nseg_par)
        newrel.append((eo+3-seg*16,seg))  # seg word of jmp far is load-relative
    ovs.append(dict(idx=idx,stub=seg,stubsize=maxoff,fileoff=fileoff,codesize=codesz,nrel=len(rel),nent=nent,flatseg=nseg_par,entries=ents))
    newseg=(nseg_par+(codesz+15)//16+0x10)
# sanity: relocs into overlay code — Borland stores them relative to load base
full=img+extra
# fix the jmp-far seg values: currently absolute paragraph counts (load-relative) -> fine, relocator adds base
nrel=len(newrel)
hsize=(0x40+4*nrel+511)//512*512
total=hsize+len(full)
h=bytearray(hsize)
struct.pack_into('<2s13H',h,0,b'MZ',total%512,(total+511)//512,nrel,hsize//16,max(0,minalloc-len(extra)//16),0xffff,ss,sp,0,ip,cs,0x40,0)
for i,(o,s) in enumerate(newrel):
    struct.pack_into('<HH',h,0x40+4*i,o,s)
open('analysis/STRONG_FLAT.EXE','wb').write(h+full)
json.dump(dict(image_len=len(img),minalloc=minalloc,segs=segs,overlays=ovs),open('analysis/overlays.json','w'),indent=1)
print('overlays',len(ovs),'flat size',len(full),'relocs',nrel,'last seg',hex(newseg))
print('total overlay code',sum(o['codesize'] for o in ovs),'entries',sum(o['nent'] for o in ovs))
