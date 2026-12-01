#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern u16 FAR g_0448;
extern char FAR g_240d[];
extern s8 FAR g_7144;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u16 FAR g_8a21;
extern u16 FAR g_8a23;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern int FN f_12a6_009d();
extern int FN f_12a6_00f7();
extern int FN f_12a6_00fc();
extern int FN f_12c4_002f();
extern int FN f_12da_0025();
extern int FN f_12ef_0057();
extern int FN f_1337_007a();
extern int FN f_1379_0043();
extern int FN f_2d89_0883();
extern int FN f_2d89_0c22();
extern int FN f_2d89_0e03();
extern int FN f_2d89_135d();
extern int FN f_2d89_1b3b();




void FN x_2d89_1558(void)
{
  char cVar1;
  char cVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined1 uVar8;
  undefined2 uVar6;
  undefined2 uVar7;
  char NP *pcVar9;
  uint NP *puVar10;
  int iVar11;
  undefined1 auStack_7a [80];
  uint uStack_2a;
  uint uStack_28;
  int iStack_26;
  int iStack_24;
  undefined2 local_22;
  uint uStack_20;
  uint uStack_1e;
  uint uStack_1c;
  uint uStack_1a;
  uint local_18;
  int local_16;
  undefined4 uStack_14;
  undefined4 uStack_10;
  undefined4 uStack_c;
  undefined4 uStack_8;
  undefined2 uStack_4;
  
  g_9010 = g_899f + -0x35;
  g_900e = g_899d + -0x18;
  if (g_9010 < 0) {
    g_9010 = 0;
  }
  if (g_900e < 0) {
    g_900e = 0;
  }
  if (0x92 < g_9010 + 0x69U) {
    g_9010 = 0x29;
  }
  if (0x3a < g_900e + 0x2fU) {
    g_900e = 0xb;
  }
  local_22 = g_0448;
  local_18 = 7;
  for (local_16 = 0; local_16 < 0x30; local_16 = local_16 + 1) {
    iVar11 = 0xc;
    iVar5 = (g_900e + local_16) * 0x94 + g_8a05 + g_9010;
    uStack_8 = (char FAR*)CONCAT22(g_8a07,((char FAR*)MK_DG(iVar5 + 0x94)));
    pcVar9 = ((char FAR*)MK_DG(g_8a05 + (g_900e + local_16) * 0x94 + g_9010));
    uStack_c = (char FAR*)CONCAT22(g_8a07,pcVar9);
    puVar10 = ((uint FAR*)MK_DG(g_8a09 + (g_900e + local_16) * 0x128 + g_9010 * 2));
    uStack_10 = (uint FAR*)CONCAT22(g_8a0b,puVar10);
    if (g_900e + local_16 != 0 &&
        SCARRY2(g_900e,local_16) == g_900e + local_16 < 0) {
      puVar10 = ((uint FAR*)MK_DG((g_900e + local_16) * 0x128 + g_8a09 + g_9010 * 2 +
                        -0x128));
    }
    uStack_14 = (uint FAR*)CONCAT22(g_8a0b,puVar10);
    uStack_1c = (uint)*uStack_8;
    uStack_8 = (char FAR*)CONCAT22(g_8a07,((char FAR*)MK_DG(iVar5 + 0x95)));
    uStack_20 = (uint)*uStack_c;
    uStack_c = (char FAR*)CONCAT22(g_8a07,pcVar9 + 1);
    for (iVar5 = 0; iVar5 < 0x69; iVar5 = iVar5 + 1) {
      uStack_1a = uStack_1c;
      uVar4 = uStack_1a;
      uStack_1e = uStack_20;
      uVar3 = uStack_1e;
      cVar1 = *uStack_8;
      uStack_8 = (char FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&uStack_8 + 2)),((char FAR*)MK_DG(uStack_8)) + 1);
      cVar2 = *uStack_c;
      uStack_c = (char FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&uStack_c + 2)),((char FAR*)MK_DG(uStack_c)) + 1);
      uStack_28 = *uStack_10;
      uStack_10 = (uint FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&uStack_10 + 2)),((uint FAR*)MK_DG(uStack_10)) + 1);
      uStack_2a = *uStack_14;
      uStack_14 = (uint FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&uStack_14 + 2)),((uint FAR*)MK_DG(uStack_14)) + 1);
      uVar8 = (undefined1)(uStack_2a >> 8);
      (*(u8 FAR*)((u8 FAR*)&uStack_1a + 0)) = (undefined1)uStack_1c;
      uStack_1c = (int)cVar1;
      uStack_1a = uVar4;
      if ((uStack_28 & 4) == 0) {
        (*(u8 FAR*)((u8 FAR*)&uStack_1e + 0)) = (undefined1)uStack_20;
        uVar6 = CONCAT11(uVar8,(undefined1)uStack_1e);
        uVar7 = CONCAT11(uVar8,(undefined1)uStack_1a);
        uStack_20 = (int)cVar2;
        uStack_1e = uVar3;
        uVar6 = f_12ef_0057(uVar7,CONCAT11(uVar8,cVar1),uVar6,
                                    CONCAT11(uVar8,(undefined1)uStack_28),1,local_22);
        uVar6 = f_12ef_0057(uStack_1e & 0xff,uStack_20 & 0xff,uStack_1c & 0xff,
                                    uStack_28 & 0xff,2,uVar6);
        f_12a6_00f7(iVar11,local_18 & 0xff,uVar6);
      }
      else {
        uVar6 = CONCAT11(uVar8,(undefined1)uStack_1a);
        uStack_20 = (int)cVar2;
        uVar6 = f_12ef_0057(uVar6,CONCAT11(uVar8,cVar1),CONCAT11(uVar8,cVar2),
                                    CONCAT11(uVar8,(undefined1)uStack_28),2,local_22);
        uVar6 = f_12ef_0057(uStack_1e & 0xff,uStack_20 & 0xff,uStack_1a & 0xff,
                                    uStack_28 & 0xff,1,uVar6);
        f_12a6_00fc(iVar11,local_18 & 0xff,uVar6);
      }
      if (((uStack_28 | uStack_2a) & 0xc000) != 0) {
        f_2d89_0883(iVar11,local_18,uStack_2a >> 0xe,uStack_28 >> 0xe,local_22);
      }
      iVar11 = iVar11 + 2;
    }
    f_2d89_0c22(0x69,local_16);
    local_18 = local_18 + 3;
  }
  f_2d89_135d();
  f_2d89_1b3b();
  iVar5 = (g_899f - g_9010) * 2;
  iStack_24 = iVar5 + 7;
  iStack_26 = (g_899d - g_900e) * 3 + 8;
  f_12a6_009d(iStack_24,iVar5 + 0x10,iStack_26,0xe0,0x440,
                      DGSEG);
  f_12a6_009d(iStack_24,iStack_24 + 9,iStack_26 + 4,0xe0,0x440,
                      DGSEG);
  f_12da_0025(iStack_24,iStack_26,iStack_24,iStack_26 + 4,0xe0,0x440,
                      DGSEG);
  f_12da_0025(iStack_24 + 9,iStack_26,iStack_24 + 9,iStack_26 + 4,0xe0,0x440,
                      DGSEG);
  f_2d89_0e03();
  uStack_4 = g_0430;
  pcVar9 = DGSEG;
  g_0430 = g_0448;
  g_042c = 0xb6;
  g_042e = 10;
  if (g_7144 == '\0') {
    f_1379_0043(g_899f,g_899d,g_8a21,g_8a23,0x13f,0xe0);
    uVar6 = f_1337_007a(auStack_7a);
    f_12c4_002f(uVar6,pcVar9);
  }
  g_0430 = uStack_4;
  return;
}

