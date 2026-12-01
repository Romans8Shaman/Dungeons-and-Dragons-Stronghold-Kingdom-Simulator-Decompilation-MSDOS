#include "ghidra.h"
extern s8 FAR g_648e;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern s8 FAR g_8ffe;
extern u32 FAR g_908e;
extern s8 FAR g_9096;
extern int FN f_0000_09c4();
extern int FN f_0000_0ce1();
extern int FN f_12f8_002f();
extern int FN f_12f8_0048();
extern int FN f_1315_007f();
extern int FN f_1337_005c();


void FN x_3247_16a5(int param_1,byte param_2,char param_3)
{
  byte bVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  
  if (param_3 != -1) {
    g_648e = 1;
    iVar6 = (int)g_908e + param_1 * 0x37;
    uVar3 = (undefined2)((ulong)g_908e >> 0x10);
    *((undefined1 FAR*)MK_DG(iVar6 + 0xc)) = 0xff;
    *((byte FAR*)MK_DG(iVar6 + 0xd)) = param_2;
    *((undefined1 FAR*)MK_DG(iVar6 + 0xf)) = *(undefined1 FAR*)((uint)param_2 * 0x95 + 0x2719);
    *((undefined2 FAR*)MK_DG(iVar6 + 0x12)) = 0;
    *((undefined2 FAR*)MK_DG(iVar6 + 0x10)) = 100;
    *((undefined2 FAR*)MK_DG(iVar6 + 0x14)) = 0;
    *((undefined2 FAR*)MK_DG(iVar6 + 0x16)) = 0;
    *((char FAR*)MK_DG(iVar6 + 0x1a)) = param_3;
    *((undefined1 FAR*)MK_DG(iVar6 + 0x31)) = *(undefined1 FAR*)((uint)param_2 * 0x95 + 0x2711);
    *((undefined1 FAR*)MK_DG(iVar6 + 0x32)) = *(undefined1 FAR*)((uint)param_2 * 0x95 + 0x2711);
    iVar5 = f_0000_0ce1(0x8000,0);
    iVar5 = f_0000_09c4(0x1000,iVar5 << 1,(iVar5 >> 0xf) << 1 | (uint)(iVar5 < 0));
    if (iVar5 == 0) {
      *((uint FAR*)MK_DG(iVar6 + 0x16)) = *((uint FAR*)MK_DG(iVar6 + 0x16)) | 1;
    }
    f_1315_007f();
    if (g_9096 != '\0') {
      uVar8 = (undefined2)((ulong)g_908e >> 0x10);
      iVar5 = (int)g_908e;
      if (((g_899f - 2U <= *((uint FAR*)MK_DG(iVar5 + param_1 * 0x37))) &&
          (*((uint FAR*)MK_DG(iVar5 + param_1 * 0x37)) <= g_899f + 1U)) &&
         (*((int FAR*)MK_DG(iVar5 + param_1 * 0x37 + 2)) == g_899d)) {
        for (iVar5 = 0; iVar5 < (int)(uint)g_8ffe; iVar5 = iVar5 + 1) {
          if (*((int FAR*)MK_DG(iVar5 * 0x34 + 0x1b)) == param_1) {
            *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0xc)) = 0xff;
            bVar1 = *((byte FAR*)MK_DG(iVar6 + 0xd));
            *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x1f)) = 0x195d;
            *((int FAR*)MK_DG(iVar5 * 0x34 + 0x1d)) = (uint)bVar1 * 0x95 + 0x26d6;
            *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x21)) = *((undefined1 FAR*)MK_DG(iVar6 + 0x31));
            *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x22)) = *((undefined1 FAR*)MK_DG(iVar6 + 0x32));
            bVar10 = (*((uint FAR*)MK_DG(iVar6 + 0x16)) & 1) != 0;
            if (*((byte FAR*)MK_DG(iVar6 + 0xf)) < 10) {
              if (*((byte FAR*)MK_DG(iVar6 + 0xf)) < 4) {
                uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x1d));
                uVar9 = (undefined2)((ulong)uVar2 >> 0x10);
                iVar7 = (int)uVar2 + (uint)bVar10 * 0xc;
                uVar8 = *((undefined2 FAR*)MK_DG(iVar7 + 3));
                *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x15)) = *((undefined2 FAR*)MK_DG(iVar7 + 5));
                *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x13)) = uVar8;
              }
              else {
                uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x1d));
                uVar9 = (undefined2)((ulong)uVar2 >> 0x10);
                iVar7 = (int)uVar2 + (uint)bVar10 * 0xc;
                uVar8 = *((undefined2 FAR*)MK_DG(iVar7 + 7));
                *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x15)) = *((undefined2 FAR*)MK_DG(iVar7 + 9));
                *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x13)) = uVar8;
              }
            }
            else {
              uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x1d));
              uVar9 = (undefined2)((ulong)uVar2 >> 0x10);
              iVar7 = (int)uVar2 + (uint)bVar10 * 0xc;
              uVar8 = *((undefined2 FAR*)MK_DG(iVar7 + 0xb));
              *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x15)) = *((undefined2 FAR*)MK_DG(iVar7 + 0xd));
              *((undefined2 FAR*)MK_DG(iVar5 * 0x34 + 0x13)) = uVar8;
            }
            *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0xe)) = 0xff;
            *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x2f)) =
                 *(undefined1 FAR*)*((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x1d));
            uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x13));
            uVar8 = (undefined2)((ulong)uVar2 >> 0x10);
            iVar7 = (int)uVar2;
            if ((*((int FAR*)MK_DG(iVar7 + 0x68)) == 0 && *((int FAR*)MK_DG(iVar7 + 0x6a)) == 0) ||
               (uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x13)),
               uVar8 = (undefined2)((ulong)uVar2 >> 0x10), iVar7 = (int)uVar2,
               *((int FAR*)MK_DG(iVar7 + 0x58)) == 0 && *((int FAR*)MK_DG(iVar7 + 0x5a)) == 0)) {
              uVar2 = *((undefined4 FAR*)MK_DG(iVar5 * 0x34 + 0x13));
              uVar8 = (undefined2)((ulong)uVar2 >> 0x10);
              iVar7 = (int)uVar2;
              if (*((int FAR*)MK_DG(iVar7 + 0x68)) == 0 && *((int FAR*)MK_DG(iVar7 + 0x6a)) == 0) {
                *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x11)) = 0;
              }
              else {
                *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x11)) = 1;
              }
            }
            else {
              uVar4 = f_1337_005c(2);
              *((undefined1 FAR*)MK_DG(iVar5 * 0x34 + 0x11)) = uVar4;
            }
            uVar8 = f_12f8_0048(iVar5 * 0x34,0x1726);
            f_12f8_002f(0x1b,0,uVar8);
          }
        }
      }
    }
  }
  return;
}

