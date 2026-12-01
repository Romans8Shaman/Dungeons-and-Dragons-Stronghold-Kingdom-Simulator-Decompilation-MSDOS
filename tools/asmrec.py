#!/usr/bin/env python3
"""asmrec.py <flatseg hex> <out.asm> : reconstruct a code segment as NASM source that
reassembles byte-identically (verified). Branch targets become labels, relocated
segment words become symbolic (SEG_<table seg>), instructions whose NASM encoding
differs from the original are emitted as `db` with the mnemonic as a comment.
Non-code gaps (not reached by recursive descent from known entry points) are `db`."""
import sys, os, json, struct, subprocess, tempfile, re
import capstone
ROOT='/workspace/stronghold_ks'
sys.path.insert(0,ROOT+'/tools')
d=open(ROOT+'/analysis/STRONG_FLAT.EXE','rb').read()
hs=struct.unpack_from('<H',d,8)[0]*16; img=d[hs:]
nrel=struct.unpack_from('<H',d,6)[0]
RELS=set()
for i in range(nrel):
    off,seg=struct.unpack_from('<HH',d,0x40+4*i); RELS.add(seg*16+off)
OV=json.load(open(ROOT+'/analysis/overlays.json'))
def seginfo(fs):
    for o in OV['overlays']:
        if o['flatseg']==fs: return o['codesize'], o['entries']
    for s in OV['segs']:
        if s[0]==fs and s[2]==1: return s[1], []
    raise SystemExit('unknown seg')
md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16); md.detail=True
INC=ROOT+'/src/asm/tasm.inc'
RR={'add':(0x02,0x03),'or':(0x0a,0x0b),'adc':(0x12,0x13),'sbb':(0x1a,0x1b),'and':(0x22,0x23),'sub':(0x2a,0x2b),
    'xor':(0x32,0x33),'cmp':(0x3a,0x3b),'mov':(0x8a,0x8b)}
R8=('al','cl','dl','bl','ah','ch','dh','bh'); R16=('ax','cx','dx','bx','sp','bp','si','di')
def candidates(txt):
    yield txt
    m=re.match(r'^(\w+) (\w\w), (\w\w)$',txt)
    if m and m.group(1) in RR:
        op,a,b=m.groups()
        if a in R16 and b in R16: yield 'TRR 0x%02x, %s, %s'%(RR[op][1],a,b)
        if a in R8 and b in R8: yield 'TRR 0x%02x, %s, %s'%(RR[op][0],a,b)
    m=re.match(r'^(.*), (-?0x[0-9a-f]+|-?\d+)(\s*;.*)?$',txt)
    if m:
        yield '%s, strict word %s%s'%(m.group(1),m.group(2),m.group(3) or '')
        yield '%s, strict byte %s%s'%(m.group(1),m.group(2),m.group(3) or '')
    m=re.match(r'^(\w+) (byte|word) \[(.*)\]$',txt)
def nasm_bytes(lines):
    with tempfile.TemporaryDirectory() as t:
        open(t+'/a.asm','w').write('bits 16\n%include "'+INC+'"\n'+'\n'.join(lines)+'\n')
        r=subprocess.run(['nasm','-f','bin','-o',t+'/a.bin',t+'/a.asm'],capture_output=True,text=True)
        if r.returncode: return None
        return open(t+'/a.bin','rb').read()
