/* sks: ret=void near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u32 FAR g_908e;
extern int FN f_12ff_0048();
extern int FN f_403f_197d();


void FN x_403f_1991(int param_1)
{
  int *piVar1;
  byte bVar2;
  undefined4 uVar3;
  char cVar4;
  char cVar5;
  undefined2 uVar6;
  char local_5;
  
  uVar6 = (undefined2)((ulong)g_908e >> 0x10);
  if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x1a))) != -1) {
    cVar4 = f_12ff_0048((int)g_908e + param_1 * 0x37,uVar6);
    bVar2 = *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x1a)));
    for (local_5 = '\0'; local_5 < '\x03'; local_5 = local_5 + '\x01') {
      uVar3 = *((undefined4 FAR*)MK_S117a((uint)bVar2 << 2));
      if ((*((int FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + local_5 * 2 + 0x6a))) != 0) && (cVar4 < local_5)) {
        uVar3 = *((undefined4 FAR*)MK_S117a((uint)bVar2 << 2));
        piVar1 = ((int FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + local_5 * 2 + 0x6a)));
        *piVar1 = *piVar1 + -1;
        uVar6 = (undefined2)((ulong)g_908e >> 0x10);
        cVar4 = *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) -
                *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) % 6;
        cVar5 = f_403f_197d(CONCAT11((char)((uint)(param_1 * 0x37) >> 8),local_5));
        *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) = cVar4 + cVar5;
        return;
      }
    }
  }
  return;
}

