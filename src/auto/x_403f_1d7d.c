#include "ghidra.h"
extern s8 FAR g_02f3;
extern s8 FAR g_0438;
extern u16 FAR g_0881;
extern char FAR g_240d[];
extern char FAR g_4228[];
extern u16 FAR g_55d6;
extern char FAR g_55f6[];
extern char FAR g_5612[];
extern s8 FAR g_648e;
extern s8 FAR g_7144;
extern u16 FAR g_898e;
extern u16 FAR g_8991;
extern u16 FAR g_8993;
extern u32 FAR g_8995;
extern u16 FAR g_8999;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern s8 FAR g_90e6;
extern s8 FAR g_90e8;
extern int FN f_0000_0938();
extern int FN f_0000_261e();
extern int FN f_0000_2666();
extern int FN f_0000_2747();
extern int FN f_12a6_0093();
extern int FN f_12c4_0039();
extern int FN f_12c4_003e();
extern int FN f_12c4_004d();
extern int FN f_12ef_0039();
extern int FN f_12f8_0020();
extern int FN f_1315_0052();
extern int FN f_1315_005c();
extern int FN f_1322_0034();
extern int FN f_1322_0052();
extern int FN f_1337_004d();
extern int FN f_1337_005c();
extern int FN f_1356_0034();
extern int FN f_136f_005c();
extern int FN f_1379_0043();
extern int FN f_137f_002f();
extern int FN f_13b6_0020();
extern int FN f_13d5_0034();
extern int FN f_403f_056e();
extern int FN f_403f_1532();
extern int FN f_403f_1674();
extern int FN f_403f_18b6();
extern int FN f_403f_1991();
extern int FN f_403f_1ac1();
extern int FN f_403f_1ca4();
extern int FN f_403f_1d4a();
extern int FN f_403f_510e();




