#include "ghidra.h"
extern u16 FAR g_9088;
extern u16 FAR g_908a;
extern u16 FAR g_908c;
extern int FN f_0000_2642();
extern int FN f_12a6_0025();
extern int FN f_12ce_0020();
extern int FN f_12d3_0039();


int FN x_3247_0000(undefined4 param_1,undefined4 param_2,uint param_3)
{
  int iVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int NP *piVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int local_28;
  int local_26;
  undefined4 local_24;
  undefined4 local_20;
  uint local_1a;
  uint local_18;
  uint local_16;
  uint local_14;
  undefined4 local_12;
  uint local_a;
  int local_8;
  int local_6;
  uint local_4;
  
  if (g_9088 < 0x4f) {
    local_26 = g_908a + g_9088 * 0xb0;
    g_9088 = g_9088 + 1;
    local_28 = f_12a6_0025(local_26,g_908c);
  }
  else {
    f_12ce_0020(0x36);
  }
  f_0000_2642(local_28,local_26,0xb0,0);
  uVar7 = 0;
  while( true ) {
    if (param_3 <= uVar7) {
      return local_28;
    }
    iVar9 = (int)((ulong)param_2 >> 0x10);
    iVar5 = (int)param_2;
    if (*((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 0x1b))) == '\0') break;
    uVar8 = (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e)));
    local_24 = (undefined2 FAR*)CONCAT22(local_26,((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(local_28 + uVar8 * 4 + 0x58))));
    piVar6 = ((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(local_28 + uVar8 * 4)));
    piVar6[1] = iVar9;
    *piVar6 = iVar5 + uVar7 * 0x1e;
    local_4 = *((uint FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 1)));
    local_6 = *((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 3)));
    local_8 = *((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 5)));
    local_a = *((uint FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 7)));
    iVar1 = local_a - local_6;
    if (iVar1 < 0) {
      f_12ce_0020(0x33);
    }
    local_12 = ((char FAR*)MK_DG(0x0));
    local_14 = 0;
    while( true ) {
      uVar4 = (undefined2)((ulong)((long)(int)uVar7 * 0x1e) >> 0x10);
      if (*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + (int)((long)(int)uVar7 * 0x1e) + 0x1b))) <= local_14) break;
      puVar2 = (undefined1 FAR*)
               f_12d3_0039((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_4,local_6,local_8,local_a,0x15);
      local_20 = (undefined1 FAR*)CONCAT22(uVar4,puVar2);
      puVar2[6] = 2;
      *((undefined2 FAR*)MK_DG(puVar2 + 7)) = *((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 0xb)));
      *((undefined2 FAR*)MK_DG(puVar2 + 9)) = *((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 0xd)));
      (((undefined2 FAR*)MK_DG(local_24)))[1] = uVar4;
      *local_24 = puVar2;
      local_24 = (undefined2 FAR*)CONCAT22(uVar4,puVar2 + 1);
      if ((*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 0x1c))) & 1) == 0) {
        puVar2[5] = *((undefined1 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 0xf)));
      }
      else {
        iVar3 = local_a * 0x140 + 0x140;
        if (local_14 == 0) {
          uVar8 = 0;
          local_1a = local_4;
          while (uVar8 < 2) {
            if ((uint)(local_8 + iVar3) < local_1a) {
              f_12ce_0020(9);
            }
            if (*((char FAR*)MK_DG((int)param_1 + local_1a + iVar3)) == -2) {
              if (uVar8 == 0) {
                local_16 = local_1a;
              }
              else {
                local_18 = local_1a;
              }
              uVar8 = uVar8 + 1;
            }
            local_1a = local_1a + 1;
          }
          local_12 = (char FAR*)CONCAT22(uVar4,puVar2 + 5);
        }
        else {
          local_1a = local_4;
          while (*((char FAR*)MK_DG((int)param_1 + local_1a + iVar3)) != -2) {
            if ((uint)(local_8 + iVar3) < local_1a) {
              f_12ce_0020(9);
            }
            local_1a = local_1a + 1;
          }
          puVar2[5] = (char)local_18 - (char)local_1a;
          local_18 = local_1a;
        }
      }
      *local_20 = 4;
      *((undefined2 FAR*)MK_DG(puVar2 + 3)) = 0;
      *((undefined2 FAR*)MK_DG(puVar2 + 1)) = 0;
      local_6 = local_6 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 10)));
      local_a = local_a + *((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 10)));
      if (199 < local_a) {
        local_6 = *((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 3))) %
                  (int)(uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 10)));
        local_a = local_6 + iVar1;
        local_4 = local_4 + *((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 9)));
        local_8 = local_8 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 9)));
        local_16 = local_16 + *((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 9)));
        local_18 = local_18 + *((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar5 + uVar7 * 0x1e + 9)));
      }
      local_14 = local_14 + 1;
    }
    if (((char FAR*)MK_DG(local_12)) != ((char FAR*)MK_DG(0x0)) || (*(u16 FAR*)((u8 FAR*)&local_12 + 2)) != 0) {
      *local_12 = (char)local_18 - (char)local_16;
    }
    uVar7 = uVar7 + 1;
  }
  return local_28;
}

