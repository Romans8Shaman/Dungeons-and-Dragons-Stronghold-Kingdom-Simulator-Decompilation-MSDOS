/* sks: ret=void near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern u32 FAR g_908e;
extern u8 FAR g_9096;
extern u16 FAR g_9097;
extern int FN f_0000_261e();
extern int FN f_12ce_0020();
extern int FN f_1315_007f();


void FN x_3247_1aae(int param_1)
{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  char local_5;
  
  if (600 < g_9097) {
    f_12ce_0020(0x26);
  }
  if (g_9097 != 600) {
    f_0000_261e((int)g_908e + g_9097 * 0x37,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)),
                  (int)g_908e + param_1 * 0x37,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)),0x37);
    uVar6 = (undefined2)((ulong)g_908e >> 0x10);
    *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + g_9097 * 0x37 + 0xe))) =
         (char)((int)(uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0xe))) >> 1);
    uVar6 = (undefined2)((ulong)g_908e >> 0x10);
    pcVar1 = ((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0xe)));
    *pcVar1 = *pcVar1 - *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + g_9097 * 0x37 + 0xe)));
    uVar2 = g_9097;
    uVar5 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + g_9097 * 0x37 + 0xe)));
    g_9097 = g_9097 + 1;
    f_1315_007f();
    if (g_9096 != '\0') {
      local_5 = '\0';
      iVar4 = 0;
      while ((iVar4 < (int)(uint)g_8ffe && (uVar5 != 0))) {
        if (*((int FAR*)MK_S0726(iVar4 * 0x34 + 0x1b)) == param_1) {
          if (local_5 == '\0') {
            *((uint FAR*)MK_S0726(iVar4 * 0x34 + 0x1b)) = uVar2;
            iVar3 = (int)g_908e + uVar2 * 0x37;
            *((undefined2 FAR*)MK_S0726(iVar4 * 0x34 + 0x19)) = (*(u16 FAR*)((u8 FAR*)&g_908e + 2));
            *((int FAR*)MK_S0726(iVar4 * 0x34 + 0x17)) = iVar3;
            uVar5 = uVar5 - 1;
          }
          local_5 = '\x01' - (local_5 != '\0');
        }
        iVar4 = iVar4 + 1;
      }
    }
  }
  return;
}

