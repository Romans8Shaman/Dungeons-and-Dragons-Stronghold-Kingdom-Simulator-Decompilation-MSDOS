#include "ghidra.h"
extern u32 FAR g_908e;


uint FN x_403f_1532(int param_1)
{
  char *pcVar1;
  byte bVar2;
  uint uVar3;
  byte bVar4;
  int iVar5;
  undefined2 uVar6;
  
  uVar6 = (undefined2)((ulong)g_908e >> 0x10);
  iVar5 = (int)g_908e;
  bVar2 = *((byte FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0x1a));
  if (bVar2 == 0xff) {
    uVar3 = param_1 * 0x37 & 0xff00;
  }
  else {
    uVar3 = (uint)*((byte FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0xd)) * 0x95;
    if ((*(uint FAR*)(uVar3 + 0x2716) & 0x800) == 0) {
      if ((*(char FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x3f) == '\0') &&
         (uVar3 = *(uint FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x5b),
         uVar3 < *(uint FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x4d))) {
        uVar3 = uVar3 & 0xff00;
      }
      else {
        bVar4 = 3;
        while ((bVar4 != 0 &&
               (*(int FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + (uint)bVar4 * 2 + 0x8c) == 0))) {
          bVar4 = bVar4 - 1;
        }
        if (*((byte FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0xe)) <
            (byte)(*(char FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0xa4) + bVar4)) {
          pcVar1 = ((char FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0xe));
          *pcVar1 = *pcVar1 + '\x01';
          uVar3 = CONCAT11((char)((uint)(param_1 * 0x37) >> 8),1);
        }
        else {
          uVar3 = param_1 * 0x37 & 0xff00;
        }
      }
    }
    else {
      uVar3 = uVar3 & 0xff00;
    }
  }
  return uVar3;
}

