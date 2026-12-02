#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern int FN f_1315_007a();
extern int FN f_1322_0025();
extern int FN f_1337_007a();
extern int FN f_136f_0066();
extern int FN f_1379_0043();
extern int FN f_52b3_06cd();
extern int FN f_52b3_24c2();


void FN x_52b3_16a2(byte param_1)
{
  byte *pbVar1;
  int iVar2;
  undefined2 uVar3;
  char NP *pcVar4;
  undefined1 local_d4 [200];
  int local_c;
  undefined2 uStack_a;
  undefined1 local_8 [6];
  
  iVar2 = *((int FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1b));
  uStack_a = *((undefined2 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1f));
  local_c = *((int FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1d));
  uVar3 = f_136f_0066(g_899f,g_899d);
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37))) = uVar3;
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37 + 2))) = g_899d;
  uVar3 = (undefined2)((ulong)g_908e >> 0x10);
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37 + 4))) =
       *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37)));
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37 + 6))) = g_899d;
  pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37 + 0x33)));
  *pbVar1 = *pbVar1 | 2;
  pcVar4 = DGSEG;
  pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar2 * 0x37 + 0x33)));
  *pbVar1 = *pbVar1 & 0xfa;
  f_1315_007a(iVar2,0,0,local_8);
  uVar3 = f_1379_0043(g_899f,g_899d);
  f_1322_0025(*((undefined2 FAR*)MK_S0726(local_c + 0x24)),*((undefined2 FAR*)MK_S0726(local_c + 0x26)),uVar3);
  uVar3 = f_1337_007a(local_d4);
  f_52b3_24c2(uVar3,pcVar4);
  f_52b3_06cd((uint)param_1 * 0x34,0x1726,0,0);
  return;
}

