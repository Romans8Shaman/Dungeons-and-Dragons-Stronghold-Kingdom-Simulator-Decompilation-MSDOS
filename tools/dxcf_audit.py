#!/usr/bin/env python3
"""dxcf_audit.py (r16z): for every verified function, find call sites whose following code
reads DX or the carry flag (CF) after the call before overwriting it (straight-line + up to 3
branch levels, like retwidth.py's strict scan). Prints NAME<TAB>dx_sites<TAB>cf_sites for the ones
with any; those must be re-tested with difftest --cmp-dxcf."""
import sys
sys.path.insert(0, '/workspace/stronghold_ks/tools')
import retuse
from retuse import MD, IMG, names, x86
from capstone import x86_const as X
CF_TEST = X.X86_EFLAGS_TEST_CF
CF_WRITE = X.X86_EFLAGS_MODIFY_CF | X.X86_EFLAGS_RESET_CF | X.X86_EFLAGS_SET_CF | X.X86_EFLAGS_UNDEFINED_CF

def strict(lin, depth, pending, seen0=0):
    used = set(); k = lin; seen = seen0; half = set()
    while seen < 16 and pending:
        ins = next(MD.disasm(IMG[k:k+16], k), None)
        if ins is None: break
        rr, ww = ins.regs_access(); rd = names(rr); wr = names(ww); m = ins.mnemonic
        if m in ('ret', 'retf', 'iret') or m.startswith('call') or m.startswith('lcall'): break
        if m in ('xor', 'sub') and ins.op_str in ('dx, dx', 'dl, dl', 'dh, dh'): rd = rd - {'dx', 'dl', 'dh'}   # zeroing idiom: no read
        rdx = {'dx', 'dh', 'dl'} & rd
        if 'dx' in rdx or (m == 'push' and ins.op_str == 'dx'): rdx = {'dl', 'dh'}
        if 'dx' in pending and rdx - half: used.add('dx')
        if 'dx' in pending and 'dx' in wr and 'dx' not in rd: pending.discard('dx')
        # r16z: a byte write of DL and then DH (e.g. mov dl,[x]; mov dh,0) overwrites all of DX;
        # count a read only if the other half is still the callee's when DX is read
        if 'dx' in pending and m == 'mov' and ins.op_str[:4] in ('dl, ', 'dh, ') and 'dx' not in (rd - {'dl', 'dh'}):
            half.add(ins.op_str[:2])
            if half >= {'dl', 'dh'}: pending.discard('dx')
        if ins.bytes == b'\x99': pending.discard('dx')
        fl = ins.eflags
        if 'cf' in pending and (fl & CF_TEST or m in ('pushf', 'lahf', 'pushfw')): used.add('cf')
        if 'cf' in pending and fl & CF_WRITE and not fl & CF_TEST: pending.discard('cf')
        pending = pending - used
        if m.startswith('j') or m.startswith('loop'):
            if ins.operands and ins.operands[0].type == x86.X86_OP_IMM and ins.bytes[0] != 0xea:
                t = ins.operands[0].imm   # linear (disassembled at its linear address; retwidth.py masked this to 16 bits, wrong above 64K)
                if depth > 0: used |= strict(t, depth-1, set(pending), seen+1)
                if m == 'jmp': break
            else: break
        k += ins.size; seen += 1
    return used

names_v = [l.split('\t')[0] for l in open('/workspace/stronghold_ks/analysis/verified.tsv') if l.startswith('x_')]
n_any = 0
for n in names_v:
    seg, off = int(n[2:6], 16), int(n[7:11], 16)
    dx = cf = 0
    for s in retuse.all_calls().get(seg*16+off, []):
        u = strict(s, 3, {'dx', 'cf'})
        dx += 'dx' in u; cf += 'cf' in u
    if dx or cf:
        n_any += 1; print('%s\t%d\t%d' % (n, dx, cf))
print('with DX/CF use:', n_any, 'of', len(names_v), file=sys.stderr)
