/* sks: ret=al near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern int FN f_2b98_00b7();


undefined1 FN x_2b98_00ce(int *param_1,undefined1 *param_2)
{
  char cVar1;
  int iVar2;
  char cVar3;
  int iVar4;
  int *piVar5;
  int NP *piVar6;
  undefined2 uVar7;
  char local_e;
  char local_d;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  piVar5 = (int FAR*)param_1;
  if (piVar5[1] < 0x15) {
    cVar1 = *(char FAR*)((int)piVar5 + 0x2f);
    piVar6 = (int FAR*)(*(int FAR*)((int)piVar5 + 0x13) + (uint)*((byte FAR*)MK_S0726(piVar5 + 9)) * 4);
    iVar4 = piVar6[1];
    iVar2 = *piVar6;
    local_6 = piVar5[1] >> 1;
    if (local_6 < 0) {
      local_6 = 0;
    }
    if (9 < local_6) {
      local_6 = 9;
    }
    if (*(char FAR*)((int)piVar5 + 0xf) == '\0') {
      local_d = '\x01';
      local_a = ((int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x21) +
                 *((int FAR*)MK_S0726(iVar2 + 0x17)) + *param_1 >> 1) + -1;
      local_c = local_a + ((int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x22) -
                           (int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x21) >> 1);
    }
    else {
      local_d = -1;
      local_a = ((-*((int FAR*)MK_S0726(iVar2 + 0x17)) -
                 (int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x21)) + *param_1 >> 1) +
                1;
      local_c = local_a - ((int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x22) -
                           (int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x21) >> 1);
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
    while( true ) {
      for (local_8 = 0;
          local_8 <= (int)*(char FAR*)((char FAR*)*(char FAR* FAR*)((int)piVar5 + 0x1d) + 0x23) >> 1;
          local_8 = local_8 + 1) {
        local_e = -1;
        while (((local_e < '\x02' && (local_8 != 0)) || ((local_e == -1 && (local_8 == 0))))) {
          iVar4 = local_6 + local_8 * local_e;
          if ((-1 < iVar4) && (iVar4 < 10)) {
            if ((*((char FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x8fa)) != '\0') &&
               (((*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x8fa)) <= g_8ffe &&
                 (*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x8fa)) * 0x34 + -5) != cVar1))
                && (*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x8fa)) * 0x34 + -0x10) ==
                    '\0')))) {
              *param_2 = *((undefined1 FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x8fa));
              cVar3 = f_2b98_00b7((undefined1 FAR*)param_2,(*(u16 FAR*)((u8 FAR*)&param_2 + 2)));
              if (cVar3 != '\0') {
                return *param_2;
              }
            }
            if (((*((char FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x4e0)) != '\0') &&
                (*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x4e0)) <= g_8ffe)) &&
               ((*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x4e0)) * 0x34 + -5) != cVar1 &&
                (*(char FAR*)((uint)*((byte FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x4e0)) * 0x34 + -0x10) == '\0'))
               )) {
              *param_2 = *((undefined1 FAR*)MK_S0726(iVar4 * 0x69 + local_a + 0x4e0));
              return *param_2;
            }
          }
          local_e = local_e + '\x02';
        }
      }
      if (local_a == local_c) break;
      local_a = local_a + local_d;
    }
    *param_2 = 0;
  }
  else {
    *param_2 = 0;
  }
  return 0;
}

