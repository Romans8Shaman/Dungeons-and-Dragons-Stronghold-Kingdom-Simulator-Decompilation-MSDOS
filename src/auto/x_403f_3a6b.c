#include "ghidra.h"
extern char FAR g_23fc[];
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern u16 FAR g_91df;
extern int FN f_403f_0000();


char * FN x_403f_3a6b(uint param_1,int param_2)
{
  byte bVar1;
  char cVar2;
  char NP *pcVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  cVar2 = f_403f_0000(param_1,param_2);
  if (cVar2 == '\0') {
    pcVar3 = ((char FAR*)MK_DG(0x0));
  }
  else {
    uVar9 = (undefined2)((ulong)g_8a0d >> 0x10);
    iVar7 = (int)g_8a0d;
    iVar4 = *((int FAR*)MK_DG(iVar7 + param_1 * 0x78 + param_2 * 2)) * 9;
    uVar10 = (undefined2)((ulong)g_8995 >> 0x10);
    iVar8 = (int)g_8995;
    bVar1 = *((byte FAR*)MK_DG(iVar8 + iVar4));
    uVar5 = CONCAT11((char)((uint)iVar4 >> 8),bVar1);
    if ((bVar1 == 0) || (uVar5 = (uint)bVar1 * 0x27, (*((uint FAR*)MK_DG(uVar5 + 0x121)) & 0x1000) != 0)) {
      if ((int)param_1 < 4) {
        pcVar3 = ((char FAR*)MK_DG(uVar5 & 0xff00));
      }
      else {
        uVar5 = (uint)*(byte FAR*)(iVar8 + *((int FAR*)MK_DG(param_1 * 0x78 + iVar7 + param_2 * 2 + -0x78)) * 9)
                * 0x27;
        if (*((byte FAR*)MK_DG(uVar5 + 0x11b)) < 2) {
          uVar5 = (uint)*(byte FAR*)(iVar8 + *((int FAR*)MK_DG(param_1 * 0x78 + iVar7 + param_2 * 2 + -0xf0)) * 9
                                 ) * 0x27;
          if (*((byte FAR*)MK_DG(uVar5 + 0x11b)) < 3) {
            uVar5 = (uint)*(byte FAR*)(iVar8 + *((int FAR*)MK_DG(param_1 * 0x78 + iVar7 + param_2 * 2 + -0x168))
                                            * 9) * 0x27;
            if (*((byte FAR*)MK_DG(uVar5 + 0x11b)) < 4) {
              for (uVar5 = 0; uVar5 < g_91df; uVar5 = uVar5 + 1) {
                if (((*((int FAR*)MK_DG(uVar5 * 0x12 + 4)) == param_2) &&
                    (*((uint FAR*)MK_DG(uVar5 * 0x12 + 2)) <= param_1)) &&
                   (uVar6 = *((int FAR*)MK_DG(uVar5 * 0x12 + 2)) +
                            (uint)*(byte FAR*)((uint)*((byte FAR*)MK_DG(uVar5 * 0x12 + 8)) * 0x27 + 0x11b),
                   param_1 < uVar6)) {
                  return ((char FAR*)MK_DG(uVar6 & 0xff00));
                }
              }
              pcVar3 = (char FAR*)g_23fc + 5;
            }
            else {
              pcVar3 = ((char FAR*)MK_DG(uVar5 & 0xff00));
            }
          }
          else {
            pcVar3 = ((char FAR*)MK_DG(uVar5 & 0xff00));
          }
        }
        else {
          pcVar3 = ((char FAR*)MK_DG(uVar5 & 0xff00));
        }
      }
    }
    else {
      pcVar3 = ((char FAR*)MK_DG(uVar5 & 0xff00));
    }
  }
  return pcVar3;
}

