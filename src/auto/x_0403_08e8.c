#include "ghidra.h"
extern char FAR g_0004[];
extern char FAR g_002f[];
extern u16 FAR g_007f;
extern u16 FAR g_0083;
extern u16 FAR g_011a;
extern char FAR g_240d[];
extern int FN f_0403_0d88();
extern int FN f_0403_0e3a();


int FN x_0403_08e8(int param_1,uint param_2,uint param_3)
{
  long lVar1;
  long lVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  
  uVar3 = entry;
  if ((((char FAR*)g_0004)[0xc] & 1U) == 0) {
    if (param_1 == 0) {
      uVar4 = f_0403_0d88(DGSEG);
      if (uVar4 == 0) {
        return -1;
      }
      if (uVar4 <= param_2) {
        return -1;
      }
      if ((param_3 == 0) || (uVar4 - param_2 <= param_3)) {
        param_3 = uVar4 - param_2;
      }
    }
    else {
      if (param_3 == 0) {
        return -1;
      }
      if (param_3 <= param_2) {
        return -1;
      }
      ((char FAR*)g_002f)[9] =
           ((char FAR*)g_002f)[9] | 1;
    }
    uVar4 = (uint)(CONCAT22(*((int FAR*)MK_DG(0x8514)) + (uint)(0xc000 < *((uint FAR*)MK_DG(0x8512))),
                            *((uint FAR*)MK_DG(0x8512)) + 0x3fff) / 0x4000);
    if (uVar4 < param_3) {
      param_3 = uVar4;
    }
    if ((3 < param_3) || (*(uint FAR*)&g_011a <= param_3 * 0x400)) {
      iVar5 = f_0403_0e3a(param_3,param_2,param_1);
      if (iVar5 == 0) {
        lVar1 = (ulong)param_2 * 0x4000;
        uVar6 = (undefined2)((ulong)lVar1 >> 0x10);
        *((undefined2 FAR*)MK_FP((u16)((u32)(lVar1)>>16),(u16)(0x140))) = (int)lVar1;
        *((undefined2 FAR*)MK_DG(0x142)) = uVar6;
        lVar2 = (ulong)param_3 * 0x4000 + lVar1;
        *((undefined2 FAR*)MK_FP((u16)((u32)(lVar2)>>16),(u16)(0x144))) = (int)lVar2;
        *((undefined2 FAR*)MK_DG(0x146)) = (int)((ulong)lVar2 >> 0x10);
        *((undefined2 FAR*)MK_FP((u16)((u32)(lVar1)>>16),(u16)(0x148))) = (int)lVar1;
        *((undefined2 FAR*)MK_DG(0x14a)) = uVar6;
        *((undefined2 FAR*)MK_DG(0x14c)) = 0xa48;
        *((undefined2 FAR*)MK_DG(0x14e)) = 0;
        *((undefined2 FAR*)MK_DG(0x112)) = 1;
        ((char FAR*)g_0004)[0xc] =
             ((char FAR*)g_0004)[0xc] | 2;
        *(undefined2 FAR*)((int)(undefined2 FAR*)&g_0083 + 1) = 0xe9f;
        *(undefined2 FAR*)((int)(undefined2 FAR*)&g_007f + 1) = 0xd0e;
        return 0;
      }
      return iVar5;
    }
  }
  return -1;
}

