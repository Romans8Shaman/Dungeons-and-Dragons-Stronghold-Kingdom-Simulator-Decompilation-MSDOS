#!/usr/bin/env python3
"""retwidth.py (r16): 16- vs 32-bit return audit for the verified set.
For each verified function: the return width it was tested with, and the call sites that
EXPLICITLY read DX (or AH) after the call before overwriting it (a ret / indirect jump right
after the call is not counted, unlike retuse.py's conservative rule). Prints the risky ones:
callers read DX but the test compared only AX/AL/nothing."""
import sys, json, re
sys.path.insert(0, '/workspace/stronghold_ks/tools')
import retuse
from retuse import MD, IMG, names, x86

def strict(lin, depth, pending, seen0=0):
    used = set(); k = lin; seen = seen0
    while seen < 16 and pending:
        ins = next(MD.disasm(IMG[k:k+16], k), None)
        if ins is None: break
        rr, ww = ins.regs_access(); rd = names(rr); wr = names(ww); m = ins.mnemonic
        if m in ('ret', 'retf', 'iret') or m.startswith('call') or m.startswith('lcall'): break
        if ('ax' in rd or 'ah' in rd) and 'ah' in pending: used.add('ah')
        if ('ax' in rd or 'al' in rd) and 'al' in pending: used.add('al')
        if 'al' in pending and ('ax' in wr or 'al' in wr) and not ('ax' in rd or 'al' in rd): pending.discard('al')
        if ('dx' in rd or 'dh' in rd or 'dl' in rd) and 'dx' in pending: used.add('dx')
        if m == 'push' and ins.op_str == 'dx' and 'dx' in pending: used.add('dx')
        if m == 'push' and ins.op_str == 'ax': used |= {'ah', 'al'} & pending
        if 'ah' in pending and ('ax' in wr or 'ah' in wr) and not ('ax' in rd or 'ah' in rd): pending.discard('ah')
        if ins.bytes == b'\x98': pending.discard('ah')
        if 'dx' in pending and 'dx' in wr and 'dx' not in rd: pending.discard('dx')
        if ins.bytes == b'\x99': pending.discard('dx')
        pending = pending - used
        if m.startswith('j') or m.startswith('loop'):
            if ins.operands and ins.operands[0].type == x86.X86_OP_IMM and ins.bytes[0] != 0xea:
                t = (k - ins.address) + (ins.operands[0].imm & 0xffff)
                if depth > 0: used |= strict(t, depth-1, set(pending), seen+1)
                if m == 'jmp': break
            else: break
        k += ins.size; seen += 1
    return used

def site_uses(seg, off):
    out = []
    for s in retuse.all_calls().get(seg*16+off, []):
        u = strict(s, 3, {'al', 'ah', 'dx'})
        if u: out.append((s, sorted(u)))
    return out

if __name__ == '__main__':
    data = json.load(open('/workspace/stronghold_ks/analysis/retwidth_r16.json'))
    order = {'void': -1, 'al': 0, 'ax': 1, 'dxax': 2, '?': -2}
    risky = []
    for n, declared, rk, at, ns, narrowed in data:
        seg, off = int(n[2:6], 16), int(n[7:11], 16)
        su = site_uses(seg, off)
        dx = [s for s, u in su if 'dx' in u]; ah = [s for s, u in su if 'ah' in u]
        al = [s for s, u in su if 'al' in u]
        need = 'dxax' if dx else ('ax' if ah else 'al' if al else None)
        tested = declared
        if declared in ('ax', 'dxax') and not at and rk and order[rk] < order[declared]: tested = rk
        if need and order.get(need, -1) > order.get(tested, -1):
            risky.append((n, declared, tested, need, at, len(dx), len(ah), ns))
    for r in risky: print('\t'.join(map(str, r)))
    print('risky', len(risky), 'of', len(data), file=sys.stderr)

def func_insns(seg, off, maxlen=0x1800):
    """linear disassembly from the entry up to the last ret reachable without gaps"""
    base = seg*16
    code = IMG[base+off: base+off+maxlen]
    out = []
    for ins in MD.disasm(code, off):
        out.append(ins)
        if ins.mnemonic in ('retf', 'ret', 'iret') and ins.address > off:
            pass
    return out

def back(ins, k, n=4):
    """up to n straight-line instructions before index k (stop at jumps/calls)"""
    out = []
    j = k - 1
    while j >= 0 and len(out) < n:
        m = ins[j].mnemonic
        if m.startswith('j') or m.startswith('call') or m.startswith('lcall') or m.startswith('ret') or m.startswith('loop'): break
        out.append(ins[j]); j -= 1
    return out

EPI = ('pop', 'leave', 'retf', 'ret')
def deliberate(seg, off, size):
    """which of al/ah/dx the original sets just before its epilogue(s): returns set"""
    ins = [i for i in MD.disasm(IMG[seg*16+off: seg*16+off+size], off)]
    addr = {i.address: k for k, i in enumerate(ins)}
    res = set(); epis = []
    for k, i in enumerate(ins):
        if i.mnemonic in ('retf', 'ret'):
            j = k
            while j > 0 and (ins[j-1].mnemonic in ('pop', 'leave') or (ins[j-1].mnemonic == 'mov' and ins[j-1].op_str == 'sp, bp')):
                j -= 1
            epis.append(ins[j].address)
    preds = []
    for k, i in enumerate(ins):
        if i.mnemonic.startswith('j') and i.operands and i.operands[0].type == x86.X86_OP_IMM:
            t = i.operands[0].imm & 0xffff
            if t in epis and k > 0 and i.mnemonic == 'jmp':
                preds += [x for x in back(ins, k)]
    for e in epis:
        k = addr[e]
        if k > 0 and not ins[k-1].mnemonic.startswith('jmp'): preds += back(ins, k)
    for p in preds:
        if p is None: continue
        rr, ww = p.regs_access(); wr = names(ww)
        if p.mnemonic in ('mov', 'xor', 'sub', 'add', 'or', 'and', 'inc', 'dec', 'neg', 'les', 'cwd', 'cbw', 'sbb', 'adc', 'shl', 'shr', 'sar', 'not', 'lea', 'imul', 'mul', 'div', 'idiv', 'xchg') or p.bytes in (b'\x98', b'\x99'):
            if 'ax' in wr or 'al' in wr: res.add('al')
            if 'ax' in wr or 'ah' in wr: res.add('ah')
            if 'dx' in wr or 'dl' in wr or 'dh' in wr: res.add('dx')
    return res, len(preds)
