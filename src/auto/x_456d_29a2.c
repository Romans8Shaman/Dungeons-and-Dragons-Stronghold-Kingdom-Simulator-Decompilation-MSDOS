#include "ghidra.h"
extern char FAR g_21e5[];
extern char FAR g_240d[];
extern char FAR g_564d[];
extern u16 FAR g_8a09;
extern u16 FAR g_91df;
extern int FN f_0000_26d7();
extern int FN f_12c4_003e();
extern int FN f_1379_002f();
extern int FN f_1379_0043();
extern int FN f_456d_0000();
extern int FN f_456d_05db();




void FN x_456d_29a2(int param_1)
{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  int iVar4;
  undefined4 uVar5;
  char cVar6;
  int iVar7;
  uint uVar8;
  byte local_b;
  
  bVar2 = *((byte FAR*)MK_DG(param_1 * 0x12 + 9));
  if (*(char FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x3f) == '\0') {
    iVar7 = f_1379_0043(*((undefined2 FAR*)MK_DG(param_1 * 0x12 + 2)));
    iVar4 = *((int FAR*)MK_DG(param_1 * 0x12 + 4));
    bVar3 = *(byte FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x3f);
    uVar8 = 0;
    for (local_b = 0; local_b < 4; local_b = local_b + 1) {
      uVar8 = uVar8 | *(uint FAR*)((int)g_8a09 + iVar4 * 0x128 + (iVar7 + (uint)local_b) * 2 +
                               -4) & 0x3000;
    }
    if ((((*((byte FAR*)MK_DG(param_1 * 0x12 + 0xd)) & 3) == 1) &&
        (uVar8 == 0x1000 << ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)bVar2 << 2) + 0x3f) ^ 1) & 0x1f))
        ) && (uVar5 = *(undefined4 FAR*)((uint)bVar2 << 2),
             cVar6 = f_1379_002f(iVar7,iVar4,
                                         CONCAT11((char)(((uint)bVar2 << 2) >> 8),
                                                  *(undefined1 FAR*)((int)uVar5 + 0x3f))),
             cVar6 == '\0')) {
      cVar6 = f_456d_05db(iVar7,iVar4);
      if (cVar6 != '\0') {
        f_12c4_003e((char FAR*)g_564d,
                            DGSEG);
      }
      if (param_1 + 1U < g_91df) {
        f_0000_26d7(param_1 * 0x12,(char FAR*)g_21e5 + 0xd,param_1 * 0x12 + 0x12
                      ,(char FAR*)g_21e5 + 0xd,
                      ((g_91df - param_1) + -1) * 0x12);
      }
      g_91df = g_91df - 1;
      f_456d_0000();
    }
    else if (((*((byte FAR*)MK_DG(param_1 * 0x12 + 0xd)) & 1) == 0) &&
            ((0x1000 << (bVar3 & 0x1f) & uVar8) != 0)) {
      pbVar1 = ((byte FAR*)MK_DG(param_1 * 0x12 + 0xd));
      *pbVar1 = *pbVar1 | 1;
    }
  }
  return;
}

