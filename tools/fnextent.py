#!/usr/bin/env python3
"""fnextent.py NAME... (r16z): the full code extent of a function, by recursive descent from
its entry (direct jumps/branches followed, near jump tables `jmp word ptr cs:[bx+T]` read while the
entries point inside the function's window), bounded by the next known function start in the same
segment. reach(name) -> sorted instruction offsets; prints first/last offset and the count.
Replaces showasm's "up to the first ret within 0x200 bytes" for coverage checks (showasm stopped
early on x_4f37_0813, whose code runs past 0x200 bytes)."""
import sys, os, re, struct
sys.path.insert(0, os.path.dirname(__file__))
from retuse import MD, IMG
from capstone import x86
R = '/workspace/stronghold_ks'
def _names():
    s = set()
    for l in open(R + '/analysis/status_r15.tsv'):
        m = re.match(r'x_([0-9a-f]{4})_([0-9a-f]{4})', l)
        if m: s.add((int(m.group(1), 16), int(m.group(2), 16)))
    for d in ('src/auto', 'src/manual', 'src/manual_wip'):
        for f in os.listdir(R + '/' + d):
            m = re.match(r'x_([0-9a-f]{4})_([0-9a-f]{4})', f)
            if m: s.add((int(m.group(1), 16), int(m.group(2), 16)))
    return s
NAMES = _names()
def window(sg, of):
    nxt = [o for (s, o) in NAMES if s == sg and o > of]
    return min(nxt) if nxt else min(of + 0x4000, 0x10000)
def reach(n):
    sg, of = int(n[2:6], 16), int(n[7:11], 16)
    lim = window(sg, of); base = sg * 16
    seen = set(); work = [of]
    while work:
        a = work.pop()
        while of <= a < lim and a not in seen:
            ins = next(MD.disasm(bytes(IMG[base + a:base + a + 16]), a), None)
            if ins is None: break
            seen.add(a); m = ins.mnemonic; nx = a + ins.size
            op = ins.operands[0] if ins.operands else None
            if m in ('ret', 'retf', 'iret', 'hlt'): break
            if m.startswith('j') or m.startswith('loop') or m == 'jcxz':
                if op is not None and op.type == x86.X86_OP_IMM:
                    work.append(op.imm & 0xffff)
                    if m == 'jmp': break
                elif m == 'jmp':
                    # jump table: jmp word ptr cs:[bx + T]
                    if op is not None and op.type == x86.X86_OP_MEM and op.mem.disp:
                        t = op.mem.disp & 0xffff
                        for k in range(64):
                            e = struct.unpack_from('<H', IMG, base + t + 2 * k)[0]
                            if not (of <= e < lim): break
                            work.append(e)
                    break
            a = nx
    return sorted(seen)
if __name__ == '__main__':
    for n in sys.argv[1:]:
        r = reach(n); print(n, 'first %x last %x count %d' % (r[0], r[-1], len(r)))
