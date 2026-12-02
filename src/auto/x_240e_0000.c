#include "ghidra.h"
extern u16 FAR g_0432;
extern u16 FAR g_04b8;
extern u16 FAR g_04de;
extern char FAR g_2240[];
extern u8 FAR g_78e0;
extern u8 FAR g_78e1;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern int FN f_03aa_02ec();


void FN x_240e_0000(int *param_1)
{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  
  if (g_0432 != 0) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    piVar3 = (int FAR*)param_1;
    if ((((piVar3[4] == -0x6000) &&
         (g_78e1 = 1,
         *param_1 <=
         (g_8b8c + *((int FAR*)MK_DG(g_04de * 2 + 0x4be))) - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce))
         )) && (piVar3[1] <=
                (g_8b8a + *((int FAR*)MK_DG(g_04de * 2 + 0x4c6))) -
                *((int FAR*)MK_DG(g_04de * 2 + 0x4d6)))) &&
       (((g_8b8c - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce)) <= piVar3[2] &&
         (g_8b8a - *((int FAR*)MK_DG(g_04de * 2 + 0x4d6)) <= piVar3[3])) &&
        (g_04b8 = 0, g_78e0 != '\0')))) {
      iVar1 = g_8b8c - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce));
      iVar2 = g_8b8a - *((int FAR*)MK_DG(g_04de * 2 + 0x4d6));
      if (iVar1 < 0) {
        iVar1 = 0;
      }
      if (iVar2 < 0) {
        iVar2 = 0;
      }
      f_03aa_02ec(0xa000,0,(char FAR*)g_2240 + 10,iVar1,iVar2);
      g_78e0 = '\0';
    }
  }
  return;
}

