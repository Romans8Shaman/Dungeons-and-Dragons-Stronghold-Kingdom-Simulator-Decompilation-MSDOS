#include "ghidra.h"
extern u16 FAR g_0466;
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern int FN f_12a6_009d();
extern int FN f_12a6_00f7();
extern int FN f_12a6_00fc();
extern int FN f_12da_0025();
extern int FN f_12ef_0057();
extern int FN f_2d89_0472();
extern int FN f_2d89_06a2();
extern int FN f_2d89_0883();




void FN x_2d89_08ee(void)
{
  undefined1 uVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  int iVar8;
  byte bVar11;
  undefined2 uVar9;
  int iVar10;
  int iVar12;
  undefined1 NP *puVar13;
  uint NP *puVar14;
  int iVar15;
  undefined1 local_26;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  uint local_8;
  int local_6;
  
  uVar7 = g_0466;
  g_900c = g_899f + -0x11;
  g_900a = g_899d + -8;
  if (g_900c < 0) {
    g_900c = 0;
  }
  if (g_900a < 0) {
    g_900a = 0;
  }
  if (0x92 < g_900c + 0x22) {
    g_900c = 0x70;
  }
  if (0x3a < g_900a + 0xf) {
    g_900a = 0x2b;
  }
  local_8 = 7;
  for (local_6 = 0; local_6 < 0x10; local_6 = local_6 + 1) {
    iVar15 = 0xef;
    iVar8 = (g_900a + local_6) * 0x94 + g_8a05 + g_900c;
    local_10 = (undefined1 FAR*)CONCAT22(g_8a07,((undefined1 FAR*)MK_DG(iVar8 + 0x94)));
    puVar13 = ((undefined1 FAR*)MK_DG(g_8a05 + (g_900a + local_6) * 0x94 + g_900c));
    local_14 = (undefined1 FAR*)CONCAT22(g_8a07,puVar13);
    puVar14 = ((uint FAR*)MK_DG(g_8a09 + (g_900a + local_6) * 0x128 + g_900c * 2));
    local_18 = (uint FAR*)CONCAT22(g_8a0b,puVar14);
    if (g_900a + local_6 != 0 &&
        SCARRY2(g_900a,local_6) == g_900a + local_6 < 0) {
      puVar14 = ((uint FAR*)MK_DG((g_900a + local_6) * 0x128 + g_8a09 + g_900c * 2 +
                        -0x128));
    }
    local_1c = (uint FAR*)CONCAT22(g_8a0b,puVar14);
    uVar1 = *local_10;
    local_10 = (undefined1 FAR*)CONCAT22(g_8a07,((undefined1 FAR*)MK_DG(iVar8 + 0x95)));
    uVar2 = *local_14;
    local_14 = (undefined1 FAR*)CONCAT22(g_8a07,puVar13 + 1);
    for (iVar8 = 0; iVar8 < 0x23; iVar8 = iVar8 + 1) {
      uVar3 = *local_10;
      local_10 = (undefined1 FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_10 + 2)),((undefined1 FAR*)MK_DG(local_10)) + 1);
      uVar4 = *local_14;
      local_14 = (undefined1 FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_14 + 2)),((undefined1 FAR*)MK_DG(local_14)) + 1);
      uVar5 = *local_18;
      local_18 = (uint FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_18 + 2)),((uint FAR*)MK_DG(local_18)) + 1);
      uVar6 = *local_1c;
      local_1c = (uint FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_1c + 2)),((uint FAR*)MK_DG(local_1c)) + 1);
      bVar11 = (byte)(uVar6 >> 8);
      local_26 = (undefined1)uVar5;
      if ((uVar5 & 4) == 0) {
        uVar9 = f_12ef_0057(CONCAT11(bVar11,uVar1),CONCAT11(bVar11,uVar3),
                                    CONCAT11(bVar11,uVar2),CONCAT11(bVar11,local_26),1,uVar7);
        uVar9 = f_12ef_0057(uVar2,uVar4,uVar3,uVar5 & 0xff,2,uVar9);
        f_12a6_00f7(iVar15,local_8 & 0xff,uVar9);
      }
      else {
        uVar9 = f_12ef_0057(CONCAT11(bVar11,uVar1),CONCAT11(bVar11,uVar3),
                                    CONCAT11(bVar11,uVar4),CONCAT11(bVar11,local_26),2,uVar7);
        uVar9 = f_12ef_0057(uVar2,uVar4,uVar1,uVar5 & 0xff,1,uVar9);
        f_12a6_00fc(iVar15,local_8 & 0xff,uVar9);
      }
      if (((uVar5 | uVar6) & 0xc000) != 0) {
        f_2d89_0883(iVar15,local_8,bVar11 >> 6,uVar5 >> 0xe,uVar7);
      }
      iVar15 = iVar15 + 2;
      uVar2 = uVar4;
      uVar1 = uVar3;
    }
    local_8 = local_8 + 3;
  }
  f_2d89_06a2();
  iVar15 = (g_899f - g_900c) * 2;
  iVar10 = iVar15 + 0xea;
  iVar8 = (g_899d - g_900a) * 3;
  iVar12 = iVar8 + 8;
  f_12a6_009d(iVar10,iVar15 + 0xf3,iVar12,0xe0,0x45e,DGSEG);
  f_12a6_009d(iVar10,iVar15 + 0xf3,iVar8 + 0xc,0xe0,0x45e,
                      DGSEG);
  f_12da_0025(iVar10,iVar12,iVar10,iVar8 + 0xc,0xe0,0x45e,
                      DGSEG);
  f_12da_0025(iVar15 + 0xf3,iVar12,iVar15 + 0xf3,iVar8 + 0xc,0xe0,0x45e,
                      DGSEG);
  f_2d89_0472();
  return;
}

