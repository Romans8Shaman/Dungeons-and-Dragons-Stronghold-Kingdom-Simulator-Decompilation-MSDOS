#include "ghidra.h"
extern s8 FAR g_07e2;
extern int FN f_12ce_0020();
extern int FN f_13d5_00a7();
extern int FN f_2b98_0a53();


void FN x_2b98_0d82(undefined4 param_1,undefined4 param_2,undefined4 param_3)
{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int NP *piVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  uint local_10;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  iVar3 = (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xc))) * 0x34;
  piVar8 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(*(int *)(iVar3 + 0x13) + (uint)*(byte *)(iVar3 + 0x12) * 4)));
  iVar1 = piVar8[1];
  iVar2 = *piVar8;
  if (iVar2 == 0 && iVar1 == 0) {
    f_12ce_0020(0x12);
  }
  uVar4 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar3 + 0x26))) - *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8)));
  local_10 = (*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar3 + 0x28))) - (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 10)))) - (*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0xd))) >> 1);
  if (((int)((uVar4 ^ (int)uVar4 >> 0xf) - ((int)uVar4 >> 0xf)) < 4) &&
     ((int)((local_10 ^ (int)local_10 >> 0xf) - ((int)local_10 >> 0xf)) < 4)) {
    f_13d5_00a7((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)),*((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xc))));
    g_07e2 = 3;
    f_2b98_0a53((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)));
  }
  else {
    uVar11 = (undefined2)((ulong)param_2 >> 0x10);
    iVar9 = (int)param_2;
    if (-local_10 == *((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x11))) || -*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x11))) < (int)local_10) {
      if (*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x11))) < (int)local_10) {
        local_10 = *((uint FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x11)));
      }
    }
    else {
      local_10 = -*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x11)));
    }
    uVar12 = (undefined2)((ulong)param_3 >> 0x10);
    if (*((char FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)((int)param_3 + 5))) != '\0') {
      *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 10))) = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 10))) + (char)local_10;
    }
    if (*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf))) < (int)uVar4) {
      uVar4 = *((uint FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf)));
    }
    else if (-uVar4 != *((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf))) && (int)uVar4 <= -*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf)))) {
      uVar4 = -*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf)));
    }
    if (((*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x1c))) & 4) == 0) &&
       (((*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar3 + 0x28))) - (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 10))) != *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0xd))) >> 1 ||
         ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xb))) == '\0' && ((int)uVar4 < 0)))) ||
        ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xb))) != '\0' && (0 < (int)uVar4)))))) {
      if (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xb))) == '\0') {
        uVar4 = *((uint FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf)));
      }
      else {
        uVar4 = -*((int FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0xf)));
      }
    }
    if (*((char FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)((int)param_3 + 5))) != '\0') {
      *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8))) = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8))) + uVar4;
    }
    uVar4 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar3 + 0x26))) - *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8)));
    uVar5 = (*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar3 + 0x28))) - (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 10)))) - (*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0xd))) >> 1);
    uVar6 = (int)uVar4 >> 0xf;
    if (((int)((uVar4 ^ uVar6) - uVar6) < 4) &&
       (uVar4 = (int)uVar5 >> 0xf, (int)((uVar5 ^ uVar4) - uVar4) < 4)) {
      f_13d5_00a7((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)),*((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xc))));
      g_07e2 = 5;
      f_2b98_0a53((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)));
    }
    else if ((*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8))) < -0xe) || (0xe0 < *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 8))))) {
      g_07e2 = 4;
      f_2b98_0a53((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)));
    }
    else {
      *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xe))) = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xe))) + '\x01';
      if (*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x1b))) <= *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xe)))) {
        if (*((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x1a))) == -1) {
          f_2b98_0a53((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7)));
          g_07e2 = 6;
        }
        else {
          *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0xe))) = *((undefined1 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar9 + 0x1a)));
        }
      }
    }
  }
  return;
}

