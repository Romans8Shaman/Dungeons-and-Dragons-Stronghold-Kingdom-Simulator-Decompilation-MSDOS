#include "ghidra.h"


void FN x_2f6d_2252(byte param_1,byte *param_2,char *param_3,char *param_4)
{
  int iVar1;
  
  *param_2 = (byte)(((0x1c - *((char FAR*)MK_DG(param_1 + 0x907d))) * 100) / 0x1c);
  iVar1 = (int)*((char FAR*)MK_DG(param_1 + 0x907d)) << 1;
  if (iVar1 == 0) {
    *param_4 = '\0';
    *param_3 = '\0';
  }
  else {
    *param_4 = (char)((int)((100 - (uint)*param_2) *
                           ((int)*((char FAR*)MK_DG(param_1 + 0x9078)) + iVar1 / 2 + -0x1c)) / iVar1);
    *param_3 = ('d' - *param_2) - *param_4;
  }
  return;
}

