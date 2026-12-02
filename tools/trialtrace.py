# trialtrace.py (r16o, audit/debug only): replay a difftest run and dump an instruction
# trace of both sides for the first trial whose args match TARGET. Not part of any test.
import sys,json,os,gc
sys.path.insert(0,os.path.dirname(__file__))
import emu, difftest, capstone
from unicorn import *
from unicorn.x86_const import *
ALLR=[]  # r16z: every traced Run, released after its trial (memory grew without bound)
target=json.loads(os.environ.get('TARGET','null')); LOG={}; TIDX=int(os.environ.get('TRIAL','-1')); CNT=[0]
orig_init=emu.Run.__init__
def init(s,mem,*a,**k):
    orig_init(s,mem,*a,**k); s.log=[]
    if CNT[0]<int(os.environ.get('FROM','0')) or os.environ.get('FIND'): return   # r16u: FROM=k skips tracing earlier trials (memory)
    def h(mu,addr,size,u):
        if len(s.log)<int(os.environ.get('LOGMAX','4000')):
            r=[mu.reg_read(x) for x in (UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_DX,UC_X86_REG_SI,UC_X86_REG_DI,UC_X86_REG_ES,UC_X86_REG_BP,UC_X86_REG_SP)]
            s.log.append((addr,bytes(mu.mem_read(addr,size)),r))
    s._tth=s.mu.hook_add(UC_HOOK_CODE,h); ALLR.append(s)
emu.Run.__init__=init
orig_call=emu.Run.call
RUNS=[]
def call(s,*a,**k):
    o=orig_call(s,*a,**k); RUNS.append(s); return o
emu.Run.call=call
ort=difftest.run_trial
def rt(*a,**k):
    del RUNS[:]
    st,args,d=ort(*a,**k)
    CNT[0]+=1
    if os.environ.get('FIND') and st=='DIFF':  # r16z: FIND=1 -> no tracing, print the first DIFF trial's index
        print('FIRST-DIFF trial',CNT[0]-1); sys.exit(0)
    if (TIDX>=0 and CNT[0]-1==TIDX) or (TIDX==-2 and st=='DIFF') or (TIDX==-1 and list(args)==target):  # TRIAL=-2: first DIFF (r16u)
        md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_16)
        for nm,r in zip(('ORIG','OURS'),RUNS):
            print('=====',nm,st)
            for addr,b,regs in r.log[:int(os.environ.get('N','300'))]:
                i=next(md.disasm(b,addr),None)
                print('%06x %-28s ax=%04x bx=%04x dx=%04x si=%04x di=%04x es=%04x bp=%04x sp=%04x'%((addr,(i.mnemonic+' '+i.op_str) if i else '?')+tuple(regs)))
        sys.exit(0)
    for r in ALLR:
        try: r.mu.hook_del(r._tth)
        except Exception: pass
        r.log=None
    del ALLR[:]; del RUNS[:]; gc.collect()
    return st,args,d
difftest.run_trial=rt
difftest.main()
