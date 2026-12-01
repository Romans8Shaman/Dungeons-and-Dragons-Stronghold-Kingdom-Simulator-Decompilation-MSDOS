#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_0000_0ce1();
extern int FN f_12ff_0048();
extern int FN f_1363_0034();


void FN x_488d_181d(int param_1)
{
  char cVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  sdword sVar5;
  sdword b;
  
  b = 0x8000;
  iVar3 = f_0000_0ce1();
  sVar5 = LXLSH((long)iVar3,3);
  sVar5 = LDIV(sVar5,b);
  if ((((int)sVar5 == 0) &&
      ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + param_1 * 0x37 + 0xd) * 0x95 + 0x2712))) &
       0x2000) != 0)) && (cVar1 = f_12ff_0048(), -1 < cVar1)) {
    uVar4 = (undefined2)((ulong)g_908e >> 0x10);
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) -
            *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) % 6;
    cVar2 = f_1363_0034();
    *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x36))) = cVar1 + cVar2;
  }
  return;
}

