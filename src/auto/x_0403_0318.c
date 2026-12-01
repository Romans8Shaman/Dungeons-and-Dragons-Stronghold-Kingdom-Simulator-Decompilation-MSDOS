#include "ghidra.h"
extern char FAR g_0004[];
extern u16 FAR g_0120;
extern u16 FAR g_0122;
extern u16 FAR g_0124;
extern u16 FAR g_0126;
extern u16 FAR g_012c;
extern char FAR g_240d[];
extern int __near __cdecl n_03e5();
extern int __near __cdecl n_041e();
extern int __near __cdecl n_0690();


void __near __cdecl x_0403_0318(void)
{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  bool bVar6;
  char NP *pcVar7;
  
  uVar1 = g_0126;
  g_012c = g_0122;
  iVar3 = g_0122;
  iVar5 = g_0122;
  g_0120 = g_0124;
  while ((iVar4 = iVar3,
         iVar3 = *(int FAR*)((char FAR*)g_0004 + 0xe), iVar3 != 0 &&
         (uVar2 = (int)(CONCAT22((*(int FAR*)((char FAR*)g_0004 + 2)
                                 - *(int FAR*)((char FAR*)g_0004 + 2
                                           )) -
                                 (uint)(*(uint FAR*)g_0004 <
                                       *(uint FAR*)g_0004),
                                 *(uint FAR*)g_0004 -
                                 *(uint FAR*)g_0004) / 0x10) +
                  g_0120, uVar2 <= uVar1))) {
    *(uint FAR*)((char FAR*)g_0004 + 0xc) = g_0120;
    *(int FAR*)((char FAR*)g_0004 + 0x18) = iVar3;
    iVar5 = iVar4;
    g_0120 = uVar2;
  }
  ((char FAR*)g_0004 + 0x18)[0] = '\0';
  ((char FAR*)g_0004 + 0x18)[1] = '\0';
  if (g_0120 != g_0124) {
    bVar6 = false;
    n_03e5();
    if (!bVar6) {
      pcVar7 = DGSEG;
      iVar3 = g_012c;
      do {
        if (*(int FAR*)((char FAR*)g_0004 + 6) != 0) {
          n_041e(pcVar7);
        }
        if (*(int FAR*)((char FAR*)g_0004 + 8) != 0) {
          n_0690();
        }
        *(int FAR*)((char FAR*)g_0004 + 10) = iVar3;
        (*(code FAR*)*((undefined2 FAR*)MK_DG(0x86)))(0x1000);
        iVar3 = *(int FAR*)((char FAR*)g_0004 + 0x18);
      } while (iVar3 != 0);
    }
  }
  return;
}

