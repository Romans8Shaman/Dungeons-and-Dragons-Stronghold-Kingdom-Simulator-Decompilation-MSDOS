#include "ghidra.h"
extern u16 FAR g_0432;
extern u16 FAR g_04de;
extern u8 FAR g_78e0;
extern u8 FAR g_78e1;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern u16 FAR g_8b8e;
extern u16 FAR g_8b90;
extern int FN f_03aa_02ec();
extern int FN f_03aa_0372();
extern int FN f_240e_00fe();
extern int FN f_240e_0225();


void FN x_240e_0256(int *param_1)
{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  
  if (g_0432 != 0) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    piVar3 = (int FAR*)param_1;
    if (piVar3[4] == -0x6000) {
      f_240e_0225();
      if (g_78e0 == '\0') {
        f_03aa_0372(g_8b8c << 1,g_8b8a,0);
      }
    }
    else {
      g_78e1 = 1;
      iVar1 = g_8b8c - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce));
      iVar2 = g_8b8a - *((int FAR*)MK_DG(g_04de * 2 + 0x4d6));
      if (iVar1 < 0) {
        iVar1 = 0;
      }
      if (iVar2 < 0) {
        iVar2 = 0;
      }
      if ((((*param_1 <= iVar1 + 0x10) && (piVar3[1] <= iVar2 + 0x10)) && (iVar1 <= piVar3[2])) &&
         ((iVar2 <= piVar3[3] && (g_78e0 != '\0')))) {
        f_240e_00fe(iVar1,iVar2,(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(piVar3)));
        f_03aa_02ec(piVar3[4],((undefined2 FAR*)&g_8b8e)[g_04de * 2],
                      ((undefined2 FAR*)&g_8b90)[g_04de * 2],iVar1,iVar2);
      }
    }
  }
  return;
}

