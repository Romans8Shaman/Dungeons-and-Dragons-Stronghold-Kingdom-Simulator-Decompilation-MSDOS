#!/usr/bin/env python3
"""build_exe.py MANIFEST OUT.EXE
Rebuild STRONG.EXE with reconstructed functions. MANIFEST lines: <name> <obj path>
(name x_SSSS_OOOO uses *flat analysis* segment of an overlay; see analysis/overlays.json).
For each overlay with replacements: compiled code is appended to the overlay's own code,
the original entry gets `jmp near` to it, new relocations are added in VROOMM format
(segment-table index*8), and every overlay's file offset is recomputed.
The original EXE is only read."""
import sys, os, struct, json
sys.path.insert(0, os.path.dirname(__file__)); import omf
ROOT='/workspace/stronghold_ks'
SRC=ROOT+'/original/STRONG/STRONG.EXE'
d=bytearray(open(SRC,'rb').read())
cblp,cp,crlc,hdrp=struct.unpack_from('<4H',d,2)
size=(cp-1)*512+cblp; hdr=hdrp*16
magic,ovsz,segtab,nseg=struct.unpack_from('<4sIII',d,size)
ovbase=size+16
segs=[list(struct.unpack_from('<HHHH',d,segtab+8*i)) for i in range(nseg)]
OV=json.load(open(ROOT+'/analysis/overlays.json'))
flat2idx={o['flatseg']:o['idx'] for o in OV['overlays']}
flat2ent={o['flatseg']:o['entries'] for o in OV['overlays']}
code_segs=sorted([(s[0],i) for i,s in enumerate(segs) if s[2]==1])
def seg_index(sg):
    # a far reference to an overlay's flat segment (same-overlay call, originally
    # push cs / call near) relocates to that overlay's stub (its segment-table entry);
    # normalize() turns the offset into the stub's entry slot
    if sg in flat2idx: return flat2idx[sg]
    for i,s in enumerate(segs):
        if s[0]==sg and s[2]&3 in (1,3): return i
    for i,s in enumerate(segs):
        if s[0]==sg and s[2]==0: return i
    if sg==0x1410: return 80
    raise KeyError(hex(sg))
def normalize(sg,of):
    # map Ghidra-normalized resident seg:off to the containing resident code segment
    if sg in flat2idx:
        # VROOMM stub: 0x20-byte header, then 5-byte entries (int 3Fh; dw off; db 0).
        # A far call must go through the stub entry, never to the raw overlay offset.
        ents=flat2ent[sg]
        if of not in ents: raise KeyError('far ref to non-entry %04x:%04x'%(sg,of))
        return sg,0x20+5*ents.index(of)
    for i,s in enumerate(segs):
        if s[0]==sg and s[2] in (1,3,0): return sg,of
    lin=sg*16+of; best=None
    for s0,i in code_segs:
        if s0*16<=lin<s0*16+segs[i][1]: best=(s0,lin-s0*16)
    if best is None: raise KeyError('no seg for %04x:%04x'%(sg,of))
    return best
omf.NORMALIZE=normalize
ovsize={o['flatseg']:o['codesize'] for o in OV['overlays']}
def remap(sg,of):
    # Ghidra's flat image can show a near call that wraps past offset 0xffff (e.g. call 0 from
    # high in the segment) as seg_prev:off beyond seg_prev's code. Re-home such addresses to the
    # overlay that really contains that linear address.
    if sg in ovsize and of>=ovsize[sg]:
        lin=sg*16+of
        for fs,sz in ovsize.items():
            if fs*16<=lin<fs*16+sz: return fs,lin-fs*16
        raise KeyError('address %04x:%04x outside any overlay'%(sg,of))
    return sg,of
omf.REMAP=remap
man=[l.split() for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
byov={}
for name,obj in man:
    fs=int(name[2:6],16); off=int(name[7:11],16)
    if fs not in flat2idx: raise SystemExit('not an overlay function: '+name)
    byov.setdefault(flat2idx[fs],[]).append((name,off,obj))
# read all overlays
ovs=[]
for i,s in enumerate(segs):
    if s[2]&3!=3: continue
    so=hdr+s[0]*16
    fo,cs_,rs,ne=struct.unpack_from('<IHHH',d,so+4)
    code=bytearray(d[ovbase+fo:ovbase+fo+cs_])
    rel=[struct.unpack_from('<H',d,ovbase+fo+cs_+2*k)[0] for k in range(rs//2)]
    ovs.append(dict(idx=i,so=so,code=code,rel=rel,fo=fo,osz=cs_+rs))
stats=[]
for ov in ovs:
    reps=byov.get(ov['idx'])
    if not reps: continue
    code=ov['code']; base=(len(code)+15)&~15
    code+=b'\x90'*(base-len(code))
    objs=sorted({o for _,_,o in reps})
    omf.SAME_SEG=[k for k,v in flat2idx.items() if v==ov['idx']][0]
    r=omf.link(objs+[ROOT+'/build/wchelp.obj'], base_off=base)
    newc=bytearray(r['code'])
    for at,t in r['segfix']:
        if t[0]=='far': v=seg_index(t[1])*8
        elif t[0]=='dg': v=80*8
        else: raise SystemExit('self segment fixup in %s at %x'%(objs,at))
        struct.pack_into('<H',newc,at-base,v)
        ov['rel'].append(at)
    code+=newc
    if len(code)>0xffff: raise SystemExit('overlay %d too big'%ov['idx'])
    for name,off,obj in reps:
        pn='_'+name if '_'+name in r['publics'] else name
        tgt=r['publics'][pn]
        if not os.environ.get('SKS_PADONLY'):   # SKS_PADONLY=1: append code but keep original entries (timing control)
            code[off:off+3]=b'\xe9'+struct.pack('<h',tgt-(off+3))
    stats.append((ov['idx'],len(reps),len(newc)))
# rebuild overlay area
# keep the original layout (and padding bytes) where nothing changed; shift later overlays
orig_area=d[ovbase:ovbase+ovsz]
area=bytearray(); delta=0; last=0
for ov in ovs:
    fo=ov['fo']+delta
    blob=ov['code']+b''.join(struct.pack('<H',x) for x in ov['rel'])
    assert fo>=len(area)
    # original gap bytes between previous overlay end and this one
    area+=orig_area[last:last+(fo-len(area))] if delta==0 else bytes(fo-len(area))
    area+=blob
    grow=len(blob)-ov['osz']
    if grow:
        delta+=(grow+15)&~15
        if delta%16: delta+=16-delta%16
    last=ov['fo']+ov['osz']
    struct.pack_into('<IHHH',d,ov['so']+4,fo,len(ov['code']),2*len(ov['rel']),struct.unpack_from('<H',d,ov['so']+12)[0])
# FBOV header: keep layout; size field = overlay area length
area+=orig_area[last:] if delta==0 else bytes((16-len(area)%16)%16)
newfb=struct.pack('<4sIII',b'FBOV',len(area),segtab,nseg)
out=d[:size]+newfb+area
open(sys.argv[2],'wb').write(out)
print('built',sys.argv[2],len(out),'bytes; overlays patched:',stats)
