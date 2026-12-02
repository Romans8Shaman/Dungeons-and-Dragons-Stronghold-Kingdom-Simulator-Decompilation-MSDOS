#!/usr/bin/env python3
"""Minimal OMF (Intel/Microsoft 16-bit) object reader + placer for Stronghold rebuild.
Reads wcc/nasm .obj files, concatenates code segments into one blob, and resolves
fixups to symbolic targets:
  f_SSSS_OOOO  -> far code address SSSS:OOOO (load-relative segment)
  g_XXXX       -> DGROUP offset XXXX
  public names defined in the objects themselves.
Result: Blob(code=bytearray, publics={name:off}, segrel=[offsets of seg words + target seg])
"""
import struct, re, sys

class Obj:
    def __init__(s, path):
        s.path=path; s.lnames=[None]; s.segs=[None]; s.grps=[None]; s.exts=[None]
        s.pubs=[]; s.data={}  # segidx -> bytearray
        s.fix=[]   # (segidx, off, loc, M, frame, target(kind,idx), disp)
        s.threads={'F':{}, 'T':{}}
        s.parse(open(path,'rb').read())
    def idx(s,b,p):
        v=b[p]
        if v&0x80: return ((v&0x7f)<<8)|b[p+1], p+2
        return v, p+1
    def parse(s,b):
        p=0; last=None
        while p<len(b):
            t=b[p]; ln=struct.unpack_from('<H',b,p+1)[0]; r=b[p+3:p+3+ln-1]; p+=3+ln
            if t==0x96:
                q=0
                while q<len(r): n=r[q]; s.lnames.append(r[q+1:q+1+n].decode()); q+=1+n
            elif t in (0x98,0x99):
                attr=r[0]; q=1
                if attr>>5==0: q+=3
                ln_=struct.unpack_from('<H' if t==0x98 else '<I',r,q)[0]; q+= 2 if t==0x98 else 4
                if attr&2 and t==0x98: ln_=0x10000
                ni,q=s.idx(r,q); ci,q=s.idx(r,q)
                s.segs.append(dict(name=s.lnames[ni],cls=s.lnames[ci],len=ln_,align=attr>>5))
                s.data[len(s.segs)-1]=bytearray(ln_)
            elif t==0x9a:
                ni,q=s.idx(r,0); s.grps.append(s.lnames[ni])
            elif t in (0x8c,0xb4):
                q=0
                while q<len(r):
                    n=r[q]; nm=r[q+1:q+1+n].decode(); q+=1+n; _,q=s.idx(r,q); s.exts.append(nm)
            elif t in (0x90,0x91,0xb6,0xb7):
                q=0; g,q=s.idx(r,q); sg,q=s.idx(r,q)
                if sg==0: q+=2
                while q<len(r):
                    n=r[q]; nm=r[q+1:q+1+n].decode(); q+=1+n
                    off=struct.unpack_from('<H' if t in (0x90,0xb6) else '<I',r,q)[0]; q+= 2 if t in(0x90,0xb6) else 4
                    _,q=s.idx(r,q); s.pubs.append((nm,sg,off,t in (0xb6,0xb7)))
            elif t in (0xa0,0xa1):
                sg,q=s.idx(r,0); off=struct.unpack_from('<H' if t==0xa0 else '<I',r,q)[0]; q+= 2 if t==0xa0 else 4
                dat=r[q:]; s.data[sg][off:off+len(dat)]=dat; last=(sg,off)
            elif t==0xa2:
                raise Exception('LIDATA unsupported in '+s.path)
            elif t in (0x9c,0x9d):
                s.parse_fix(r,last,t==0x9d)
            elif t==0xc2 or t==0xc3:
                raise Exception('COMDAT unsupported in '+s.path)
    def parse_fix(s,r,last,is32):
        q=0
        while q<len(r):
            v=r[q]
            if not v&0x80:  # THREAD
                d=(v>>6)&1; meth=(v>>2)&7; num=v&3; q+=1
                ix=None
                if d==0 and meth<3 or d==1 and meth<3: ix,q=s.idx(r,q)
                s.threads['F' if d else 'T'][num]=(meth,ix)
                continue
            loc=(v>>2)&0xf; M=(v>>6)&1; off=((v&3)<<8)|r[q+1]; q+=2
            fd=r[q]; q+=1
            F=fd>>7; fr=(fd>>4)&7; T=(fd>>3)&1; P=(fd>>2)&1; tg=fd&3
            if F: fmeth,fidx=s.threads['F'][fr]
            else:
                fmeth=fr; fidx=None
                if fr<3: fidx,q=s.idx(r,q)
            if T: tmeth,tidx=s.threads['T'][tg]; tmeth|=(P<<2)
            else:
                tmeth=tg|(P<<2); tidx,q=s.idx(r,q)
            disp=0
            if not (tmeth&4):
                disp=struct.unpack_from('<H' if not is32 else '<I',r,q)[0]; q+= 2 if not is32 else 4
            s.fix.append((last[0],last[1]+off,loc,M,(fmeth,fidx),(tmeth&3,tidx),disp))

