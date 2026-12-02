#include "ghidra.h"
extern u8 FAR g_02f2;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern char FAR g_240d[];
extern u8 FAR g_5cef;
extern u16 FAR g_89cd;
extern u16 FAR g_89cf;
extern u16 FAR g_8a19;
extern u16 FAR g_8a1b;
extern u16 FAR g_927c;
extern u16 FAR g_927e;
extern int FN f_12c4_0057();
extern int FN f_12d3_002a();
extern int FN f_12d3_002f();
extern int FN f_13f1_0039();
extern int FN f_4f37_0634();


void FN x_4f37_0456(undefined4 param_1,int param_2)
{
  undefined2 uVar1;
  char NP *pcVar2;
  int *piVar3;
  undefined2 *puVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined1 local_80 [120];
  int local_8;
  undefined4 local_6;
  
  f_12d3_002f(g_89cd,g_89cf,0,0,0x5ce5,DGSEG,0);
  local_8 = 0xeb;
  iVar6 = 0x3c;
  for (iVar5 = 0; iVar5 < param_2; iVar5 = iVar5 + 1) {
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    piVar3 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar5 * 4)));
    if (*piVar3 != 0 || piVar3[1] != 0) {
      f_12d3_002a(g_927c,g_927e,local_8 + iVar6 * 0x140,0xa000);
      g_0430 = 0xa000;
      g_042c = local_8 + 6;
      g_042e = iVar6 + 2;
      puVar4 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar5 * 4)));
      pcVar2 = (char FAR*)*puVar4;
      local_6 = (char FAR*)CONCAT22(puVar4[1],pcVar2);
      if (*local_6 == '%') {
        g_02f2 = 2;
        uVar10 = 0xf;
        uVar9 = 0x13f;
        uVar7 = g_8a19;
        uVar8 = g_8a1b;
        uVar1 = f_13f1_0039(local_80);
        f_12c4_0057(uVar1,(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar2)),uVar8,uVar9,uVar10);
        g_02f2 = 0;
      }
      else if (*local_6 == '@') {
        uVar10 = 0xf;
        uVar9 = 0x13f;
        uVar7 = g_8a19;
        uVar8 = g_8a1b;
        uVar1 = f_13f1_0039(local_80);
        f_12c4_0057(uVar1,(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar2)),uVar8,uVar9,uVar10);
      }
      else {
        uVar10 = 0xf;
        uVar9 = 0x13f;
        uVar7 = g_8a19;
        uVar8 = g_8a1b;
        uVar1 = f_13f1_0039(local_80);
        f_12c4_0057(uVar1,(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar2)),uVar8,uVar9,uVar10);
      }
    }
    iVar6 = iVar6 + 0xe;
  }
  if (g_5cef != -1) {
    f_4f37_0634(g_5cef);
  }
  return;
}

