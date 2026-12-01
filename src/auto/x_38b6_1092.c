#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern s8 FAR g_90e5;
extern s8 FAR g_90e6;
extern int FN f_12bb_002f();
extern int FN f_12ef_002a();
extern int FN f_1379_0043();


uint FN x_38b6_1092(void)
{
  char cVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  char NP *pcVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  undefined2 uVar9;
  uint local_4;
  
  cVar1 = f_12bb_002f();
  if (cVar1 == '\0') {
    uVar8 = 0;
  }
  else {
    for (uVar8 = 0; uVar8 < g_9097; uVar8 = uVar8 + 1) {
      uVar9 = (undefined2)((ulong)g_908e >> 0x10);
      if (*(char FAR*)((uint)*(byte FAR*)((int)g_908e + uVar8 * 0x37 + 0xd) * 0x95 + 0x26d6) !=
          '\0') {
        iVar2 = f_1379_0043(*(undefined2 FAR*)((int)g_908e + uVar8 * 0x37));
        iVar3 = f_1379_0043(g_899f);
        if ((iVar2 == iVar3) &&
           (uVar4 = *(uint FAR*)((int)g_908e + uVar8 * 0x37 + 2), uVar4 == g_899d)) {
          return uVar4 & 0xff00;
        }
      }
    }
    for (iVar2 = 0; iVar2 < (int)(uint)g_90e6; iVar2 = iVar2 + 1) {
      if (((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x3d) != '\0') &&
          (*(int FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x39) == g_899f)) &&
         (uVar8 = *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x3b), uVar8 == g_899d)) {
        return uVar8 & 0xff00;
      }
    }
    cVar1 = f_12ef_002a(g_899f + -1,g_899d);
    if ((cVar1 == '\0') || (cVar1 = f_12ef_002a(g_899f,g_899d), cVar1 == '\0')
       ) {
      uVar8 = 0;
    }
    else if ((g_90e5 == 1) &&
            ((cVar1 = f_12ef_002a(g_899f + -2,g_899d), cVar1 == '\0' ||
             (cVar1 = f_12ef_002a(g_899f + 1,g_899d), cVar1 == '\0')))) {
      uVar8 = 0;
    }
    else {
      pcVar5 = DGSEG;
      if (1 < g_90e5) {
        local_4 = 0xffff;
        for (iVar2 = 0; pcVar5 = (char FAR*)(uint)g_90e6, iVar2 < (int)pcVar5; iVar2 = iVar2 + 1
            ) {
          if (((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x3d) != '\0') &&
              (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x3f) == '\0')) &&
             (uVar8 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x39) - g_899f,
             uVar6 = (int)uVar8 >> 0xf,
             uVar4 = *(int FAR*)((int)*((undefined4 FAR*)MK_DG(iVar2 * 4)) + 0x3b) - g_899d,
             uVar7 = (int)uVar4 >> 0xf,
             uVar8 = ((uVar8 ^ uVar6) - uVar6) + ((uVar4 ^ uVar7) - uVar7), uVar8 < local_4)) {
            local_4 = uVar8;
          }
        }
        if (0x1e < local_4) {
          return 0;
        }
      }
      uVar8 = CONCAT11((char)((uint)pcVar5 >> 8),1);
    }
  }
  return uVar8;
}

