#include "ghidra.h"
extern char FAR g_23fc[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


char * FN x_38b6_1022(undefined2 param_1,int param_2)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  
  iVar1 = f_1379_0043(param_1);
  uVar3 = 0;
  while( true ) {
    if (g_9097 <= uVar3) {
      return (char FAR*)g_23fc + 4;
    }
    iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37))));
    if ((iVar2 == iVar1) && (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 2))) == param_2)) break;
    uVar3 = uVar3 + 1;
  }
  return (char FAR*)CONCAT11((char)(uVar3 * 0x37 >> 8),1);
}

