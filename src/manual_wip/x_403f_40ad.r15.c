/* sks: ret=ax near=0 */
#include "ghidra.h"
extern char FAR s_11f2[];
#define MK_S11f2(x) ((void FAR*)(s_11f2 + (u16)(x)))
extern u16 FAR g_8a09;
extern u16 FAR g_91df;
extern int FN f_1379_0043();




uint FN x_403f_40ad(int *param_1,int *param_2,char param_3,uint param_4)
{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint local_4;
  
  local_4 = 0;
  do {
    if (g_91df <= local_4) {
      return g_91df & 0xff00;
    }
    if (*((char FAR*)MK_S11f2(local_4 * 0x12 + 9)) == param_3) {
      iVar2 = f_1379_0043(*((undefined2 FAR*)MK_S11f2(local_4 * 0x12 + 2)));
      iVar1 = *((int FAR*)MK_S11f2(local_4 * 0x12 + 4));
      uVar4 = 0;
      for (iVar3 = -2; iVar3 < 2; iVar3 = iVar3 + 1) {
        uVar4 = uVar4 | *(uint FAR*)((int)g_8a09 + iVar1 * 0x128 + (iVar2 + iVar3) * 2);
      }
      if ((param_4 & uVar4) == 0) {
        *param_1 = iVar2;
        *param_2 = iVar1;
        return CONCAT11((char)((uint)iVar1 >> 8),1);
      }
    }
    local_4 = local_4 + 1;
  } while( true );
}