def main():
    fs=int(sys.argv[1],16); out=sys.argv[2]
    size,entries=seginfo(fs)
    base=fs*16; code=img[base:base+size]
    # entry points: overlay entries + Ghidra function starts in this segment
    starts=set(entries)
    import glob
    fl=sorted(glob.glob(ROOT+'/ghidra_out/funcs_v*.tsv'))[-1]
    for l in open(fl):
        a=l.split('\t')[0]; sg,of=[int(x,16) for x in a.split(':')]
        lin=(sg-0x1000)*16+of
        if base<=lin<base+size: starts.add(lin-base)
    # recursive descent
    insn={}; work=sorted(starts); labels=set(starts)
    while work:
        pc=work.pop()
        while 0<=pc<size and pc not in insn:
            ins=next(md.disasm(code[pc:pc+16],pc),None)
            if ins is None: break
            insn[pc]=ins
            m=ins.mnemonic
            if m.startswith('j') or m in ('call','loop','loope','loopne','jcxz'):
                if ins.operands and ins.operands[0].type==capstone.x86.X86_OP_IMM and ins.bytes[0]!=0xea and ins.bytes[0]!=0x9a:
                    t=ins.operands[0].imm & 0xffff
                    if 0<=t<size: labels.add(t); work.append(t)
            if m in ('ret','retf','iret','jmp') or (m=='jmp'): 
                if m!='jmp' or True: break
            pc+=ins.size
    # check overlaps
    cov=bytearray(size)
    for pc,ins in insn.items():
        for k in range(ins.size): cov[pc+k]+=1
    bad=[i for i,c in enumerate(cov) if c>1]
    lines=['; reconstructed from STRONG.EXE flat seg %04x (%d bytes)'%(fs,size),'bits 16','%include "tasm.inc"','org 0']
    pc=0; ndb=0; nins=0; ndbins=0
    while pc<size:
        if pc in labels: lines.append('L_%04x:'%pc)
        ins=insn.get(pc)
        if ins is not None and not any(cov[pc+k]>1 for k in range(ins.size)):
            b=bytes(code[pc:pc+ins.size])
            txt=render(ins,labels,size)
            relhere=[k for k in range(ins.size) if base+pc+k in RELS]
            ok=False
            if txt and relhere:
                # relocated immediates/segments assemble to the same bytes in the flat image;
                # mark them so the build keeps the original relocation entry
                txt=txt+'   ; [reloc]'
            if txt:
                for cand in candidates(txt):
                    nb=nasm_bytes(['org %d'%pc]+[ 'L_%04x equ %d'%(l,l) for l in labels_used(cand)]+[cand])
                    if nb==b: ok=True; txt=cand; break
            if ok: lines.append('    '+txt); nins+=1
            else:
                lines.append('    db '+','.join('0x%02x'%x for x in b)+'   ; '+ins.mnemonic+' '+ins.op_str+(' [reloc]' if relhere else '')); ndbins+=1
            pc+=ins.size; continue
        # data byte run
        j=pc
        while j<size and (insn.get(j) is None or any(cov[j+k]>1 for k in range(insn[j].size))) and (j==pc or j not in labels): j+=1
        lines.append('    db '+','.join('0x%02x'%x for x in code[pc:j])); ndb+=j-pc; pc=j
    open(out,'w').write('\n'.join(lines)+'\n')
    r=subprocess.run(['nasm','-f','bin','-I',ROOT+'/src/asm/','-o',out+'.bin',out],capture_output=True,text=True)
    same = r.returncode==0 and open(out+'.bin','rb').read()==bytes(code)
    print(json.dumps(dict(seg='%04x'%fs,size=size,ins=nins,db_ins=ndbins,data_bytes=ndb,identical=same,err=r.stderr[:300])))
def labels_used(t): return [int(x,16) for x in re.findall(r'L_([0-9a-f]{4})',t)]
def render(ins,labels,size):
    m=ins.mnemonic; o=ins.op_str
    if m.startswith('j') or m in ('call','loop','loope','loopne','jcxz'):
        if ins.bytes[0] in (0xea,0x9a):
            off,sg=struct.unpack_from('<HH',ins.bytes,1)
            return '%s 0x%04x:0x%04x'%('call' if ins.bytes[0]==0x9a else 'jmp',sg,off)
        if ins.operands and ins.operands[0].type==capstone.x86.X86_OP_IMM:
            t=ins.operands[0].imm&0xffff
            if t not in labels or t>=size: return None
            kind='short ' if ins.size==2 and m!='call' else ('near ' if m in('jmp',) or m.startswith('j') else '')
            if m in ('loop','loope','loopne','jcxz'): kind=''
            return '%s %sL_%04x'%(m,kind,t)
        return None
    # capstone -> nasm syntax tweaks
    o=o.replace(' ptr ',' ')
    o=re.sub(r'\b(es|cs|ss|ds|fs|gs):\[',r'[\1:',o)
    base=m.split()[-1]
    if base in ('lodsb','lodsw','stosb','stosw','movsb','movsw','scasb','scasw','cmpsb','cmpsw','insb','insw','outsb','outsw'):
        pre=[]
        for b in ins.bytes[:-1]:
            pre.append({0x26:'es',0x2e:'cs',0x36:'ss',0x3e:'ds',0xf3:('repe' if base[:4] in ('scas','cmps') else 'rep'),0xf2:'repne'}.get(b,'?'))
        if '?' in pre: return None
        return ' '.join(pre+[base])
    if m in ('lcall','ljmp'):
        if ins.bytes[0] in (0x9a,0xea):
            off,sg=struct.unpack_from('<HH',ins.bytes,1)
            return '%s 0x%04x:0x%04x'%('call' if m=='lcall' else 'jmp',sg,off)
        return (('call far ' if m=='lcall' else 'jmp far ')+o.replace('dword ','')).strip()
    if m=='retf' and o=='': return 'retf'
    if m=='cdq' and ins.bytes==b'\x99': return 'cwd'
    if m=='cwde' and ins.bytes==b'\x98': return 'cbw'
    return (m+' '+o).strip()
if __name__=='__main__': main()
