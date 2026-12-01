#include "ghidra.h"
extern u16 FAR g_91df;
extern int FN f_0000_2666();


undefined2 FN x_456d_2f90(byte param_1,byte param_2,int param_3)
{
  byte bVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  byte local_8;
  byte local_6;
  byte local_5;
  byte local_4;
  
  uVar3 = (uint)param_1;
  local_8 = param_1;
  f_0000_2666(&local_6);
  for (uVar5 = 0; uVar5 < g_91df; uVar5 = uVar5 + 1) {
    if (*((byte FAR*)MK_DG(uVar5 * 0x12 + 9)) == param_2) {
      if ((*((byte FAR*)MK_DG(uVar5 * 0x12 + 0xd)) & 4) != 0) {
        local_6 = local_6 + 1;
      }
      if ((*((byte FAR*)MK_DG(uVar5 * 0x12 + 0xd)) & 8) != 0) {
        local_5 = local_5 + 1;
      }
      if ((*((byte FAR*)MK_DG(uVar5 * 0x12 + 0xd)) & 0x10) != 0) {
        local_4 = local_4 + 1;
      }
    }
  }
  if (local_4 < *(byte FAR*)((int)*(undefined4 FAR*)((uint)param_2 << 2) + 0x9c)) {
    local_8 = (byte)((ulong)((long)(int)uVar3 * 7) / 10);
    iVar4 = param_3 * 0x12;
    *((byte FAR*)MK_DG(iVar4 + 0xd)) = *((byte FAR*)MK_DG(iVar4 + 0xd)) | 0x10;
  }
  else if (local_5 < *(byte FAR*)((int)*(undefined4 FAR*)((uint)param_2 << 2) + 0x9b)) {
    local_8 = (byte)((uVar3 << 3) / 100);
    iVar4 = param_3 * 0x12;
    *((byte FAR*)MK_DG(iVar4 + 0xd)) = *((byte FAR*)MK_DG(iVar4 + 0xd)) | 8;
  }
  else {
    uVar2 = *(undefined4 FAR*)((uint)param_2 << 2);
    bVar1 = *(byte FAR*)((int)uVar2 + 0x9a);
    iVar4 = CONCAT11((char)(((uint)param_2 << 2) >> 8),bVar1);
    if (local_6 < bVar1) {
      local_8 = (byte)((ulong)((long)(int)uVar3 * 9) / 10);
      iVar4 = param_3 * 0x12;
      *((byte FAR*)MK_DG(iVar4 + 0xd)) = *((byte FAR*)MK_DG(iVar4 + 0xd)) | 4;
    }
  }
  return CONCAT11((char)((uint)iVar4 >> 8),local_8);
}

