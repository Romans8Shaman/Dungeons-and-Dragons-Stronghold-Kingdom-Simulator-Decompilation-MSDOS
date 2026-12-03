import sys,os; sys.path.insert(0,'/workspace/stronghold_ks/tools')
# r16z: TRIAL=k python3 tools/firstdiv.py SEG:OFF obj <difftest args>: runs trial k and prints the first
# instruction outside the function under test (orig extent / F800) where the two runs differ (address or registers).
import emu, difftest, fnextent
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import *
TR=int(os.environ['TRIAL']); CNT=[0]; OUT=[]
sg,of=(int(x,16) for x in sys.argv[1].split(':')); r=fnextent.reach('x_%04x_%04x'%(sg,of)); lin=(emu.LB+sg)*16
EX=[(lin+r[0],lin+r[-1]+8),(emu.SCRATCH_SEG*16,emu.SCRATCH_SEG*16+0x10000)]
RG=(UC_X86_REG_AX,UC_X86_REG_BX,UC_X86_REG_CX,UC_X86_REG_DX,UC_X86_REG_SI,UC_X86_REG_DI,UC_X86_REG_ES,UC_X86_REG_SP,UC_X86_REG_BP,UC_X86_REG_DS)
ORs=emu.Run.__init__
def rinit(s,*a,**k):
    ORs(s,*a,**k)
    if CNT[0]==TR:
        L=[]; OUT.append(L)
        def hk(mu,addr,size,u):
            if len(L)>300000: return
            for lo,hi in EX:
                if lo<=addr<hi: return
            L.append((addr,tuple(mu.reg_read(x) for x in RG)))
        s.mu.hook_add(UC_HOOK_CODE,hk)
emu.Run.__init__=rinit
ort=difftest.run_trial
def rt(*a,**k):
    res=ort(*a,**k); CNT[0]+=1
    if CNT[0]>TR:
        A,B=OUT[0],OUT[1]; i=0
        while i<min(len(A),len(B)) and A[i]==B[i]: i+=1
        print('res',res[0],'len',len(A),len(B),'first divergence at',i)
        for j in range(max(0,i-6),min(i+4,len(A),len(B))):
            print('%6d O %05x %s | C %05x %s'%(j,A[j][0],' '.join('%04x'%x for x in A[j][1]),B[j][0],' '.join('%04x'%x for x in B[j][1])))
        sys.exit(0)
    return res
difftest.run_trial=rt; difftest.main()
