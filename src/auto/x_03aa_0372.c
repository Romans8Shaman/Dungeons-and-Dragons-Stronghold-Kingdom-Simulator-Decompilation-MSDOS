#include "ghidra.h"
extern u16 FAR g_04b8;
extern u16 FAR g_04de;
extern char FAR g_2240[];
extern s8 FAR g_78e0;
extern s8 FAR g_78e1;
extern s8 FAR g_78e2;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern u16 FAR g_8b8e;
extern u16 FAR g_8b90;
extern u16 FAR g_938c;
extern u16 FAR g_938e;
extern int FN f_03aa_0165();
extern int FN f_03aa_0266();
extern int FN f_03aa_02ec();


void FN x_03aa_0372(int param_1,int param_2,byte param_3)
{
  byte bVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = g_8b8c;
  iVar3 = g_8b8a;
  if ((param_3 & 2) == 0) {
    if (g_78e1 == '\0') {
      g_78e1 = 1;
      g_8b8c = param_1 >> 1;
      g_8b8a = param_2;
      if (g_8b8c < 0) {
        g_8b8c = 0;
      }
      if (0x13f < g_8b8c) {
        g_8b8c = 0x13f;
      }
      if (param_2 < 0) {
        g_8b8a = 0;
      }
      if (199 < g_8b8a) {
        g_8b8a = 199;
      }
      bVar1 = f_03aa_0165();
      if ((((g_78e0 == '\0') || (g_8b8c != iVar2)) || (g_8b8a != iVar3)) ||
         (bVar1 != g_04de)) {
        g_04b8 = 1;
        if (g_78e0 != '\0') {
          iVar2 = iVar2 - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce));
          iVar3 = iVar3 - *((int FAR*)MK_DG(g_04de * 2 + 0x4d6));
          if (iVar2 < 0) {
            iVar2 = 0;
          }
          if (iVar3 < 0) {
            iVar3 = 0;
          }
          f_03aa_02ec(0xa000,0,(char FAR*)g_2240 + 10,iVar2,iVar3);
        }
        g_04de = (uint)bVar1;
        iVar3 = g_8b8c - *((int FAR*)MK_DG(g_04de * 2 + 0x4ce));
        iVar2 = g_8b8a - *((int FAR*)MK_DG(g_04de * 2 + 0x4d6));
        if (iVar3 < 0) {
          iVar3 = 0;
        }
        if (iVar2 < 0) {
          iVar2 = 0;
        }
        f_03aa_0266(0xa000,iVar3,iVar2);
        f_03aa_02ec(0xa000,((undefined2 FAR*)&g_8b8e)[g_04de * 2],
                      ((undefined2 FAR*)&g_8b90)[g_04de * 2],iVar3,iVar2);
        g_78e0 = '\x01';
        g_78e1 = '\0';
      }
      else {
        g_78e1 = '\0';
      }
    }
  }
  else {
    g_938e = g_8b8c;
    g_938c = g_8b8a;
    g_78e2 = 1;
  }
  return;
}

