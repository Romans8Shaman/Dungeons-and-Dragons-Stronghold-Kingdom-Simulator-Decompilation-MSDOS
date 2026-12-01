#include "ghidra.h"
extern u16 FAR g_079e;
extern u16 FAR g_07a0;
extern u16 FAR g_07a2;
extern u16 FAR g_07a4;
extern s8 FAR g_2a4e;
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern u32 FAR g_9266;
extern int FN f_12ce_0020();
extern int FN f_12f8_0039();
extern int FN f_375a_0718();


undefined2 FN x_375a_12dc(uint param_1,int param_2)
{
  int NP *piVar1;
  bool bVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  undefined2 uVar8;
  sdword sVar9;
  int local_12;
  int iStack_10;
  uint local_a;
  int local_6;
  int iStack_4;
  
  cVar3 = f_12f8_0039(0);
  if (cVar3 != '\0') {
    return 1;
  }
  sVar9 = LXRSH(CONCAT22(param_2 + (uint)(0xffec < param_1),param_1 + 0x13),4);
  uVar4 = (uint)(sVar9 + (ulong)g_9266);
  iVar5 = (int)(sVar9 + (ulong)g_9266 >> 0x10);
  if (iVar5 == 0) {
    uVar7 = uVar4;
  }
  else {
    uVar7 = 0xffff;
  }
  if (((g_07a2 != 0 || g_07a4 != 0) && ((iVar5 != 0 || (g_07a4 < uVar4)))) ||
     ((g_079e != 0 || g_07a0 != 0 && ((iVar5 != 0 || (g_07a4 < uVar4)))))) {
    f_12f8_0039(1);
  }
  local_a = 0xffff;
  g_9266 = 0xffff;
  bVar2 = false;
  iStack_4 = g_47fc;
  local_6 = g_47fa;
  uVar4 = 0xffff;
  while (local_6 != 0 || iStack_4 != 0) {
    uVar6 = uVar4;
    if (*((int FAR*)MK_DG(local_6 + 0x11)) != 0 || *((int FAR*)MK_DG(local_6 + 0x13)) != 0) {
      if (*((uint FAR*)MK_DG(local_6 + 0x13)) < uVar7) {
        f_375a_0718(*((undefined2 FAR*)MK_DG(local_6 + 0x11)),*((undefined2 FAR*)MK_DG(local_6 + 0x13)));
        *((undefined2 FAR*)MK_DG(local_6 + 0x13)) = 0;
        *((undefined2 FAR*)MK_DG(local_6 + 0x11)) = 0;
        bVar2 = true;
      }
      else {
        if (*((uint FAR*)MK_DG(local_6 + 0x13)) < uVar4) {
          uVar6 = *((uint FAR*)MK_DG(local_6 + 0x13));
          _local_12 = CONCAT22(iStack_4,local_6);
          local_a = uVar4;
        }
        if (*((uint FAR*)MK_DG(local_6 + 0x13)) < g_9266) {
          g_9266 = *((uint FAR*)MK_DG(local_6 + 0x13));
        }
      }
    }
    piVar1 = ((int FAR*)MK_DG(local_6 + 0xb));
    local_6 = *((int FAR*)MK_DG(local_6 + 9));
    uVar4 = uVar6;
    iStack_4 = *piVar1;
  }
  if (!bVar2) {
    if (uVar4 == 0xffff) {
      cVar3 = f_12f8_0039(1);
      if (cVar3 != '\0') {
        return 1;
      }
      if (g_2a4e != '\0') {
        return 0;
      }
      f_12ce_0020(0x14);
    }
    uVar8 = (undefined2)((ulong)_local_12 >> 0x10);
    iVar5 = (int)_local_12;
    f_375a_0718(*((undefined2 FAR*)MK_DG(iVar5 + 0x11)),*((undefined2 FAR*)MK_DG(iVar5 + 0x13)));
    *((undefined2 FAR*)MK_DG(iVar5 + 0x13)) = 0;
    *((undefined2 FAR*)MK_DG(iVar5 + 0x11)) = 0;
    g_9266 = local_a;
  }
  return 1;
}

