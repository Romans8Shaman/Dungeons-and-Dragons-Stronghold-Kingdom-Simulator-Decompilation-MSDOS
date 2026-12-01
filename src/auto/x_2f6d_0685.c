#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u16 FAR g_0881;
extern u16 FAR g_0883;
extern char FAR g_240d[];
extern s8 FAR g_8ffe;
extern s8 FAR g_9096;
extern int FN f_0000_25f6();
extern int FN f_0000_261e();
extern int FN f_0000_26d7();
extern int FN f_1322_0057();


void FN x_2f6d_0685(void)
{
  undefined4 uVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  
  if (g_9096 != '\0') {
    cVar3 = f_1322_0057();
    if (cVar3 == '\0') {
      for (iVar4 = 0; iVar4 < (int)(uint)g_8ffe; iVar4 = iVar4 + 1) {
        uVar1 = *((undefined4 FAR*)MK_S0726(iVar4 * 0x34 + 0x17));
        uVar2 = *((undefined4 FAR*)MK_S0726(iVar4 * 0x34 + 0x17));
        *((undefined1 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x31))) = *((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x32)));
      }
    }
    else {
      for (iVar4 = 0; iVar4 < (int)(uint)g_8ffe; iVar4 = iVar4 + 1) {
        uVar1 = *((undefined4 FAR*)MK_S0726(iVar4 * 0x34 + 0x17));
        *((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x31))) = *((undefined1 FAR*)MK_S0726(iVar4 * 0x34 + 0x21));
      }
    }
  }
  if (g_0883 < g_0881) {
    if (g_0883 + 1 < g_0881) {
      f_0000_26d7(g_0883 * 0x13,0x17f8,(g_0883 + 1) * 0x13,0x17f8,
                    ((g_0881 - g_0883) + -1) * 0x13);
    }
    g_0881 = g_0881 - 1;
    iVar4 = f_0000_25f6(0x86e,DGSEG,0x9074,
                          DGSEG,0x13);
    if (iVar4 == 0) {
      func_0x00031481(0x1000,0x9074,DGSEG);
      return;
    }
  }
  else {
    iVar4 = f_0000_25f6(0x86e,DGSEG,0x9074,
                          DGSEG,0x13);
    if (iVar4 == 0) {
      func_0x00031481(0x1000,0x9074,DGSEG);
      return;
    }
    if (299 < g_0881) {
      f_0000_26d7(0,0x17f8,0x13,0x17f8,0x1631);
      g_0881 = 299;
    }
  }
  f_0000_261e(g_0881 * 0x13,0x17f8,0x9074,DGSEG,0x13);
  iVar4 = g_0881 * 0x13;
  g_0881 = g_0881 + 1;
  func_0x00031481(0x1000,iVar4,0x17f8);
  return;
}

