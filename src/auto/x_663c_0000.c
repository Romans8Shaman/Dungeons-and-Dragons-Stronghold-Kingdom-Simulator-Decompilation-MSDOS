#include "ghidra.h"
extern u32 FAR g_8a05;




int FN x_663c_0000(int param_1,int param_2)
{
  char cVar1;
  char cVar2;
  char cVar3;
  char cVar4;
  char cVar5;
  char cVar6;
  int iVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)g_8a05 >> 0x10);
  iVar7 = (int)g_8a05;
  cVar1 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(iVar7 + param_2 * 0x94 + param_1)));
  cVar2 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(iVar7 + param_2 * 0x94 + param_1 + 1)));
  cVar3 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(param_2 * 0x94 + iVar7 + param_1 + 0x94)));
  cVar4 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(param_2 * 0x94 + iVar7 + param_1 + 0x95)));
  cVar5 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(param_2 * 0x94 + iVar7 + param_1 + 0x128)));
  cVar6 = *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(param_2 * 0x94 + iVar7 + param_1 + 0x129)));
  if (((((cVar1 == '\0') && (cVar2 == '\0')) || ((cVar5 == '\0' && (cVar6 == '\0')))) &&
      ((cVar3 == '\0' || (cVar4 == '\0')))) ||
     (((cVar3 == '\0' && (cVar4 == '\0')) &&
      ((((cVar1 == '\0' || (cVar2 == '\0')) || (cVar5 == '\0')) || (cVar6 == '\0')))))) {
    iVar7 = (uint)(byte)(cVar6 >> 7) << 8;
  }
  else {
    iVar7 = CONCAT11(cVar6 >> 7,1);
  }
  return iVar7;
}