void FN x_403f_1d7d(void)
{
  byte *pbVar1;
  char *pcVar2;
  uint *puVar3;
  int *piVar4;
  undefined1 uVar5;
  uint uVar6;
  undefined4 uVar7;
  bool bVar8;
  bool bVar9;
  byte bVar10;
  char cVar11;
  char cVar12;
  byte bVar13;
  uint uVar14;
  char NP *pcVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  uint uVar20;
  undefined2 uVar21;
  undefined2 uVar22;
  undefined2 uVar23;
  bool bVar24;
  uint local_2e;
  int local_2c;
  int local_2a;
  byte local_20;
  byte local_1f;
  byte local_1e;
  char local_1d;
  char local_1c;
  byte local_1b;
  int local_1a;
  int local_18;
  uint local_16;
  uint local_14;
  uint local_12;
  uint local_10;
  int local_e;
  int local_c;
  uint local_a;
  undefined2 local_8;
  byte local_6;
  byte local_5;
  uint local_4;
  
  if (g_7144 == '\0') {
    local_1d = '\0';
    local_1c = '\0';
    for (local_16 = 0xf8; local_16 < g_8999; local_16 = local_16 + 1) {
      pbVar1 = (byte FAR*)((int)g_8995 + local_16 * 9 + 3);
      *pbVar1 = *pbVar1 & 0xfc;
    }
    for (local_16 = 0; (int)local_16 < (int)(uint)g_90e6; local_16 = local_16 + 1) {
      if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3d) != '\0') {
        f_403f_056e(CONCAT11(0x21,(undefined1)local_16));
      }
    }
    g_898e = 0x3e;
    if (g_0438 != '\0') {
      f_0000_2747(0x55e0,DGSEG,0x3e);
    }
    for (uVar20 = 0xf8; uVar20 < g_8999; uVar20 = uVar20 + 1) {
      uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
      iVar16 = (int)g_8995;
      if ((*((byte FAR*)MK_DG(iVar16 + uVar20 * 9 + 3)) & 3) == 0) {
        bVar10 = *((byte FAR*)MK_DG(iVar16 + uVar20 * 9 + 2));
        if ((bVar10 == 0xff) ||
           (uVar7 = *(undefined4 FAR*)((uint)bVar10 << 2), *(char FAR*)((int)uVar7 + 0x3f) == '\0')) {
          local_8 = 0x96;
        }
        else {
          local_8 = 0x5dc;
        }
        if (*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1)) != '\0') {
          bVar10 = f_1337_005c(local_8);
          uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
          iVar16 = (int)g_8995;
          if ((int)(uint)bVar10 <
              (int)(100 - (uint)*(byte FAR*)((uint)*((byte FAR*)MK_DG(iVar16 + uVar20 * 9)) * 0x27 + 0x130))) {
            local_20 = *((byte FAR*)MK_DG(iVar16 + uVar20 * 9));
            pcVar2 = ((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1));
            *pcVar2 = *pcVar2 + -1;
            iVar16 = (int)g_8995;
            uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
            if (((*(uint FAR*)((uint)local_20 * 0x27 + 0x121) & 4) == 0) &&
               ((*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1)) == '\0' ||
                ((*(uint FAR*)((uint)local_20 * 0x27 + 0x121) & 0x200) != 0)))) {
              f_403f_1674(uVar20,&local_1c);
            }
            else if (((*(int FAR*)((char FAR*)g_4228 + 0xc + (uint)local_20 * 0xc)
                       != 0 || *(int FAR*)((char FAR*)g_4228 + 0xe +
                                       (uint)local_20 * 0xc) != 0) ||
                     (*(char FAR*)((uint)local_20 * 0x27 + 0x11e) == '\x10')) &&
                    (cVar11 = f_403f_510e(CONCAT11((char)(uVar20 * 9 >> 8),
                                                     *((undefined1 FAR*)MK_DG(iVar16 + uVar20 * 9 + 4))),
                                            CONCAT11((char)(uVar20 * 9 >> 8),
                                                     *((undefined1 FAR*)MK_DG(iVar16 + uVar20 * 9 + 6)))),
                    cVar11 != '\0')) {
              local_1c = '\x01';
            }
          }
        }
      }
    }
    g_898e = 0x43;
    if (g_0438 != '\0') {
      f_0000_2747(0x55e0,DGSEG,0x43);
    }
    for (local_16 = 0; (int)local_16 < (int)(uint)g_90e6; local_16 = local_16 + 1) {
      if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3d) != '\0') {
        *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa2) = 0;
        cVar11 = *(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3f);
        if ((cVar11 == '\0') &&
           (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4f) <
            *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d) >> 1)) {
          bVar8 = true;
        }
        else {
          bVar8 = false;
        }
        uVar20 = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x54);
        uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
        iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
        iVar16 = *((int FAR*)MK_DG(iVar16 + 0x58)) + ((int)uVar20 >> 0xf) +
                 (uint)CARRY2(*((uint FAR*)MK_DG(iVar16 + 0x56)),uVar20);
        if ((iVar16 < 1) && (iVar16 < 0)) {
          for (uVar20 = 0xf8; uVar20 < g_8999; uVar20 = uVar20 + 1) {
            uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
            iVar16 = (int)g_8995;
            local_20 = *((byte FAR*)MK_DG(iVar16 + uVar20 * 9));
            if ((*((byte FAR*)MK_DG(iVar16 + uVar20 * 9 + 2)) == local_16) &&
               (*(int FAR*)((uint)local_20 * 0x27 + 0x123) < 0)) {
              uVar14 = *(uint FAR*)((uint)local_20 * 0x27 + 0x123);
              uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              iVar19 = *((int FAR*)MK_DG(iVar19 + 0x58)) + ((int)uVar14 >> 0xf) +
                       (uint)CARRY2(*((uint FAR*)MK_DG(iVar19 + 0x56)),uVar14);
              if ((iVar19 < 1) && (iVar19 < 0)) {
                if ((cVar11 == '\0') && (*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1)) != '\0')) {
                  bVar10 = f_1337_005c(100);
                  uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
                  iVar16 = (int)g_8995;
                  if (*(byte FAR*)((uint)*((byte FAR*)MK_DG(iVar16 + uVar20 * 9)) * 0x27 + 0x130) <= bVar10) {
                    if (*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1)) != '\0') {
                      pcVar2 = ((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1));
                      *pcVar2 = *pcVar2 + -1;
                    }
                    iVar16 = (int)g_8995;
                    uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
                    if (((*(uint FAR*)((uint)local_20 * 0x27 + 0x121) & 4) == 0) &&
                       ((*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 1)) == '\0' ||
                        ((*(uint FAR*)((uint)local_20 * 0x27 + 0x121) & 0x200) != 0)))) {
                      f_403f_1674(uVar20,&local_1c);
                    }
                    else if (((*(int FAR*)((char FAR*)g_4228 + 0xc +
                                       (uint)local_20 * 0xc) != 0 ||
                               *(int FAR*)((char FAR*)g_4228 + 0xe +
                                       (uint)local_20 * 0xc) != 0) ||
                             (*(char FAR*)((uint)local_20 * 0x27 + 0x11e) == '\x10')) &&
                            (cVar12 = f_403f_510e(CONCAT11((char)(uVar20 * 9 >> 8),
                                                             *(undefined1 FAR*)
                                                              (iVar16 + uVar20 * 9 + 4)),
                                                    CONCAT11((char)(uVar20 * 9 >> 8),
                                                             *(undefined1 FAR*)
                                                              (iVar16 + uVar20 * 9 + 6))),
                            cVar12 != '\0')) {
                      local_1c = '\x01';
                    }
                  }
                }
              }
              else {
                uVar6 = *(uint FAR*)((uint)local_20 * 0x27 + 0x123);
                uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
                iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
                puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
                uVar14 = *puVar3;
                *puVar3 = *puVar3 + uVar6;
                piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
                *piVar4 = *piVar4 + ((int)uVar6 >> 0xf) + (uint)CARRY2(uVar14,uVar6);
              }
            }
          }
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          *((undefined2 FAR*)MK_DG(iVar16 + 0x58)) = 0;
          *((undefined2 FAR*)MK_DG(iVar16 + 0x56)) = 0;
        }
        else {
          if ((cVar11 == '\0') && (0 < *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x54))) {
            local_10 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x54) / 10;
          }
          else {
            local_10 = 0;
          }
          bVar24 = CARRY2(g_8991,local_10);
          g_8991 = g_8991 + local_10;
          g_8993 = g_8993 + ((int)local_10 >> 0xf) + (uint)bVar24;
          uVar14 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x54) - local_10;
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
          uVar20 = *puVar3;
          *puVar3 = *puVar3 + uVar14;
          piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
          *piVar4 = *piVar4 + ((int)uVar14 >> 0xf) + (uint)CARRY2(uVar20,uVar14);
        }
        if ((*(uint FAR*)((uint)*(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3e) * 0x95 + 0x2712) &
            0x100) == 0) {
          if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4f) <
              *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d)) {
            local_12 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d) -
                       *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4f);
            uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
            iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
            iVar16 = *((int FAR*)MK_DG(iVar19 + 0x62));
            if ((-1 < iVar16) && ((0 < iVar16 || (*((int FAR*)MK_DG(iVar19 + 0x60)) != 0)))) {
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              uVar20 = *((uint FAR*)MK_DG(iVar16 + 0x62));
              if ((uVar20 < 0x8000) && ((0 < (int)uVar20 || (local_12 < *((uint FAR*)MK_DG(iVar16 + 0x60))))))
              {
                local_14 = local_12;
              }
              else {
                local_14 = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x60);
              }
              local_12 = local_12 - local_14;
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x60));
              uVar20 = *puVar3;
              *puVar3 = *puVar3 - local_14;
              piVar4 = ((int FAR*)MK_DG(iVar16 + 0x62));
              *piVar4 = *piVar4 - (uint)(uVar20 < local_14);
            }
            if (local_12 != 0) {
              local_a = local_12;
              if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa0) < local_12) {
                local_a = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa0);
              }
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              uVar20 = *((uint FAR*)MK_DG(iVar16 + 0x58));
              if (((int)uVar20 < 1) && ((0x7fff < uVar20 || (*((uint FAR*)MK_DG(iVar16 + 0x56)) < local_a))))
              {
                local_a = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x56);
              }
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
              uVar20 = *puVar3;
              *puVar3 = *puVar3 - local_a;
              piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
              *piVar4 = *piVar4 - (uint)(uVar20 < local_a);
              local_12 = local_12 - local_a;
              *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa2) = local_a;
            }
            if (cVar11 == '\0') {
              for (iVar16 = 0; (local_12 != 0 && (iVar16 < (int)(uint)g_90e6));
                  iVar16 = iVar16 + 1) {
                if ((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(iVar16 * 4)) + 0x3d) != '\0') &&
                   ((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(iVar16 * 4)) + 0x3f) == '\0' &&
                    (uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(iVar16 * 4)) >> 0x10),
                    iVar19 = (int)*((undefined4 FAR*)MK_DG(iVar16 * 4)),
                    *((int FAR*)MK_DG(iVar19 + 0x60)) != 0 || *((int FAR*)MK_DG(iVar19 + 0x62)) != 0)))) {
                  uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(iVar16 * 4)) >> 0x10);
                  iVar19 = (int)*((undefined4 FAR*)MK_DG(iVar16 * 4));
                  uVar20 = *((uint FAR*)MK_DG(iVar19 + 0x62));
                  if ((uVar20 < 0x8000) &&
                     ((0 < (int)uVar20 || (local_12 < *((uint FAR*)MK_DG(iVar19 + 0x60)))))) {
                    local_14 = local_12;
                  }
                  else {
                    local_14 = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(iVar16 * 4)) + 0x60);
                  }
                  local_12 = local_12 - local_14;
                  uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(iVar16 * 4)) >> 0x10);
                  iVar19 = (int)*((undefined4 FAR*)MK_DG(iVar16 * 4));
                  puVar3 = ((uint FAR*)MK_DG(iVar19 + 0x60));
                  uVar20 = *puVar3;
                  *puVar3 = *puVar3 - local_14;
                  piVar4 = ((int FAR*)MK_DG(iVar19 + 0x62));
                  *piVar4 = *piVar4 - (uint)(uVar20 < local_14);
                }
              }
            }
            uVar20 = 0;
            while ((uVar20 < g_9097 && (local_12 != 0))) {
              uVar21 = (undefined2)((ulong)g_908e >> 0x10);
              iVar16 = (int)g_908e;
              if (((*((char FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0x18)) == '\0') &&
                  (*((byte FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0x1a)) == local_16)) &&
                 ((bVar8 || (1 < *((byte FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0xe)))))) {
                if (*((char FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0xe)) != '\0') {
                  if (g_0438 != '\0') {
                    f_0000_2747(0x55e5,DGSEG);
                  }
                  pcVar2 = (char FAR*)((int)g_908e + uVar20 * 0x37 + 0xe);
                  *pcVar2 = *pcVar2 + -1;
                  if (*(char FAR*)((int)g_908e + uVar20 * 0x37 + 0xe) == '\0') {
                    local_1d = '\x01';
                  }
                }
                local_12 = local_12 - 1;
              }
              uVar20 = uVar20 + 1;
            }
          }
          else {
            uVar14 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4f) -
                     *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d);
            uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
            iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
            puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x60));
            uVar20 = *puVar3;
            *puVar3 = *puVar3 + uVar14;
            piVar4 = ((int FAR*)MK_DG(iVar16 + 0x62));
            *piVar4 = *piVar4 + (uint)CARRY2(uVar20,uVar14);
          }
        }
        uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
        iVar17 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
        iVar16 = *((int FAR*)MK_DG(iVar17 + 0x62));
        uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
        iVar18 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
        iVar19 = *((int FAR*)MK_DG(iVar18 + 0x80));
        if ((iVar19 <= iVar16) &&
           ((iVar19 < iVar16 || (*((uint FAR*)MK_DG(iVar18 + 0x7e)) < *((uint FAR*)MK_DG(iVar17 + 0x60)))))) {
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          uVar20 = *((uint FAR*)MK_DG(iVar16 + 0x60));
          uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          puVar3 = ((uint FAR*)MK_DG(iVar19 + 0x7e));
          iVar16 = (*((int FAR*)MK_DG(iVar16 + 0x62)) - *((int FAR*)MK_DG(iVar19 + 0x80))) - (uint)(uVar20 < *puVar3);
          if ((iVar16 < 0) ||
             ((iVar16 < 1 &&
              (uVar20 - *puVar3 <= *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa0))))) {
            local_a = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x60) -
                      *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x7e);
          }
          else {
            local_a = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa0);
          }
          *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa2) = -local_a;
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
          uVar20 = *puVar3;
          *puVar3 = *puVar3 + local_a;
          piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
          *piVar4 = *piVar4 + (uint)CARRY2(uVar20,local_a);
          uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          uVar21 = *((undefined2 FAR*)MK_DG(iVar16 + 0x7e));
          uVar23 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          *((undefined2 FAR*)MK_DG(iVar19 + 0x62)) = *((undefined2 FAR*)MK_DG(iVar16 + 0x80));
          *((undefined2 FAR*)MK_DG(iVar19 + 0x60)) = uVar21;
        }
        if ((*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x5b) <
             *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d)) &&
           ((*(uint FAR*)((uint)*(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3e) * 0x95 + 0x2712) &
            0x80) == 0)) {
          local_12 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x4d) -
                     *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x5b);
          uVar20 = 0;
          while ((uVar20 < g_9097 && (local_12 != 0))) {
            uVar21 = (undefined2)((ulong)g_908e >> 0x10);
            iVar16 = (int)g_908e;
            if ((*((byte FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0x1a)) == local_16) &&
               ((((*((char FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0x18)) == '\0' &&
                  (*((int FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 8)) == 0)) &&
                 (*((int FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 10)) == 0)) &&
                (3 < *((byte FAR*)MK_DG(iVar16 + uVar20 * 0x37 + 0xe)))))) {
              if (g_0438 != '\0') {
                f_0000_2747(0x55ed,DGSEG);
              }
              pcVar2 = (char FAR*)((int)g_908e + uVar20 * 0x37 + 0xe);
              *pcVar2 = *pcVar2 + -1;
              local_12 = local_12 - 1;
            }
            uVar20 = uVar20 + 1;
          }
        }
        f_137f_002f(local_16);
        f_0000_2666(*((int FAR*)MK_DG(local_16 * 4)) + 0x6a,(((int FAR*)MK_DG(local_16 * 4)))[1],0,6);
        f_0000_2666(*((int FAR*)MK_DG(local_16 * 4)) + 0x76,(((int FAR*)MK_DG(local_16 * 4)))[1],0,6);
        bVar10 = f_1337_005c(100);
        if (bVar10 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa9)) {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x6c) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 100);
        }
        else {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x6a) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 100);
        }
        bVar10 = f_1337_005c(100);
        if (bVar10 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa9)) {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x6e) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x66);
        }
        else {
          piVar4 = (int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x6c);
          *piVar4 = *piVar4 + *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x66);
        }
        piVar4 = (int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x6e);
        *piVar4 = *piVar4 + *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x68);
        bVar10 = f_1337_005c(100);
        if (bVar10 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa9)) {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x78) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x70);
        }
        else {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x76) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x70);
        }
        bVar10 = f_1337_005c(100);
        if (bVar10 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa9)) {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x7a) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x72);
        }
        else {
          piVar4 = (int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x78);
          *piVar4 = *piVar4 + *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x72);
        }
        bVar10 = f_1337_005c(100);
        if (bVar10 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa9)) {
          *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x7c) =
               *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x74);
        }
        else {
          piVar4 = (int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x7a);
          *piVar4 = *piVar4 + *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x74);
        }
        *(undefined1 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa7) =
             *(undefined1 FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xa6);
        if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3f) != '\0') {
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          iVar16 = *((int FAR*)MK_DG(iVar19 + 0x58));
          if ((iVar16 < 1) && ((iVar16 != 0 || (*((int FAR*)MK_DG(iVar19 + 0x56)) == 0)))) {
            uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
            iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
            *((undefined2 FAR*)MK_DG(iVar16 + 0x58)) = 0;
            *((undefined2 FAR*)MK_DG(iVar16 + 0x56)) = 0x32;
          }
        }
        if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xaa) != '\0') {
          local_4 = (uint)*(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0xaa);
          for (uVar20 = 0; (int)uVar20 < (int)(uint)g_90e6; uVar20 = uVar20 + 1) {
            uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
            iVar17 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
            iVar16 = *((int FAR*)MK_DG(iVar17 + 0x58));
            uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
            iVar18 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
            iVar19 = *((int FAR*)MK_DG(iVar18 + 0x8c));
            if ((iVar19 <= iVar16) &&
               ((iVar16 != iVar19 || (*((uint FAR*)MK_DG(iVar18 + 0x8a)) <= *((uint FAR*)MK_DG(iVar17 + 0x56))))))
            break;
            if ((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(uVar20 * 4)) + 0x3d) != '\0') &&
               (((0 < *(int FAR*)((int)*((undefined4 FAR*)MK_DG(uVar20 * 4)) + 0x54) &&
                 (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(uVar20 * 4)) + 0x3f) == '\0')) &&
                (uVar20 != local_16)))) {
              local_2e = (uint)(((long)*(int FAR*)((int)*((undefined4 FAR*)MK_DG(uVar20 * 4)) + 0x54) *
                                 (long)(int)local_4 & 0xffffU) / 100);
              local_2c = 0;
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              uVar14 = *((uint FAR*)MK_DG(iVar16 + 0x8a));
              uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              puVar3 = ((uint FAR*)MK_DG(iVar19 + 0x56));
              iVar16 = (*((int FAR*)MK_DG(iVar16 + 0x8c)) - *((int FAR*)MK_DG(iVar19 + 0x58))) -
                       (uint)(uVar14 < *puVar3);
              if ((iVar16 < 1) && ((iVar16 < 0 || (uVar14 - *puVar3 < local_2e)))) {
                uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
                iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
                uVar14 = *((uint FAR*)MK_DG(iVar16 + 0x8a));
                uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
                iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
                puVar3 = ((uint FAR*)MK_DG(iVar19 + 0x56));
                local_2e = uVar14 - *puVar3;
                local_2c = (*((int FAR*)MK_DG(iVar16 + 0x8c)) - *((int FAR*)MK_DG(iVar19 + 0x58))) -
                           (uint)(uVar14 < *puVar3);
              }
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(uVar20 * 4)) >> 0x10);
              iVar19 = (int)*((undefined4 FAR*)MK_DG(uVar20 * 4));
              iVar16 = *((int FAR*)MK_DG(iVar19 + 0x58));
              if ((iVar16 <= local_2c) &&
                 ((iVar16 < local_2c || (*((uint FAR*)MK_DG(iVar19 + 0x56)) < local_2e)))) {
                uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(uVar20 * 4)) >> 0x10);
                iVar16 = (int)*((undefined4 FAR*)MK_DG(uVar20 * 4));
                local_2c = *((int FAR*)MK_DG(iVar16 + 0x58));
                local_2e = *((uint FAR*)MK_DG(iVar16 + 0x56));
              }
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
              puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
              uVar14 = *puVar3;
              *puVar3 = *puVar3 + local_2e;
              piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
              *piVar4 = *piVar4 + local_2c + (uint)CARRY2(uVar14,local_2e);
              uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(uVar20 * 4)) >> 0x10);
              iVar16 = (int)*((undefined4 FAR*)MK_DG(uVar20 * 4));
              puVar3 = ((uint FAR*)MK_DG(iVar16 + 0x56));
              uVar14 = *puVar3;
              *puVar3 = *puVar3 - local_2e;
              piVar4 = ((int FAR*)MK_DG(iVar16 + 0x58));
              *piVar4 = (*piVar4 - local_2c) - (uint)(uVar14 < local_2e);
            }
          }
        }
        iVar16 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x58);
        if ((iVar16 < 1) && (iVar16 < 0)) {
          uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          *((undefined2 FAR*)MK_DG(iVar16 + 0x58)) = 0;
          *((undefined2 FAR*)MK_DG(iVar16 + 0x56)) = 0;
        }
        uVar21 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
        iVar17 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
        iVar16 = *((int FAR*)MK_DG(iVar17 + 0x58));
        uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
        iVar18 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
        iVar19 = *((int FAR*)MK_DG(iVar18 + 0x8c));
        if ((iVar19 <= iVar16) &&
           ((iVar19 < iVar16 || (*((uint FAR*)MK_DG(iVar18 + 0x8a)) < *((uint FAR*)MK_DG(iVar17 + 0x56)))))) {
          uVar22 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar16 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          uVar21 = *((undefined2 FAR*)MK_DG(iVar16 + 0x8a));
          uVar23 = (undefined2)((ulong)*((undefined4 FAR*)MK_DG(local_16 * 4)) >> 0x10);
          iVar19 = (int)*((undefined4 FAR*)MK_DG(local_16 * 4));
          *((undefined2 FAR*)MK_DG(iVar19 + 0x58)) = *((undefined2 FAR*)MK_DG(iVar16 + 0x8c));
          *((undefined2 FAR*)MK_DG(iVar19 + 0x56)) = uVar21;
        }
      }
    }
    g_898e = 0x40;
    if (g_0438 != '\0') {
      f_0000_2747(0x55e0,DGSEG,0x40);
    }
    for (uVar20 = 0xf8; uVar20 < g_8999; uVar20 = uVar20 + 1) {
      uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
      iVar16 = (int)g_8995;
      if ((*(uint FAR*)((uint)*((byte FAR*)MK_DG(iVar16 + uVar20 * 9)) * 0x27 + 0x121) & 0x40) != 0) {
        if (*((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 8)) != '\0') {
          pcVar2 = ((char FAR*)MK_DG(iVar16 + uVar20 * 9 + 8));
          *pcVar2 = *pcVar2 + -1;
        }
        uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
        if (*(char FAR*)((int)g_8995 + uVar20 * 9 + 8) == '\0') {
          uVar7 = *(undefined4 FAR*)((uint)*(byte FAR*)((int)g_8995 + uVar20 * 9 + 2) << 2);
          if (*(char FAR*)((int)uVar7 + 0x3f) == '\0') {
            f_12f8_0020(0x51,0);
            uVar21 = (undefined2)((ulong)g_8995 >> 0x10);
            pcVar15 = DGSEG;
            uVar21 = f_1379_0043(*(undefined2 FAR*)((int)g_8995 + uVar20 * 9 + 4),
                                         *(undefined2 FAR*)((int)g_8995 + uVar20 * 9 + 6));
            uVar21 = f_1337_004d((char FAR*)g_55f6,
                                         DGSEG,uVar21);
            f_12c4_003e(uVar21,pcVar15);
            f_12c4_004d((uint)g_02f3 * 2 + 0x24,0);
          }
          f_403f_1674(uVar20,&local_1c);
        }
      }
    }
    g_898e = 0x42;
    if (g_0438 != '\0') {
      f_0000_2747(0x55e0,DGSEG,0x42);
    }
    f_12a6_0093(g_8a09,g_8a0b,0,0,0x93,0x3b,0xfff7);
    for (local_16 = 0; local_16 < g_0881; local_16 = local_16 + 1) {
      puVar3 = (uint FAR*)((int)g_8a09 + *((int FAR*)MK_DG(local_16 * 0x13 + 2)) * 0x128 +
                       *((int FAR*)MK_DG(local_16 * 0x13)) * 2);
      *puVar3 = *puVar3 | 8;
    }
    if (g_9097 <= g_55d6) {
      g_55d6 = 0;
      for (local_16 = 0; (int)local_16 < (int)(uint)g_90e6; local_16 = local_16 + 1) {
        if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_16 * 4)) + 0x3d) != '\0') {
          f_0000_261e(*((int FAR*)MK_DG(local_16 * 4)) + 0x8e,(((int FAR*)MK_DG(local_16 * 4)))[1],
                        *((int FAR*)MK_DG(local_16 * 4)) + 0x94,(((int FAR*)MK_DG(local_16 * 4)))[1],3);
        }
      }
    }
    local_e = 0;
    local_5 = f_1356_0034();
    if ((local_5 == 0xff) || (g_90e8 == '\0')) {
      local_c = 0;
    }
    else if (*(byte FAR*)((int)*(undefined4 FAR*)((uint)local_5 << 2) + 0x86) < 5) {
      local_c = 0x28;
    }
    else {
      local_c = (uint)*(byte FAR*)((int)*(undefined4 FAR*)((uint)local_5 << 2) + 0x86) * 4 + 0x14;
    }
    for (local_16 = g_55d6; local_16 < g_9097; local_16 = local_16 + 1) {
      uVar21 = (undefined2)((ulong)g_908e >> 0x10);
      iVar16 = (int)g_908e;
      if (((*((char FAR*)MK_DG(iVar16 + local_16 * 0x37 + 0x18)) == '\0') &&
          (*((int FAR*)MK_DG(iVar16 + local_16 * 0x37 + 8)) == 0)) &&
         (*((int FAR*)MK_DG(iVar16 + local_16 * 0x37 + 10)) == 0)) {
        local_6 = *((byte FAR*)MK_DG(iVar16 + local_16 * 0x37 + 0xd));
        uVar5 = *(undefined1 FAR*)((uint)local_6 * 0x95 + 0x26d6);
        bVar10 = *((byte FAR*)MK_DG(iVar16 + local_16 * 0x37 + 0x1a));
        bVar24 = false;
        bVar9 = false;
        bVar8 = false;
        if (*(char FAR*)((uint)local_6 * 0x95 + 0x271c) == -1) {
          bVar24 = true;
        }
        else {
          local_1b = *(byte FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x89);
          if (local_1b < 5) {
            local_1a = *((int FAR*)MK_DG(iVar16 + local_16 * 0x37 + 2));
            local_18 = f_1379_0043(*((undefined2 FAR*)MK_DG(iVar16 + local_16 * 0x37)));
            pcVar15 = DGSEG;
            if ((*(uint FAR*)((int)g_8a09 + local_1a * 0x128 + local_18 * 2) & 8) == 0) {
              local_1e = 0x22;
              local_1f = 0x21;
              local_20 = 0x22;
            }
            else {
              uVar21 = f_1315_005c(local_18,local_1a,
                                           CONCAT11((char)((uint)&local_20 >> 8),local_1b),&local_20
                                          );
              f_1315_0052(uVar21,pcVar15);
            }
          }
          else {
            local_1e = 0x22;
            local_1f = 0x21;
            local_20 = 0x22;
          }
          bVar13 = f_1337_005c(100);
          if (bVar13 < local_1e) {
            bVar24 = true;
          }
          else if ((uint)bVar13 < (uint)local_1f + (uint)local_1e) {
            bVar9 = true;
          }
          else {
            bVar8 = true;
          }
        }
        if ((bVar8) &&
           (uVar21 = (undefined2)((ulong)g_908e >> 0x10),
           cVar11 = f_136f_005c(*(undefined2 FAR*)((int)g_908e + local_16 * 0x37),
                                        *(undefined2 FAR*)((int)g_908e + local_16 * 0x37 + 2),
                                        uVar5), cVar11 == '\0')) {
          if ((local_1f == 0) && (local_1e == 0)) {
            cVar11 = f_1337_005c(2);
            if (cVar11 == '\0') {
              bVar24 = true;
            }
            else {
              bVar9 = true;
            }
          }
          else {
            bVar13 = f_1337_005c((uint)local_1f + (uint)local_1e);
            if (bVar13 < local_1e) {
              bVar24 = true;
            }
            else {
              bVar9 = true;
            }
          }
        }
        if ((bVar24) && (cVar11 = f_403f_1532(local_16), cVar11 == '\0')) {
          bVar9 = true;
        }
        if (bVar9) {
          if ((*(char FAR*)((uint)local_6 * 0x95 + 0x271c) != -1) && (bVar10 != 0xff)) {
            if ((*(char FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x3f) != '\0') ||
               (*(byte FAR*)((int)g_908e + local_16 * 0x37 + 0xf) <
                *(byte FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x53))) {
              f_403f_18b6((int)g_908e + local_16 * 0x37,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)),local_c);
              uVar20 = 0;
              uVar21 = f_0000_0938();
              iVar16 = (int)g_908e + local_16 * 0x37;
              uVar21 = f_1322_0052(iVar16,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)),
                                           (int)(CONCAT12((uVar20 & 1) != 0,uVar21) >> 1),
                                           (int)uVar20 >> 1);
              uVar14 = f_403f_1d4a(uVar21,iVar16);
              uVar21 = (undefined2)((ulong)g_908e >> 0x10);
              iVar19 = (int)g_908e + local_16 * 0x37;
              uVar20 = *((uint FAR*)MK_DG(iVar19 + 0x10));
              iVar17 = (int)g_908e + local_16 * 0x37;
              *((int FAR*)MK_DG(iVar17 + 0x12)) =
                   *((int FAR*)MK_DG(iVar19 + 0x12)) + iVar16 + (uint)CARRY2(uVar20,uVar14);
              *((int FAR*)MK_DG(iVar17 + 0x10)) = uVar20 + uVar14;
              f_13d5_0034((int)g_908e + local_16 * 0x37,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)));
            }
          }
          f_403f_1991(local_16);
          f_403f_1ac1(local_16);
          f_403f_1ca4(local_16);
        }
        local_2a = (uint)*(byte FAR*)((int)g_908e + local_16 * 0x37 + 0xe) -
                   (uint)*(byte FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0xa4);
        if (0 < local_2a) {
          if (3 < local_2a) {
            local_2a = 3;
          }
          if (local_2a == 3) {
            if (*(int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x92) == 0) {
              local_2a = 2;
            }
            else {
              piVar4 = (int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x92);
              *piVar4 = *piVar4 + -1;
            }
          }
          if (local_2a == 2) {
            if (*(int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x90) == 0) {
              local_2a = 1;
            }
            else {
              piVar4 = (int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x90);
              *piVar4 = *piVar4 + -1;
            }
          }
          if (local_2a == 1) {
            if (*(int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x8e) == 0) {
              local_2a = 0;
            }
            else {
              piVar4 = (int FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0x8e);
              *piVar4 = *piVar4 + -1;
            }
          }
          *(char FAR*)((int)g_908e + local_16 * 0x37 + 0xe) =
               *(char FAR*)((int)*(undefined4 FAR*)((uint)bVar10 << 2) + 0xa4) + (char)local_2a;
        }
        local_e = local_e + 1;
        if (199 < local_e) break;
      }
    }
    g_55d6 = local_16;
    g_648e = 1;
    f_13b6_0020();
    g_898e = 0x44;
    if (g_0438 != '\0') {
      f_0000_2747(0x55e0,DGSEG,0x44);
    }
    uVar20 = g_9097;
    if (local_1d != '\0') {
      while (local_16 = uVar20 - 1, -1 < (int)local_16) {
        uVar21 = (undefined2)((ulong)g_908e >> 0x10);
        iVar16 = (int)g_908e;
        uVar20 = local_16;
        if (*((char FAR*)MK_DG(iVar16 + local_16 * 0x37 + 0xe)) == '\0') {
          if (*(char FAR*)((uint)*((byte FAR*)MK_DG(iVar16 + local_16 * 0x37 + 0xd)) * 0x95 + 0x26d6) == '\0') {
            uVar21 = f_1379_0043(*((undefined2 FAR*)MK_DG(iVar16 + local_16 * 0x37)),
                                         *((undefined2 FAR*)MK_DG(iVar16 + local_16 * 0x37 + 2)),0xa000);
            iVar16 = (uint)*(byte FAR*)((int)g_908e + local_16 * 0x37 + 0xd) * 0x95;
            uVar22 = 0x195d;
            uVar21 = f_1337_004d((char FAR*)g_5612,
                                         DGSEG,
                                         *((undefined2 FAR*)MK_DG(iVar16 + 0x26fa)),
                                         *((undefined2 FAR*)MK_DG(iVar16 + 0x26fc)),uVar21);
            f_12c4_0039(uVar21,uVar22);
          }
          f_1322_0034(local_16);
          uVar20 = local_16;
        }
      }
    }
    if (local_1c != '\0') {
      f_12ef_0039();
    }
  }
  return;
}

