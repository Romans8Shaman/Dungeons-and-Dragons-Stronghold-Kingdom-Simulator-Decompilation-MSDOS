#!/usr/bin/env python3
"""hybrid_audit.py (r16z): for every counted function (analysis/verified.tsv) measure how many
of its compiled code bytes come from inline byte helpers (#pragma aux NAME = 0x.. ...) and how many
from compiled C. A function is HYBRID when the helpers carry its core logic:
  - helper bytes > 30% of the function's code bytes, or
  - a helper contains a loop (a backward branch inside the helper bytes).
Helper bytes are counted as the occurrences of each helper's byte string in the object's code
(non-overlapping), so every inlined use counts. Writes analysis/hybrid.txt (hybrids) and
analysis/hybrid_audit.tsv (all functions with any helper bytes)."""
import sys, os, re, glob
sys.path.insert(0, os.path.dirname(__file__))
import omf, capstone
ROOT = '/workspace/stronghold_ks'
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_16)
KW = re.compile(r'\b(parm|value|modify|loadds|far|near|aborts)\b')
def helpers(src):
    txt = src.replace('\\\n', ' ')
    out = {}
    for m in re.finditer(r'#pragma\s+aux\s+(\w+)\s*=\s*([^\n]*)', txt):
        body = m.group(2); k = KW.search(body)
        if k: body = body[:k.start()]
        bs = [int(x, 16) for x in re.findall(r'0x([0-9a-fA-F]{1,2})\b', body)]
        if bs: out[m.group(1)] = bytes(bs)
    return out
def has_loop(b):
    for i in MD.disasm(b, 0):
        if i.mnemonic.startswith('j') or i.mnemonic.startswith('loop'):
            try: t = int(i.op_str, 16)
            except ValueError: continue
            if t <= i.address: return True
    return False
def count(code, pat):
    n = p = 0
    while True:
        q = code.find(pat, p)
        if q < 0: return n
        n += 1; p = q + len(pat)
def main():
    names = [l.split('\t')[0] for l in open(ROOT + '/analysis/verified.tsv') if l.startswith('x_')]
    dto = {l.split('\t')[0] for l in open(ROOT + '/analysis/status_r15.tsv') if '\tDIFFTEST-ONLY' in l}
    names = [n for n in names if n not in dto]   # official count only
    rows = []; hyb = []
    for n in names:
        src = ROOT + '/src/c/%s/%s.c' % (n[2:6], n)
        obj = ROOT + '/build/c/%s.obj' % n
        if not (os.path.exists(src) and os.path.exists(obj)): continue
        h = helpers(open(src, errors='replace').read())
        if not h: continue
        o = omf.Obj(obj)
        code = b''.join(bytes(o.data[i]) for i, sg in enumerate(o.segs) if sg and 'CODE' in sg['cls'].upper())
        hb = 0; loops = []
        for nm, b in h.items():
            c = count(code, b); hb += c * len(b)
            if c and has_loop(b): loops.append(nm)
        pct = 100.0 * hb / max(1, len(code))
        tag = 'HYBRID' if (pct > 30 or loops) else 'c'
        rows.append((n, len(code), hb, pct, ','.join(loops), tag))
        if tag == 'HYBRID': hyb.append(rows[-1])
    with open(ROOT + '/analysis/hybrid_audit.tsv', 'w') as f:
        f.write('# name\tcode_bytes\thelper_bytes\thelper_pct\thelpers_with_loops\ttag  (tools/hybrid_audit.py)\n')
        for r in rows: f.write('%s\t%d\t%d\t%.1f\t%s\t%s\n' % r)
    with open(ROOT + '/analysis/hybrid.txt', 'w') as f:
        f.write('# HYBRID counted functions: inline helpers carry the core logic (>30% of code bytes or a\n'
                '# loop inside a helper). They pass all tests but need a true-C rewrite later. (hybrid_audit.py)\n')
        for r in hyb: f.write('%s\thelper %d/%d bytes (%.1f%%)\tloop helpers: %s\n' % (r[0], r[2], r[1], r[3], r[4] or '-'))
    print('official %d | with helpers %d | hybrid %d | true C %d' % (len(names), len(rows), len(hyb), len(names) - len(hyb)))
    for r in sorted(rows, key=lambda r: -r[3])[:25]: print('%-14s %5d %5d %5.1f%% %-20s %s' % r)
main()
