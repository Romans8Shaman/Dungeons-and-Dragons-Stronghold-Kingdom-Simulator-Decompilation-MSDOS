#include "ghidra.h"
extern char FAR g_240d[];
extern s8 FAR g_9498;
extern int FN f_0000_0c57();
extern int FN f_0000_22be();
extern int FN f_0000_2fa8();




uint FN x_0000_277e(byte param_1,int *param_2)
{
  byte *pbVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  
  g_9498 = param_1;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int FAR*)param_2;
  if (*param_2 < -1) {
    *param_2 = *param_2 + 1;
    iVar2 = piVar3[7];
    pbVar1 = ((byte FAR*)MK_DG(piVar3))[6];
    piVar3[6] = piVar3[6] + 1;
    *pbVar1 = g_9498;
    if (((piVar3[1] & 8U) == 0) || ((g_9498 != 10 && (g_9498 != 0xd))))
    goto LAB_1000_2909;
    iVar2 = f_0000_22be(piVar3,uVar4);
joined_r0x000127d7:
    if (iVar2 == 0) {
LAB_1000_2909:
      return (uint)g_9498;
    }
  }
  else {
    if (((piVar3[1] & 0x90U) == 0) && ((piVar3[1] & 2U) != 0)) {
      piVar3[1] = piVar3[1] | 0x100;
      if (piVar3[3] != 0) {
        if ((*param_2 != 0) && (iVar2 = f_0000_22be(piVar3,uVar4), iVar2 != 0)) {
          return 0xffff;
        }
        *param_2 = -piVar3[3];
        iVar2 = piVar3[7];
        pbVar1 = ((byte FAR*)MK_DG(piVar3))[6];
        piVar3[6] = piVar3[6] + 1;
        *pbVar1 = g_9498;
        if (((piVar3[1] & 8U) == 0) || ((g_9498 != 10 && (g_9498 != 0xd))))
        goto LAB_1000_2909;
        iVar2 = f_0000_22be(piVar3,uVar4);
        goto joined_r0x000127d7;
      }
      if ((*(uint FAR*)((char)piVar3[2] * 2 + -0x7848) & 0x800) != 0) {
        f_0000_0c57((int)(char)piVar3[2],0,0,2);
      }
      if (((((g_9498 != 10) || ((piVar3[1] & 0x40U) != 0)) ||
           (iVar2 = f_0000_2fa8((int)(char)piVar3[2],0x8908,(char FAR*)g_240d + 3,1)
           , iVar2 == 1)) &&
          (iVar2 = f_0000_2fa8((int)(char)piVar3[2],(undefined1 FAR*)&g_9498,
                                 (char FAR*)g_240d + 3,1), iVar2 == 1)) ||
         ((piVar3[1] & 0x200U) != 0)) goto LAB_1000_2909;
    }
    piVar3[1] = piVar3[1] | 0x10;
  }
  return 0xffff;
}

