#include "ghidra.h"
extern u32 FAR g_8a05;
extern u32 FAR g_8a09;




void FN x_2463_0693(void)
{
  uint *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  
  for (iVar4 = 0; iVar4 < 0x3b; iVar4 = iVar4 + 1) {
    for (iVar3 = 0; iVar3 < 0x93; iVar3 = iVar3 + 1) {
      uVar5 = (undefined2)((ulong)g_8a09 >> 0x10);
      iVar2 = (int)g_8a09;
      if ((*((uint FAR*)MK_DG(iVar2 + iVar4 * 0x128 + iVar3 * 2)) & 4) == 0) {
        if (((*((char FAR*)MK_DG(g_8a05 + iVar4 * 0x94 + iVar3)) == '\0') &&
            (*((char FAR*)MK_DG(iVar4 * 0x94 + g_8a05 + iVar3 + 0x95)) == '\0')) &&
           (*((char FAR*)MK_DG(iVar4 * 0x94 + g_8a05 + iVar3 + 0x94)) == '\0')) {
          puVar1 = ((uint FAR*)MK_DG(iVar2 + iVar4 * 0x128 + iVar3 * 2));
          *puVar1 = *puVar1 | 1;
        }
        uVar5 = (undefined2)((ulong)g_8a05 >> 0x10);
        iVar2 = (int)g_8a05;
        if (((*((char FAR*)MK_DG(iVar2 + iVar4 * 0x94 + iVar3)) == '\0') &&
            (*((char FAR*)MK_DG(iVar4 * 0x94 + iVar2 + iVar3 + 0x95)) == '\0')) &&
           (*((char FAR*)MK_DG(iVar2 + iVar4 * 0x94 + iVar3 + 1)) == '\0')) {
          puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + iVar4 * 0x128 + iVar3 * 2)));
          *puVar1 = *puVar1 | 2;
        }
      }
      else {
        if (((*((char FAR*)MK_DG(iVar4 * 0x94 + g_8a05 + iVar3 + 0x94)) == '\0') &&
            (*((char FAR*)MK_DG(g_8a05 + iVar4 * 0x94 + iVar3 + 1)) == '\0')) &&
           (*((char FAR*)MK_DG(g_8a05 + iVar4 * 0x94 + iVar3)) == '\0')) {
          puVar1 = ((uint FAR*)MK_DG(iVar2 + iVar4 * 0x128 + iVar3 * 2));
          *puVar1 = *puVar1 | 1;
        }
        if (((*((char FAR*)MK_DG(iVar4 * 0x94 + g_8a05 + iVar3 + 0x94)) == '\0') &&
            (*((char FAR*)MK_DG(g_8a05 + iVar4 * 0x94 + iVar3 + 1)) == '\0')) &&
           (*((char FAR*)MK_DG(iVar4 * 0x94 + g_8a05 + iVar3 + 0x95)) == '\0')) {
          puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + iVar4 * 0x128 + iVar3 * 2)));
          *puVar1 = *puVar1 | 2;
        }
      }
    }
  }
  return;
}