FUNRE=re.compile(r'^_?f_([0-9a-fA-F]{4})_([0-9a-fA-F]{4})$')
GRE=re.compile(r'^_?g_([0-9a-fA-F]{1,4})$')
SRE=re.compile(r'^_?s_([0-9a-fA-F]{4})$')   # far data segment base
NRE=re.compile(r'^_?n_([0-9a-fA-F]{4})$')   # near function in the same segment

class LinkError(Exception): pass
NORMALIZE=None   # optional callable (seg,off)->(seg,off) for f_ names
REMAP=None       # optional (seg,off)->(seg,off) applied first (flat-image address fix-ups)
SAME_SEG=None    # flat segment of the overlay being linked into (same-overlay far calls -> near)

def link(paths, codeseg_names=None, base_off=0, externs=None):
    """Concatenate all code (CODE class) segments of objs. Data segments must be empty.
    Returns dict(code, publics, segfix=[(off,('far',SSSS)|('self',)|('dgroup',))])."""
    objs=[Obj(p) for p in paths]
    code=bytearray(); place={}   # (objidx,segidx)->offset in code
    for oi,o in enumerate(objs):
        for si in range(1,len(o.segs)):
            sd=o.segs[si]
            if sd['cls'].upper().endswith('CODE'):
                al={0:1,1:1,2:2,3:16,4:256,5:4}.get(sd['align'],1)
                while (base_off+len(code))%al: code.append(0x90)
                place[(oi,si)]=base_off+len(code); code+=o.data[si]
            else:
                if sd['len'] and any(o.data[si]):
                    raise LinkError('%s: non-empty data segment %s (%d bytes): use -zc / no statics'%(o.path,sd['name'],sd['len']))
                if sd['len'] and sd['name'] not in ('_BSS','SKSDG'): raise LinkError('%s: data segment %s len %d'%(o.path,sd['name'],sd['len']))
    pubs={}
    for oi,o in enumerate(objs):
        for nm,sg,off,local in o.pubs:
            if (oi,sg) not in place: raise LinkError('public %s not in code'%nm)
            if not local:
                if nm in pubs: raise LinkError('dup public '+nm)
                pubs[nm]=place[(oi,sg)]+off
    segfix=[]
    def resolve(o,oi,kind,idx,disp):
        # returns ('code',off) | ('far',seg,off) | ('dg',off)
        if kind==0:  # segdef
            if (oi,idx) in place: return ('code',place[(oi,idx)]+disp)
            if o.segs[idx]['name'] in ('_DATA','CONST','CONST2','_BSS','SKSDG') and o.segs[idx]['len']==0:
                return ('dg',disp)
            raise LinkError('fixup to data seg %s'%o.segs[idx]['name'])
        if kind==1: # group
            return ('dg',disp)
        if kind==2:
            nm=o.exts[idx]
            if nm in pubs: return ('code',pubs[nm]+disp)
            if externs and nm in externs: return externs[nm](disp)
            m=FUNRE.match(nm)
            if m:
                sg_,of_=int(m.group(1),16),int(m.group(2),16)
                if REMAP: sg_,of_=REMAP(sg_,of_)
                if sg_==SAME_SEG: return ('same',of_+disp)
                if NORMALIZE: sg_,of_=NORMALIZE(sg_,of_)
                return ('far',sg_,of_+disp)
            m=GRE.match(nm)
            if m: return ('dg',int(m.group(1),16)+disp)
            m=SRE.match(nm)
            if m: return ('far',int(m.group(1),16),disp)
            m=NRE.match(nm)
            if m: return ('code',int(m.group(1),16)+disp)
            raise LinkError('unresolved extern '+nm)
        raise LinkError('target kind %d'%kind)
    for oi,o in enumerate(objs):
        for sg,off,loc,M,(fm,fi),(tk,ti),disp in o.fix:
            if (oi,sg) not in place: raise LinkError('fixup in data seg')
            at=place[(oi,sg)]+off
            tgt=resolve(o,oi,tk,ti,disp)
            if loc in (1,5):  # 16-bit offset
                if M==0:  # self-relative
                    if tgt[0]!='code': raise LinkError('self-rel to %s'%(tgt,))
                    v=tgt[1]-(at+2)
                    struct.pack_into('<H',code,at-base_off,(struct.unpack_from('<H',code,at-base_off)[0]+v)&0xffff)
                else:
                    v={'code':lambda t:t[1],'dg':lambda t:t[1],'far':lambda t:t[2]}[tgt[0]](tgt)
                    struct.pack_into('<H',code,at-base_off,(struct.unpack_from('<H',code,at-base_off)[0]+v)&0xffff)
            elif loc==2:  # segment
                segfix.append((at,tgt))
            elif loc==3 and tgt[0]=='code' and at-base_off>=1 and code[at-base_off-1]==0x9a:
                # far call into our own blob -> nop; push cs; call near (same length)
                p0=at-base_off-1
                rel=tgt[1]-(at+4)
                code[p0:p0+5]=b'\x90\x0e\xe8'+struct.pack('<h',rel)
            elif loc==3 and tgt[0]=='same' and at-base_off>=1 and code[at-base_off-1]==0x9a:
                # far call to a function of the same overlay (originally push cs; call near)
                p0=at-base_off-1
                rel=tgt[1]-(at+4)
                code[p0:p0+5]=b'\x90\x0e\xe8'+struct.pack('<h',rel)
            elif loc==3 and tgt[0]=='same' and at-base_off>=1 and code[at-base_off-1]==0xea:
                # far tail-jump to a function of the same overlay -> jmp near
                p0=at-base_off-1
                rel=tgt[1]-(at+2)
                code[p0:p0+5]=b'\xe9'+struct.pack('<h',rel)+b'\x90\x90'
            elif tgt[0]=='same':
                raise LinkError('non-call far reference into the same overlay at %x loc %d prev %s'%(at,loc,code[max(0,at-base_off-3):at-base_off+4].hex()))
            elif loc==3:  # ptr16:16
                v={'code':lambda t:t[1],'dg':lambda t:t[1],'far':lambda t:t[2]}[tgt[0]](tgt)
                struct.pack_into('<H',code,at-base_off,(struct.unpack_from('<H',code,at-base_off)[0]+v)&0xffff)
                segfix.append((at+2,tgt))
            elif loc==0 and M==0:
                if tgt[0]!='code': raise LinkError('short self-rel')
                v=tgt[1]-(at+1); code[at-base_off]=(code[at-base_off]+v)&0xff
            else:
                raise LinkError('loc type %d M=%d'%(loc,M))
    return dict(code=code,publics=pubs,segfix=segfix)

if __name__=='__main__':
    r=link(sys.argv[1:])
    print(len(r['code']),'bytes',r['publics'],r['segfix'])
