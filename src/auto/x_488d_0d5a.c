#include "ghidra.h"
extern char FAR g_240d[];
extern char FAR g_5739[];
extern s8 FAR g_7144;
extern u16 FAR g_898e;
extern s8 FAR g_899c;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern s8 FAR g_8ffe;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12c4_0039();
extern int FN f_12f8_0020();
extern int FN f_1322_0034();
extern int FN f_1337_004d();
extern int FN f_136f_0034();
extern int FN f_456d_3200();
extern int FN f_488d_026e();
extern int FN f_488d_1bff();


void FN x_488d_0d5a(undefined1 *param_1)
{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  
  if (g_7144 == '\0') {
    for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
      *(undefined1 FAR*)((int)g_908e + uVar5 * 0x37 + 0x19) = 0;
    }
    for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
      uVar7 = (undefined2)((ulong)g_908e >> 0x10);
      iVar4 = (int)g_908e;
      if ((*((char FAR*)MK_DG(iVar4 + uVar5 * 0x37 + 0x18)) != '\0') &&
         (*((char FAR*)MK_DG(iVar4 + uVar5 * 0x37 + 0x19)) == '\0')) {
        if ((g_899c == '\0') && (*((int FAR*)MK_DG(iVar4 + uVar5 * 0x37 + 2)) == g_899d)) {
          iVar4 = f_456d_3200(*((undefined2 FAR*)MK_DG(iVar4 + uVar5 * 0x37)));
          iVar2 = f_456d_3200(g_899f);
          if (iVar4 == iVar2) goto LAB_588d_0e45;
        }
        f_488d_026e(uVar5);
      }
LAB_588d_0e45:
      f_488d_1bff(uVar5);
    }
    g_898e = 0x20;
    uVar5 = g_9097;
    while (uVar5 = uVar5 - 1, -1 < (int)uVar5) {
      uVar7 = (undefined2)((ulong)g_908e >> 0x10);
      iVar4 = (int)g_908e;
      if (*((char FAR*)MK_DG(iVar4 + uVar5 * 0x37 + 0xe)) == '\0') {
        if ((g_899c == '\0') &&
           (cVar1 = f_136f_0034(*((undefined2 FAR*)MK_DG(iVar4 + uVar5 * 0x37)),
                                        *((undefined2 FAR*)MK_DG(iVar4 + uVar5 * 0x37 + 2))), cVar1 != '\0'))
        {
          uVar6 = (uint)g_8ffe;
          do {
            uVar6 = uVar6 - 1;
            if ((int)uVar6 < 0) break;
          } while (*((uint FAR*)MK_DG(uVar6 * 0x34 + 0x1b)) != uVar5);
          if ((int)uVar6 < 0) {
            if (*(char FAR*)((uint)*(byte FAR*)((int)g_908e + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6)
                == '\0') {
              f_12f8_0020(8,0);
            }
            else {
              f_12f8_0020(0xb,0);
            }
            f_1322_0034(uVar5);
          }
        }
        else {
          uVar7 = (undefined2)((ulong)g_908e >> 0x10);
          uVar7 = f_456d_3200(*(undefined2 FAR*)((int)g_908e + uVar5 * 0x37),
                                *(undefined2 FAR*)((int)g_908e + uVar5 * 0x37 + 2),0xa000);
          iVar4 = (uint)*(byte FAR*)((int)g_908e + uVar5 * 0x37 + 0xd) * 0x95;
          uVar3 = 0x195d;
          uVar7 = f_1337_004d((char FAR*)g_5739,
                                      DGSEG,
                                      *((undefined2 FAR*)MK_DG(iVar4 + 0x26fa)),
                                      *((undefined2 FAR*)MK_DG(iVar4 + 0x26fc)),uVar7);
          f_12c4_0039(uVar7,uVar3);
          f_1322_0034(uVar5);
        }
        *param_1 = 1;
      }
    }
  }
  return;
}

