#include "ghidra.h"
extern u16 FAR g_92ec;
extern u16 FAR g_92ee;
extern u16 FAR g_92fc;
extern u16 FAR g_92fe;
extern u16 FAR g_930c;
extern u16 FAR g_930e;
extern u16 FAR g_931c;
extern u16 FAR g_931e;
extern u16 FAR g_932c;
extern u16 FAR g_932e;
extern int FN f_12d3_002a();
extern int FN f_12d3_002f();
extern int FN f_12ef_003e();


void FN x_58f5_0373(byte param_1,int param_2,undefined4 param_3)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  f_12d3_002a(((undefined2 FAR*)&g_92ec)[(uint)param_1 * 2],
                      ((undefined2 FAR*)&g_92ee)[(uint)param_1 * 2],0,*((undefined2 FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1 + 8)))
                     );
  f_12d3_002f(((undefined2 FAR*)&g_92fc)[(uint)param_1 * 2],
                      ((undefined2 FAR*)&g_92fe)[(uint)param_1 * 2],-(param_2 >> 1),0,(void FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1)),0);
  f_12d3_002f(((undefined2 FAR*)&g_930c)[(uint)param_1 * 2],
                      ((undefined2 FAR*)&g_930e)[(uint)param_1 * 2],0xdc - (param_2 >> 1),0,
                      (void FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1)),0);
  f_12d3_002f(((undefined2 FAR*)&g_931c)[(uint)param_1 * 2],
                      ((undefined2 FAR*)&g_931e)[(uint)param_1 * 2],-param_2,0,(void FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1)),0);
  f_12d3_002f(((undefined2 FAR*)&g_932c)[(uint)param_1 * 2],
                      ((undefined2 FAR*)&g_932e)[(uint)param_1 * 2],0x118 - param_2,0,(void FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1)),0);
  f_12ef_003e((void FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)(iVar1)));
  return;
}

