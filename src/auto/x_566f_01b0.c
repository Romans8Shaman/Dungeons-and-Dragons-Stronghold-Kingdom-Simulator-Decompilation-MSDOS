#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_13f1_002f();
extern int FN f_566f_003d();
extern int FN f_566f_05ac();


void FN x_566f_01b0(undefined4 param_1,undefined4 param_2,int param_3,undefined1 param_4)
{
  undefined2 uVar1;
  undefined2 uVar2;
  uint uVar3;
  byte bVar4;
  char cVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined1 NP *puVar8;
  undefined2 NP *puVar9;
  undefined2 NP *puVar10;
  int iVar12;
  int iVar11;
  int iVar13;
  int iVar14;
  undefined2 uVar16;
  undefined2 uVar15;
  undefined1 *puVar17;
  uint local_e;
  undefined4 local_c;
  
  iVar13 = 0;
  while( true ) {
    iVar11 = (int)param_1;
    uVar15 = (undefined2)((ulong)param_1 >> 0x10);
    iVar12 = (int)param_2;
    uVar16 = (undefined2)((ulong)param_2 >> 0x10);
    if (param_3 + -1 <= iVar13) break;
    bVar4 = f_566f_05ac(CONCAT11((char)((uint)(iVar13 * 2) >> 8),
                                   *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2)))));
    local_e = *((uint FAR*)MK_S095d((uint)bVar4 * 0x27 + 0x125));
    iVar14 = iVar13;
    while (iVar14 = iVar14 + 1, iVar14 < param_3) {
      bVar4 = f_566f_05ac(CONCAT11((char)((uint)(iVar14 * 2) >> 8),
                                     *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar14 * 2)))));
      if (*((uint FAR*)MK_S095d((uint)bVar4 * 0x27 + 0x125)) < local_e) {
        uVar7 = *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar14 * 2)));
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar14 * 2))) = *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2)));
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2))) = uVar7;
        puVar9 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar12 + iVar14 * 4)));
        uVar7 = puVar9[1];
        uVar1 = *puVar9;
        puVar9 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar12 + iVar13 * 4)));
        uVar2 = *puVar9;
        puVar10 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar12 + iVar14 * 4)));
        puVar10[1] = puVar9[1];
        *puVar10 = uVar2;
        puVar9 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar12 + iVar13 * 4)));
        puVar9[1] = uVar7;
        *puVar9 = uVar1;
        bVar4 = f_566f_05ac(CONCAT11((char)((uint)(iVar13 * 2) >> 8),
                                       *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2)))));
        local_e = *((uint FAR*)MK_S095d((uint)bVar4 * 0x27 + 0x125));
      }
    }
    iVar13 = iVar13 + 1;
  }
  iVar13 = 0;
  do {
    if (param_3 <= iVar13) {
      return;
    }
    bVar4 = f_566f_05ac(CONCAT11((char)((uint)(iVar13 * 2) >> 8),
                                   *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2)))));
    uVar3 = *((uint FAR*)MK_S095d((uint)bVar4 * 0x27 + 0x125));
    puVar9 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar12 + iVar13 * 4)));
    puVar8 = (undefined1 FAR*)*puVar9;
    local_c = (undefined1 FAR*)CONCAT22(puVar9[1],puVar8);
    puVar17 = ((undefined1 FAR*)MK_S095d(0x0));
    uVar6 = f_13f1_002f(param_4);
    if (((int)puVar8 < (int)puVar17) || ((puVar17 == puVar8 && (uVar6 < uVar3)))) {
LAB_666f_037f:
      *local_c = 0x25;
    }
    else {
      uVar7 = f_566f_05ac(CONCAT11((char)((uint)(iVar13 * 2) >> 8),
                                     *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar11 + iVar13 * 2)))),param_4);
      cVar5 = f_566f_003d(uVar7);
      if (cVar5 == '\0') goto LAB_666f_037f;
      *local_c = 0x40;
    }
    iVar13 = iVar13 + 1;
  } while( true );
}

