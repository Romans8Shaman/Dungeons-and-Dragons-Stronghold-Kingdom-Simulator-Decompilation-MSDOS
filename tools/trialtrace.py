# trialtrace.py (r16o, audit/debug only): replay a difftest run and dump an instruction
# trace of both sides for the first trial whose args match TARGET. Not part of any test.
import sys,json,os,gc,collections
sys.path.insert(0,os.path.dirname(__file__))
import emu, difftest, capstone
from unicorn import *
from unicorn.x86_const import *
LOGMAX=int(os.environ.get('LOGMAX','4000')); LOGTAIL=int(os.environ.get('LOGTAIL','0'))
OWN=None
if os.environ.get('OWN'):
    import fnextent
    _sg,_of=(int(x,16) for x in sys.argv[1].split(':')); _r=fnextent.reach('x_%04x_%04x'%(_sg,_of))
    _lin=(emu.LB+_sg)*16
    OWN=[(_lin+_r[0],_lin+_r[-1]+8),(emu.SCRATCH_SEG*16,emu.SCRATCH_SEG*16+0xffff)]
    for _n in os.environ.get('OWNX','').split():   # OWNX="x_SSSS_OOOO ...": also trace these callees
        _x=fnextent.reach(_n); _l=(emu.LB+int(_n[2:6],16))*16
        OWN.append((_l+_x[0],_l+_x[-1]+8))
ALLR=[]  # r16z: every traced Run, released after its trial (memory grew without bound)
target=json.loads(os.environ.get('TARGET','null')); LOG={}; TIDX=int(os.environ.get('TRIAL','-1')); CNT=[0]
orig_init=emu.Run.__init__
def init(s,mem,*a,**k):
    orig_init(s,mem,*a,**k); s.log=[]
    s.tail=collections.deque(maxlen=int(os.environ.get('LOGTAIL','0')) or 1)  # r16z: LOGTAIL=n keeps the last n instructions too
    s.ninsn=0
    if CNT[0]<int(os.environ.get('FROM','0')) or os.environ.get('FIND'): return   # r16u: FROM=k skips tracing earlier trials (memory)
    def h(mu,addr,size,u):
        s.ninsn+=1
        full=len(s.log)>=LOGMAX
        if full and not LOGTAIL: return
        r=tuple(mu.reg_read(x) for x in (UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_DX,UC_X86_REG_SI,UC_X86_REG_DI,UC_X86_REG_ES,UC_X86_REG_BP,UC_X86_REG_SP,UC_X86_REG_CX))
        e=(addr,bytes(mu.mem_read(addr,size)),r)
        if not full: s.log.append(e)
        else: s.tail.append(e)
    if OWN:
        # r16z: OWN=1 hooks only the function's own code (original's extent and the C at
        # F800), so long callee runs (e.g. a fatal handler) are not traced: a whole-memory code
        # hook made one such trial grow past 7 GB
        s._tth=[s.mu.hook_add(UC_HOOK_CODE,h,begin=b,end=e) for b,e in OWN]
    else: s._tth=[s.mu.hook_add(UC_HOOK_CODE,h)]
    ALLR.append(s)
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
            ent=r.log[:int(os.environ.get('N','300'))]
            if LOGTAIL: ent=ent+[None]+list(r.tail)
            print('# instructions executed:',r.ninsn)
            for e in ent:
                if e is None: print('... (tail: last %d) ...'%len(r.tail)); continue
                addr,b,regs=e
                i=next(md.disasm(b,addr),None)
                print('%06x %-28s ax=%04x bx=%04x dx=%04x si=%04x di=%04x es=%04x bp=%04x sp=%04x cx=%04x'%((addr,(i.mnemonic+' '+i.op_str) if i else '?')+tuple(regs)))
        sys.exit(0)
    for r in ALLR:
        for hh in r._tth:
            try: r.mu.hook_del(hh)
            except Exception: pass
        r.log=None
    del ALLR[:]; del RUNS[:]; gc.collect()
    return st,args,d
difftest.run_trial=rt
difftest.main()
