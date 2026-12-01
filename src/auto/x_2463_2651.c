#include "ghidra.h"
extern u32 FAR g_8a05;
extern u32 FAR g_8a09;




void FN x_2463_2651(int param_1,int param_2)
{
  uint *puVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)g_8a09 >> 0x10);
  iVar2 = (int)g_8a09;
  if ((*((uint FAR*)MK_DG(iVar2 + param_2 * 0x128 + param_1 * 2)) & 4) == 0) {
    if (((*((char FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1)) == '\0') &&
        (*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x95)) == '\0')) &&
       (*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x94)) == '\0')) {
      puVar1 = ((uint FAR*)MK_DG(iVar2 + param_2 * 0x128 + param_1 * 2));
      *puVar1 = *puVar1 | 1;
    }
    uVar3 = (undefined2)((ulong)g_8a05 >> 0x10);
    iVar2 = (int)g_8a05;
    if (((*((char FAR*)MK_DG(iVar2 + param_2 * 0x94 + param_1)) == '\0') &&
        (*((char FAR*)MK_DG(param_2 * 0x94 + iVar2 + param_1 + 0x95)) == '\0')) &&
       (*((char FAR*)MK_DG(iVar2 + param_2 * 0x94 + param_1 + 1)) == '\0')) {
      puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2)));
      *puVar1 = *puVar1 | 2;
    }
  }
  else {
    if (((*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x94)) == '\0') &&
        (*((char FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1 + 1)) == '\0')) &&
       (*((char FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1)) == '\0')) {
      puVar1 = ((uint FAR*)MK_DG(iVar2 + param_2 * 0x128 + param_1 * 2));
      *puVar1 = *puVar1 | 1;
    }
    if (((*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x94)) == '\0') &&
        (*((char FAR*)MK_DG(g_8a05 + param_2 * 0x94 + param_1 + 1)) == '\0')) &&
       (*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x95)) == '\0')) {
      puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2)));
      *puVar1 = *puVar1 | 2;
    }
  }
  return;
}

