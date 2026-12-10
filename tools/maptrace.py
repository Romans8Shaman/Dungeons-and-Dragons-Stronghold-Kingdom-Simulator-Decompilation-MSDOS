import sys, os, pickle
sys.path.insert(0, '/workspace/stronghold_ks/tools')
# Address-mapping tracer (mandate session, part 150): like firstdiv.py but records
# EVERY instruction (address, bytes, full register set incl. CS/IP/SS/EFLAGS) plus
# every memory write, for one trial, on both runs. The two runs place the function
# under test at different addresses (original at LB+seg, candidate in the F800
# scratch window); firstdiv's out-of-own-code comparison cannot see inside either
# code region, so a divergence whose mechanism lives inside own code (e.g. a wild
# transfer into own segment bytes) is invisible to it. This tracer dumps both full
# traces so an offline pass can align them in window-offset space and pinpoint the
# exact transfer step where the candidate's path leaves the original's.
# Usage: TRIAL=k OUTDIR=dir python3 tools/maptrace.py SEG:OFF obj <difftest args>
import emu, difftest, fnextent
from unicorn import UC_HOOK_CODE, UC_HOOK_MEM_WRITE
from unicorn.x86_const import *

TR = int(os.environ.get('TRIAL', '0'))
OUTDIR = os.environ.get('OUTDIR', '/tmp/maptrace')
os.makedirs(OUTDIR, exist_ok=True)
CNT = [0]
OUT = []      # per-run instruction traces
WRITES = []   # per-run memory writes: (step_idx, addr, size, value)
RESULTS = []  # per-run (err, final regs dict)
RG = (UC_X86_REG_AX, UC_X86_REG_BX, UC_X86_REG_CX, UC_X86_REG_DX, UC_X86_REG_SI,
      UC_X86_REG_DI, UC_X86_REG_ES, UC_X86_REG_SP, UC_X86_REG_BP, UC_X86_REG_DS,
      UC_X86_REG_SS, UC_X86_REG_CS, UC_X86_REG_IP, UC_X86_REG_EFLAGS)

ORs = emu.Run.__init__
def rinit(s, *a, **k):
    ORs(s, *a, **k)
    if CNT[0] == TR:
        L = []; W = []
        OUT.append(L); WRITES.append(W)
        def hk(mu, addr, size, u):
            L.append((addr, bytes(mu.mem_read(addr, min(size, 15))),
                      tuple(mu.reg_read(x) for x in RG)))
        def hw(mu, acc, addr, size, val, u):
            W.append((len(L), addr, size, val))
        s.mu.hook_add(UC_HOOK_CODE, hk)
        s.mu.hook_add(UC_HOOK_MEM_WRITE, hw)
emu.Run.__init__ = rinit

ORc = emu.Run.call
def rcall(s, *a, **k):
    r = ORc(s, *a, **k)
    if CNT[0] == TR:
        RESULTS.append((s.err, r))
    return r
emu.Run.call = rcall

ort = difftest.run_trial
def rt(*a, **k):
    res = ort(*a, **k)
    CNT[0] += 1
    if CNT[0] > TR:
        with open(os.path.join(OUTDIR, 'trace.pkl'), 'wb') as f:
            pickle.dump({'traces': OUT, 'writes': WRITES, 'results': RESULTS,
                         'trial_res': res[0], 'args': res[1]}, f)
        print('maptrace: trial', TR, 'res', res[0], 'args', res[1],
              'lens', [len(t) for t in OUT], 'errs', [r[0] for r in RESULTS],
              '->', os.path.join(OUTDIR, 'trace.pkl'))
        sys.exit(0)
    return res
difftest.run_trial = rt
difftest.main()
