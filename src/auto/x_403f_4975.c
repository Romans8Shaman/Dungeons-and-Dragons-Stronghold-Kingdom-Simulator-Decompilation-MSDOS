#include "ghidra.h"
extern u32 FAR g_8995;
extern s8 FAR g_92c6;
extern int FN f_1337_005c();
extern int FN f_1342_002a();
extern int FN f_136f_002a();
extern int FN f_403f_416e();
extern int FN f_403f_4576();


void FN x_403f_4975(byte param_1,undefined2 param_2,undefined2 param_3)
{
  uint *puVar1;
  int *piVar2;
  undefined4 NP *puVar3;
  uint uVar4;
  undefined4 uVar5;
  char cVar6;
  int iVar7;
  undefined4 NP *puVar8;
  undefined1 uVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  undefined1 local_e;
  undefined2 local_c;
  undefined2 local_a;
  byte local_8;
  byte local_7;
  char local_6;
  char local_5;
  undefined1 local_4;
  byte local_3;
  
  local_8 = g_92c6;
  if ((*(char FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0xa8) != '\0') &&
     (local_7 = f_1337_005c(100),
     (uint)local_7 <
     ((uint)*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0xa8) * 100) /
     (*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0xa8) + 1))) {
    local_5 = f_1337_005c(*(undefined1 FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0xa8));
    local_6 = '\0';
    for (local_8 = 0; local_8 < g_92c6; local_8 = local_8 + 1) {
      uVar12 = (undefined2)((ulong)g_8995 >> 0x10);
      if ((*(char FAR*)((uint)*(byte FAR*)((int)g_8995 + *(int FAR*)((uint)local_8 * 2 + -0x6d44) * 9)
                     * 0x27 + 0x133) == '\x12') &&
         (*(byte FAR*)((int)g_8995 + *(int FAR*)((uint)local_8 * 2 + -0x6d44) * 9 + 2) == param_1))
      {
        if (local_6 == local_5) break;
        local_6 = local_6 + '\x01';
      }
    }
  }
  if (local_8 < g_92c6) {
    uVar12 = (undefined2)((ulong)g_8995 >> 0x10);
    local_a = *(undefined2 FAR*)((int)g_8995 + *(int FAR*)((uint)local_8 * 2 + -0x6d44) * 9 + 4);
    local_c = *(undefined2 FAR*)((int)g_8995 + *(int FAR*)((uint)local_8 * 2 + -0x6d44) * 9 + 6);
  }
  else {
    local_a = *(undefined2 FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x39);
    local_c = *(undefined2 FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x3b);
  }
  uVar12 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
  iVar10 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
  iVar7 = *((int FAR*)MK_DG(iVar10 + 0x58));
  if ((iVar7 < 1) && ((iVar7 < 0 || (*((uint FAR*)MK_DG(iVar10 + 0x56)) < 10)))) {
    local_4 = 1;
  }
  else {
    local_4 = 0;
  }
  if ((*(uint FAR*)((uint)*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x3e) * 0x95 + 0x2712) &
      0x80) == 0) {
    local_3 = 0;
  }
  else {
    local_3 = 3;
  }
  if ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5d) & 2) != 0) {
    local_3 = local_3 | 1;
  }
  if ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5d) & 4) != 0) {
    local_3 = local_3 | 2;
  }
  cVar6 = f_403f_416e(&local_a);
  if (cVar6 != '\0') {
    if (cVar6 != '\x01') {
      return;
    }
    iVar7 = f_403f_4576(param_1,local_a,local_c);
    if (iVar7 == 0) {
      local_a = *(undefined2 FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x39);
      local_c = *(undefined2 FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x3b);
    }
    else {
      puVar8 = ((undefined4 FAR*)MK_DG(iVar7 * 0x27));
      if ((*(uint FAR*)((int)puVar8 + 0x121) & 0x60) == 0) {
        uVar12 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
        iVar11 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
        iVar10 = *((int FAR*)MK_DG(iVar11 + 0x58));
        if ((iVar10 < 0) ||
           ((iVar10 == 0 && (*((uint FAR*)MK_DG(iVar11 + 0x56)) < *((uint FAR*)MK_DG(iVar7 * 0x27 + 0x125)))))) {
          puVar8 = (undefined4 FAR*)((uint)param_1 << 2);
          uVar12 = (undefined2)((ulong)*puVar8 >> 0x10);
          iVar10 = (int)*puVar8;
          *((undefined2 FAR*)MK_DG(iVar10 + 0x58)) = 0;
          *((undefined2 FAR*)MK_DG(iVar10 + 0x56)) = 0;
        }
        else {
          puVar8 = (undefined4 FAR*)*((uint FAR*)MK_DG(iVar7 * 0x27 + 0x125));
          uVar12 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
          iVar10 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
          puVar1 = ((uint FAR*)MK_DG(iVar10 + 0x56));
          puVar3 = (undefined4 FAR*)*puVar1;
          *puVar1 = *puVar1 - (int)puVar8;
          piVar2 = ((int FAR*)MK_DG(iVar10 + 0x58));
          *piVar2 = *piVar2 - (uint)(puVar3 < puVar8);
        }
      }
      uVar9 = (undefined1)((uint)puVar8 >> 8);
      local_e = (undefined1)iVar7;
      f_136f_002a(CONCAT11(uVar9,local_e),local_a,local_c,param_2,param_3,
                          CONCAT11(uVar9,param_1));
    }
  }
  uVar5 = *(undefined4 FAR*)((uint)param_1 << 2);
  if (*(char FAR*)((int)uVar5 + 0x3f) == '\0') {
    uVar4 = *(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5b);
    uVar9 = (undefined1)(uVar4 >> 8);
    if (uVar4 < *(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x4d)) {
      f_1342_002a(CONCAT11(uVar9,param_1),local_a,local_c,1);
    }
    else {
      f_1342_002a(CONCAT11(uVar9,param_1),local_a,local_c,0);
    }
  }
  else {
    f_1342_002a(CONCAT11((char)(((uint)param_1 << 2) >> 8),param_1),0,0,0);
  }
  return;
}

