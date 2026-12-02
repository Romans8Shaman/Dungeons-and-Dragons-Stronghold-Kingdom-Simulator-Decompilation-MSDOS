#!/usr/bin/env python3
"""g2c.py: convert a Ghidra decompile (ghidra_out/code_v2/<lin>.c) into Watcom-compilable
C for the Stronghold rebuild. Output: src/auto/x_SSSS_OOOO.c (+ meta json line on stdout).
This is a mechanical first pass; every output must pass tools/difftest.py before it counts."""
GV=__import__('os').environ.get('GV','v3')
import re, sys, os, json
ROOT='/workspace/stronghold_ks'
LB=0x1000; DG_LIN=(LB+0x1410)*16
BAD=re.compile(r'\b(in_[A-Z]+|unaff_[A-Z]+|extraout_[A-Z]+|swi|halt_baddata|LOCK|in_CF)\b')
def loadmeta():
    funcs={}; data={}; byname={}
    for l in open(ROOT+'/ghidra_out/data_'+GV+'.tsv'):
        p=l.rstrip('\n').split('\t')
        if p[0]=='F':
            _,a,lin,nm,rl,params,th=p
            s,o=[int(x,16) for x in a.split(':')]
            funcs[nm]=dict(seg=s-LB,off=o,lin=int(lin,16),retlen=int(rl),params=params,thunk=th)
        elif p[0]=='D':
            _,a,lin,ty,ln,nm=p; data[int(lin,16)]=(ty,int(ln),nm)
    return funcs,data
FUNCS,DATA=loadmeta()
VARS={}; RET={}
_cur=None
for l in open(ROOT+'/ghidra_out/vars_'+GV+'.tsv'):
    p=l.rstrip('\n').split('\t')
    if p[0]=='F': _cur=p[1]; VARS[_cur]={}; RET[_cur]=int(p[2])
    elif p[0]=='V' and _cur: VARS[_cur][p[1]]=(int(p[2]),p[3],p[4])
CC={}
for l in open(sorted(__import__('glob').glob(ROOT+'/ghidra_out/funcs_v*.tsv'))[-1]):
    a,lin,sz,nm,cc=l.rstrip('\n').split('\t'); CC[nm]=cc

# r8: undefined1 globals are zero-extended by the Borland code (mov al,[g]; mov ah,0),
# so map them to u8 (was s8). Signed uses carry an explicit (char) cast from Ghidra.
TYPEMAP={'undefined1':('s8' if os.environ.get('G2C_S8') else 'u8'),'undefined2':'u16','undefined4':'u32','uint':'u16','int':'s16','char':'char','byte':'u8',
         'ushort':'u16','short':'s16','long':'s32','ulong':'u32','word':'u16','dword':'u32','bool':'u8','uchar':'u8'}
def gtype(lin):
    d=DATA.get(lin)
    if not d: return None
    ty,ln,nm=d
    if ty=='string' or ty.startswith('char['): return 'char', '[]'
    if ty in TYPEMAP: return TYPEMAP[ty], ''
    m=re.match(r'(\w+)\[(\d+)\]',ty)
    if m and m.group(1) in TYPEMAP: return TYPEMAP[m.group(1)],'[%s]'%m.group(2)
    if ty.endswith('*'): return 'void FAR*',''
    return None

def callname(nm, myseg):
    f=FUNCS.get(nm)
    if f is None: raise KeyError(nm)
    if f['thunk']:
        # thunk at stub entry: call through the stub (what the original does)
        return 'f_%04x_%04x'%(f['seg'],f['off']), 'far'
    near='near' in CC.get(nm,'')
    if near:
        if f['seg']!=myseg: raise ValueError('near call across segments '+nm)
        return 'n_%04x'%f['off'],'near'
    return 'f_%04x_%04x'%(f['seg'],f['off']),'far'

import struct as _st, capstone as _cs
_D=open(ROOT+'/analysis/STRONG_FLAT.EXE','rb').read()
_HS=_st.unpack_from('<H',_D,8)[0]*16; _IMG=_D[_HS:]
_REL=set()
for _i in range(_st.unpack_from('<H',_D,6)[0]):
    _o,_s=_st.unpack_from('<HH',_D,0x40+4*_i); _REL.add(_s*16+_o)
_MD=_cs.Cs(_cs.CS_ARCH_X86,_cs.CS_MODE_16)
SIZES={}
for l in open(sorted(__import__('glob').glob(ROOT+'/ghidra_out/funcs_v*.tsv'))[-1]):
    a,lin,sz,nm,cc=l.rstrip('\n').split('\t'); SIZES[nm]=int(sz)
