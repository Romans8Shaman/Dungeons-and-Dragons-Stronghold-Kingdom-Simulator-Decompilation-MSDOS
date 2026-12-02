#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern int FN f_2b98_00b7();


undefined1 FN x_2b98_0426(int *param_1,byte *param_2,char param_3)
{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  char cVar4;
  undefined1 uVar5;
  int iVar6;
  int *piVar7;
  int NP *piVar8;
  undefined2 uVar9;
  char local_e;
  char local_d;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  piVar7 = (int FAR*)param_1;
  if (((*((byte FAR*)MK_S0726((int)piVar7 + 0x21)) < *((byte FAR*)MK_S0726(piVar7 + 0x11))) &&
      ((*((uint FAR*)MK_S0726((int)piVar7 + 0x2b)) & 0x820) == 0)) &&
     ((*(uint FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x3c) & 0x20) == 0)) {
    *param_2 = param_3 + 1;
    uVar5 = 1;
  }
  else {
    cVar1 = *((char FAR*)MK_S0726((int)piVar7 + 0x2f));
    piVar8 = (int FAR*)(*((int FAR*)MK_S0726((int)piVar7 + 0x13)) + (uint)*((byte FAR*)MK_S0726(piVar7 + 9)) * 4);
    iVar6 = piVar8[1];
    iVar2 = *piVar8;
    local_6 = piVar7[1] >> 1;
    if (local_6 < 0) {
      local_6 = 0;
    }
    if (9 < local_6) {
      local_6 = 9;
    }
    if (*((char FAR*)MK_S0726((int)piVar7 + 0xf)) == '\0') {
      local_d = '\x01';
      local_a = ((int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1b) +
                 *((int FAR*)MK_S0726(iVar2 + 0x17)) + *param_1 >> 1) + -1;
      local_c = local_a + ((int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1c) -
                           (int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1b) >> 1);
    }
    else {
      local_d = -1;
      local_a = ((-*((int FAR*)MK_S0726(iVar2 + 0x17)) -
                 (int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1b)) + *param_1 >> 1) +
                1;
      local_c = local_a - ((int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1c) -
                           (int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1b) >> 1);
    }
    if (local_a < 0) {
      local_a = 0;
    }
    if (local_c < 0) {
      local_c = 0;
    }
    if (0x68 < local_a) {
      local_a = 0x68;
    }
    if (0x68 < local_c) {
      local_c = 0x68;
    }
    for (; local_a != local_c; local_a = local_a + local_d) {
      for (local_8 = 0;
          local_8 <= (int)*(char FAR*)((int)*((undefined4 FAR*)MK_S0726((int)piVar7 + 0x1d)) + 0x1d) >> 1;
          local_8 = local_8 + 1) {
        local_e = -1;
        while (((local_e < '\x02' && (local_8 != 0)) || ((local_e == -1 && (local_8 == 0))))) {
          iVar6 = local_6 + local_8 * local_e;
          if ((-1 < iVar6) && (iVar6 < 10)) {
            if ((*((char FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) != '\0') &&
               ((((*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) <= g_8ffe &&
                  (*(byte FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) * 0x34 + -0x13) <
                   *(byte FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) * 0x34 + -0x12))) &&
                 (*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) * 0x34 + -5) == cVar1))
                && ((*(char FAR*)*(undefined4 FAR*)
                               ((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) * 0x34 + -0x17) ==
                     cVar1 && (uVar3 = *(undefined4 FAR*)
                                        ((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa)) * 0x34 +
                                        -0x17), (*((uint FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + 0x3c))) & 0x20) == 0)))))) {
              *param_2 = *((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa));
              cVar4 = f_2b98_00b7((byte FAR*)param_2,(*(u16 FAR*)((u8 FAR*)&param_2 + 2)));
              if ((cVar4 != '\0') &&
                 ((*(byte FAR*)((uint)*param_2 * 0x34 + -0x13) <
                   *(byte FAR*)((uint)*param_2 * 0x34 + -0x12) &&
                  ((*(uint FAR*)((uint)*param_2 * 0x34 + -9) & 0x820) == 0)))) {
                return *((undefined1 FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x8fa));
              }
            }
            if ((((*((char FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) != '\0') &&
                 (*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) <= g_8ffe)) &&
                (*(byte FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) * 0x34 + -0x13) <
                 *(byte FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) * 0x34 + -0x12))) &&
               (((*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) * 0x34 + -5) == cVar1 &&
                 (*(char FAR*)*(undefined4 FAR*)
                            ((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) * 0x34 + -0x17) ==
                  cVar1)) &&
                (uVar3 = *(undefined4 FAR*)
                          ((uint)*((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0)) * 0x34 + -0x17),
                (*((uint FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + 0x3c))) & 0x20) == 0)))) {
              *param_2 = *((byte FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0));
              return *((undefined1 FAR*)MK_S0726(iVar6 * 0x69 + local_a + 0x4e0));
            }
          }
          local_e = local_e + '\x02';
        }
      }
    }
    *param_2 = 0;
    uVar5 = 0;
  }
  return uVar5;
}

