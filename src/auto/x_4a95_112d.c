#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern int FN f_1379_0043();


uint FN x_4a95_112d(undefined2 param_1,int param_2)
{
  byte bVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  
  iVar2 = f_1379_0043(param_1);
  uVar3 = iVar2 + 3;
  if (((((int)uVar3 < 0x94) && (-1 < iVar2)) && (param_2 < 0x3c)) && (-1 < param_2)) {
    for (iVar5 = -2; iVar5 < 2; iVar5 = iVar5 + 1) {
      iVar4 = *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + (iVar2 + iVar5) * 0x78 + param_2 * 2))) * 9;
      bVar1 = *((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4)));
      uVar3 = CONCAT11((char)((uint)iVar4 >> 8),bVar1);
      if ((bVar1 < 0xf8) && (uVar3 = (uint)bVar1 * 0x27, *((char FAR*)MK_S095d(uVar3 + 0x11a)) != '\0')) {
        return CONCAT11((char)(uVar3 >> 8),1);
      }
    }
  }
  return uVar3 & 0xff00;
}