DATASEGS={sg for (sg,mx,fl,mn) in __import__('json').load(open(ROOT+'/analysis/overlays.json'))['segs'] if fl==0}
def es_segs(seg,off,size):
    """relocated segment constants this function loads (mov reg,imm with reloc)"""
    lin=seg*16+off; out=set()
    for ins in _MD.disasm(bytes(_IMG[lin:lin+size]),lin):
        if ins.mnemonic=='mov' and ins.size==3 and 0xb8<=ins.bytes[0]<=0xbf and ins.address+1 in _REL:
            v=_st.unpack_from('<H',ins.bytes,1)[0]
            if v in DATASEGS: out.add(v)
    return out
def convert(path):
    t=open(path).read()
    m=re.search(r'/\* (\S+) @ ([0-9a-f]{4}):([0-9a-f]{4}) size=(\d+) cc=(\S+)',t)
    fname=m.group(1); seg=int(m.group(2),16)-LB; off=int(m.group(3),16); cc=m.group(5)
    # stack addresses: Borland large model passes &local as SS:off. Ghidra splits it into
    # (off, unaff_SS) or CONCAT22(unaff_SS, off); in Watcom C &local is already a far SS pointer.
    LOC=r'(&?(?:local_|auStack_|acStack_|abStack_|aiStack_|uStack_)\w+(?:\s*\+\s*\d+)?)'
    t=re.sub(r'CONCAT22\(unaff_SS,\s*'+LOC+r'\)',r'((void FAR*)(\1))',t)
    t=re.sub(LOC+r',\s*unaff_SS\b',r'(void FAR*)(\1)',t)
    if BAD.search(t): return None,'artifact:'+BAD.search(t).group(1)
    body=t[t.index('*/')+2:]
    body=re.sub(r'/\* WARNING:.*?\*/','',body,flags=re.S)
    xname='x_%04x_%04x'%(seg,off)
    externs={}; gl={}
    # function definition line
    defm=re.search(r'^(.*?)\b__cdecl16(far|near)\s+'+re.escape(fname)+r'\((.*?)\)\s*$',body,re.M)
    if not defm: return None,'nodef'
    rtype=defm.group(1).strip(); near=defm.group(2)=='near'
    params=defm.group(3).strip()
    if params=='void': params='void'
    newdef='%s %s %s(%s)'%(rtype,'__near __cdecl' if near else 'FN',xname,params)
    body=body[:defm.start()]+newdef+body[defm.end():]
    # calls
    def repcall(mm):
        nm=mm.group(1)
        if nm==fname: return xname+'('
        try: cn,kind=callname(nm,seg)
        except Exception as e: raise ValueError(str(e))
        externs[cn]=kind
        return cn+'('
    try:
        body=re.sub(r'\b((?:thunk_)?FUN_[0-9a-f]{4}_[0-9a-f]{4})\(',repcall,body)
    except ValueError as e: return None,'call:'+str(e)
    if re.search(r'\b(?:thunk_)?FUN_[0-9a-f]{4}_[0-9a-f]{4}\b',body): return None,'funcptr'
    # globals
    def repg(mm):
        nm=mm.group(0); s=int(mm.group(2),16); o=int(mm.group(3),16); lin=s*16+o
        if DG_LIN<=lin<DG_LIN+0x10000:
            g='g_%04x'%(lin-DG_LIN); gl[g]=lin; return g
        return '(*(u8 FAR*)MK_FP(0x%04x,0x%04x))'%(s-LB if s>=LB else s,o)
    body=re.sub(r'\b_?(DAT|PTR_DAT|s_\w*?|u_\w*?|PTR_s\w*?|PTR_\w+?|BYTE|WORD)_([0-9a-f]{4})_([0-9a-f]{4})\b',repg,body)
    gaddr='%04x:%04x'%(seg+LB,off)
    vinfo=VARS.get(gaddr,{})
    # Ghidra partial accesses  var._off_size_
    def reppart(mm):
        v,o,z=mm.group(1),int(mm.group(2)),int(mm.group(3))
        t={1:'u8',2:'u16',4:'u32'}.get(z,'u8')
        return '(*(%s FAR*)((u8 FAR*)&%s + %d))'%(t,v,o)
    body=re.sub(r'\b(\w+)\._(\d+)_(\d+)_',reppart,body)
    # near (2-byte) pointer variables -> DGROUP-based pointers
    far4={k for k,v in vinfo.items() if v[0]==4}
    def from_far(nm):
        for am in re.finditer(r'\b'+re.escape(nm)+r'\s*=\s*([^;]+);',body):
            ids=set(re.findall(r'\b[a-zA-Z_]\w*\b',am.group(1)))
            if ids & far4: return True
        return False
    def repdecl(mm):
        ty,stars,nm,arr=mm.group(1),mm.group(2),mm.group(3),mm.group(4) or ''
        vi=vinfo.get(nm)
        if vi and stars and vi[0]==2 and not arr and not from_far(nm):
            return '%s NP %s%s%s'%(ty,stars,nm,arr)
        return mm.group(0)
    body=re.sub(r'(?<=[\n(,])(\s*(?:unsigned )?\w+) (\*+)(\w+)(\[\w+\])?(?=[;,)])',lambda mm: repdecl(type('M',(),{'group':lambda self,i,mm=mm:[mm.group(0),mm.group(1),mm.group(2),mm.group(3),mm.group(4)][i]})()),body)
    # DGROUP segment value rendered by Ghidra as a pointer to DGROUP:2410
    def repseg(mm):
        g=int(mm.group(2),16); k=int(mm.group(3),0) if mm.group(3) else 0
        return 'DGSEG' if g+k==0x2410 else mm.group(0)
    body=re.sub(r'\((?:\w+(?: \w+)?) (?:FAR)?\*\)(?:g_)([0-9a-f]{4})(?: \+ (0x[0-9a-f]+|\d+))?',lambda mm: ('DGSEG' if int(mm.group(1),16)+(int(mm.group(2),0) if mm.group(2) else 0)==0x2410 else mm.group(0)),body)
    body=re.sub(r'&?\bg_2410\b(?!\s*\[)','DGSEG',body)
    # local/param var types
    vtypes={}
    for vm in re.finditer(r'^\s+([\w ]+?)\s+\**(\w+)(\[\w+\])?;\s*$',body,re.M):
        vtypes[vm.group(2)]=vm.group(1)
    for pm in re.finditer(r'([\w ]+?)\s*(\*?)\s*(param_\d+)',params):
        vtypes[pm.group(3)]=pm.group(1)+pm.group(2)
    INTT=('int','uint','undefined2','short','ushort','word','char','byte','undefined1','long','ulong','undefined4')
    # near-offset pointer casts: (T *)(<int expr>)  or (T *)<int var> or (T *)0x...
    def is_intexpr(e):
        e=e.strip()
        if re.match(r'^-?(0x[0-9a-f]+|\d+)$',e): return True
        # r8: drop C cast tokens like (uint) / (unsigned char) before looking at identifiers
        e=re.sub(r'\((?:unsigned |signed )?(?:int|uint|undefined[124]|short|ushort|word|char|uchar|byte|long|ulong|dword|u8|s8|u16|s16|u32|s32)\)','',e)
        ids=re.findall(r'\b[a-zA-Z_]\w*\b',e)
        if not ids: return True
        for i in ids:
            if i.startswith('g_'):
                gt=gtype(gl.get(i,-1))
                if gt and gt[0] in ('u8','s8','u16','s16','char') and not gt[1]: continue
                if gt is None and i in gl: continue   # untyped DGROUP global: Ghidra used it as a scalar
                return False
            ty=vtypes.get(i)
            if ty is None or ty.strip() not in INTT: return False
        return True
    segsl=es_segs(seg,off,SIZES.get(fname,0x200))
    other=sorted(x for x in segsl if x!=0x1410)
    if len(other)>1: return None,'multi-farseg'
    NEARSEG='MK_DG' if not other else 'MK_S%04x'%other[0]
    def is4(v):
        if v.startswith('g_') and re.search(r'\(ulong\)'+re.escape(v)+r' >> 0x10',body): return True
        if v.startswith('g_'):
            # g_ names were mapped from DGROUP linear addresses
            t_=gtype(gl.get(v,-1)); return bool(t_) and t_[0] in ('u32','s32','void FAR*') and not t_[1]
        if vinfo.get(v,(0,))[0]==4: return True
        return vtypes.get(v,'').strip() in ('undefined4','ulong','long','dword') or vtypes.get(v,'').strip().endswith('*') and v.startswith('param_') and False
    OFFC=r'\((?:int|uint|undefined2)\)\s*(?:\(\w+(?: \w+)? (?:FAR)?\*+\))?\s*(\w+)'
    offvar={}
    for am in re.finditer(r'\b(\w+) = '+OFFC+r';',body):
        if is4(am.group(2)) and not is4(am.group(1)): offvar.setdefault(am.group(1),set()).add(am.group(2))
    # propagate: a 2-byte var assigned an expression built from an offset var inherits its source
    for _ in range(4):
        ch=False
        for am in re.finditer(r'\b(\w+) = ([^;=,]+)',body):
            lhs=am.group(1)
            if is4(lhs) or lhs in offvar: continue
            for v,src in list(offvar.items()):
                if re.search(r'\b'+re.escape(v)+r'\b',am.group(2)):
                    offvar.setdefault(lhs,set()).update(src); ch=True
        if not ch: break
    def segsrcs(e):
        r=set()
        for cm in re.finditer(OFFC,e):
            if is4(cm.group(1)): r.add(cm.group(1))
        for v,src in offvar.items():
            if re.search(r'\b'+re.escape(v)+r'\b',e):
                if len(src)>1: return {'?a','?b'}
                r|=src
        return r
    segvar={}
    for am in re.finditer(r'\b(\w+) = \(undefined2\)\(\(ulong\)(\w+) >> 0x10\);',body):
        segvar[am.group(1)]=am.group(2)
    for S,X in segvar.items():
        # argument pair "A,S" inside a call -> one far pointer with X's segment and A's offset
        body=re.sub(r'(?<=[(,])(\s*)([\w&][^,()]*?(?:\([^()]*\))?[^,()]*?),\s*'+re.escape(S)+r'\s*(?=[,)])',
                    lambda mm: '%s(void FAR*)MK_FP((u16)((u32)(%s)>>16),(u16)(%s))'%(mm.group(1),X,mm.group(2)), body)
    out=[]; i=0
    castre=re.compile(r'\((\w+(?: \w+)?) \*\)')
    while True:
        mm=castre.search(body,i)
        if not mm: out.append(body[i:]); break
        out.append(body[i:mm.start()]); j=mm.end()
        # find operand
        if j<len(body) and body[j]=='(':
            depth=0; k=j
            while k<len(body):
                if body[k]=='(': depth+=1
                elif body[k]==')':
                    depth-=1
                    if depth==0: break
                k+=1
            opnd=body[j+1:k]; end=k+1
        else:
            mo=re.match(r'-?\w+',body[j:]); opnd=mo.group(0) if mo else ''; end=j+len(opnd)
        ty=mm.group(1)
        srcs=segsrcs(opnd) if opnd else set()
        if len(srcs)==1 and not re.search(r'[?]',opnd):
            # offset expression derived from one 4-byte far value: keep that value's segment
            X=srcs.pop()
            out.append('((%s FAR*)MK_FP((u16)((u32)(%s)>>16),(u16)(%s)))'%(ty,X,opnd)); i=end; continue
        if opnd and is_intexpr(opnd):
            out.append('((%s FAR*)%s(%s))'%(ty,NEARSEG,opnd)); i=end
        else:
            out.append('(%s FAR*)'%ty); i=mm.end()
    body=''.join(out)
    # declarations of pointer locals: make far explicit (default in -ml anyway)
    hdr=['#include "ghidra.h"']
    if other and NEARSEG in body:
        hdr.append('extern char FAR s_%04x[];'%other[0])
        hdr.append('#define %s(x) ((void FAR*)(s_%04x + (u16)(x)))'%(NEARSEG,other[0]))
    for g,lin in sorted(gl.items()):
        ty=gtype(lin)
        if re.search(r'\(ulong\)'+g+r' >> 0x10',body) and (ty is None or ty[0] in ('u16','s16','u8','s8')) and not (ty and ty[1]): ty=('u32','')
        if ty is None: ty=('u8','[]') if re.search(r'\b'+g+r'\s*\[',body) or ('&'+g) in body else ('u16','')
        hdr.append('extern %s FAR %s%s;'%(ty[0],g,ty[1]))
    for cn,kind in sorted(externs.items()):
        hdr.append(('extern int FN %s();' if kind=='far' else 'extern int __near __cdecl %s();')%cn)
    rl=RET.get(gaddr)
    rk={'void':'void'}.get(rtype)
    if rk is None and rl is not None:
        rk={0:'void',1:'al',2:'ax',4:'dxax'}.get(rl,'dxax')
    if rk is None:
        base=rtype.replace('*','').strip()
        if '*' in rtype: rk='dxax'
        elif base in ('char','byte','undefined1','bool','uchar'): rk='al'
        elif base in ('long','ulong','undefined4','dword'): rk='dxax'
        else: rk='ax'
    return '\n'.join(hdr)+'\n'+body, dict(name=xname,seg=seg,off=off,ret=rk,near=near,fname=fname)

if __name__=='__main__':
    od=ROOT+'/src/auto'; os.makedirs(od,exist_ok=True)
    META_ONLY='--meta-only' in sys.argv   # the export: print meta, write nothing
    for p in [a for a in sys.argv[1:] if a!='--meta-only']:
        try: c,meta=convert(p)
        except Exception as e: c,meta=None,'exc:'+repr(e)[:80]
        if c is None: print(json.dumps(dict(file=os.path.basename(p),skip=meta))); continue
        if not META_ONLY: open(os.path.join(od,meta['name']+'.c'),'w').write(c)
        meta['file']=os.path.basename(p); print(json.dumps(meta))
