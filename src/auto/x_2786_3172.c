#include "ghidra.h"
extern u16 FAR g_8a05;
extern u32 FAR g_8a09;
extern int FN f_12a6_0039();




undefined2 FN x_2786_3172(int param_1,int param_2)
{
  undefined1 uVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  uint uVar5;
  undefined1 uVar6;
  int iVar7;
  undefined2 uVar8;
  byte local_4;
  byte local_3;
  
  uVar8 = (undefined2)((ulong)g_8a09 >> 0x10);
  iVar7 = (int)g_8a09;
  uVar5 = *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(iVar7 + param_2 * 0x128 + param_1 * 2)));
  if ((uVar5 & 3) == 0) {
    if (((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + -0x12a))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + -0x128))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + -0x126))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(iVar7 + param_2 * 0x128 + param_1 * 2 + -2))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(iVar7 + param_2 * 0x128 + param_1 * 2 + 2))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + 0x126))) |
          *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + 0x128))) |
         *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + iVar7 + param_1 * 2 + 0x12a)))) & 3) == 0) {
      uVar1 = *((undefined1 FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x94));
      uVar2 = *((undefined1 FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x95));
      uVar3 = *((undefined1 FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1));
      uVar4 = *((undefined1 FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1 + 1));
      uVar6 = (undefined1)((uint)(param_2 * 0x94) >> 8);
      if ((uVar5 & 4) == 0) {
        local_3 = f_12a6_0039(CONCAT11(uVar6,uVar3),CONCAT11(uVar6,uVar4),
                                      CONCAT11(uVar6,uVar2));
        local_4 = f_12a6_0039(uVar1,uVar2,uVar3);
      }
      else {
        local_3 = f_12a6_0039(CONCAT11(uVar6,uVar3),CONCAT11(uVar6,uVar4),
                                      CONCAT11(uVar6,uVar1));
        local_4 = f_12a6_0039(uVar1,uVar2,uVar4);
      }
      if ((local_3 < 0xfa) && (local_4 < 0xfa)) {
        if ((local_3 < 0xf5) && (local_4 < 0xf5)) {
          uVar8 = 2;
        }
        else {
          uVar8 = 3;
        }
      }
      else {
        uVar8 = 4;
      }
    }
    else {
      uVar8 = 1;
    }
  }
  else {
    uVar8 = 0;
  }
  return uVar8;
}

