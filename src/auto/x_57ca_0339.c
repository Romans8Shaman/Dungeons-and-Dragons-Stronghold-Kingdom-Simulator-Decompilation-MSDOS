#include "ghidra.h"
extern u16 FAR g_6a86;


int FN x_57ca_0339(byte *param_1,byte *param_2)
{
  byte bVar3;
  int iVar1;
  uint uVar2;
  uint uVar4;
  
  bVar3 = (byte)(((uint)(byte FAR*)param_2 | (*(u16 FAR*)((u8 FAR*)&param_2 + 2))) >> 8);
  if (((uint)(byte FAR*)param_2 | (*(u16 FAR*)((u8 FAR*)&param_2 + 2))) == 0) {
    iVar1 = 0;
  }
  else if (*param_1 < *param_2) {
    iVar1 = CONCAT11(bVar3,1);
  }
  else if (*param_2 < *param_1) {
    iVar1 = (uint)bVar3 << 8;
  }
  else {
    while ((*param_2 != 0 && (*param_2 != 0x40))) {
      param_2 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(byte FAR*)param_2 + 1);
    }
    if (*param_2 == 0x40) {
      param_2 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(byte FAR*)param_2 + 1);
    }
    uVar2 = (uint)(char)*param_2;
    uVar4 = 0;
    if ((*((byte FAR*)MK_DG(uVar2 + 0x8519)) & 2) != 0) {
      bVar3 = *param_2;
      param_2 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(byte FAR*)param_2 + 1);
      uVar2 = (uint)(char)*param_2;
      uVar4 = (int)(char)bVar3 - 0x30U;
      if ((*((byte FAR*)MK_DG(uVar2 + 0x8519)) & 2) != 0) {
        uVar2 = (((int)(char)bVar3 - 0x30U) * 10 + (int)(char)*param_2) - 0x30;
        uVar4 = uVar2;
      }
    }
    bVar3 = (byte)(uVar2 >> 8);
    if (g_6a86 < uVar4) {
      iVar1 = CONCAT11(bVar3,1);
    }
    else {
      iVar1 = (uint)bVar3 << 8;
    }
  }
  return iVar1;
}

