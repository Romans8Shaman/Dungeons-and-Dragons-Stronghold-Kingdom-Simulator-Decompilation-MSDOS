#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_2092[];
extern u16 FAR g_89c5;
extern u16 FAR g_89c7;
extern u16 FAR g_89c9;
extern u16 FAR g_89cb;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_12c4_002f();
extern int FN f_12d3_002a();
extern int FN f_1391_0048();


void FN x_354f_02fb(undefined4 param_1,int param_2,int param_3)
{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  f_12d3_002a(g_89c9,g_89cb,
                      (char FAR*)g_2092 + 4 + param_2 * 0x12c0,0xa000);
  g_042c = 0x2a;
  g_042e = param_2 * 0xf + 0x1d;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + (param_2 + param_3) * 4)));
  f_12c4_002f(*puVar1,puVar1[1],g_8a25,g_8a27,0xde,8);
  f_1391_0048(3);
  f_12d3_002a(g_89c5,g_89c7,
                      (char FAR*)g_2092 + 4 + param_2 * 0x12c0,0xa000);
  g_042c = 0x2a;
  g_042e = param_2 * 0xf + 0x1d;
  puVar1 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + (param_2 + param_3) * 4)));
  f_12c4_002f(*puVar1,puVar1[1],g_8a25,g_8a27,0xde,0xf);
  return;
}

