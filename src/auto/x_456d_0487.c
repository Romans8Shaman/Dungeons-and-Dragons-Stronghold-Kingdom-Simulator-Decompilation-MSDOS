#include "ghidra.h"
extern u16 FAR g_9067;
extern u16 FAR g_91df;
extern int FN f_1379_0043();


undefined1 FN x_456d_0487(undefined2 param_1,int param_2,char param_3)
{
  char *pcVar1;
  byte bVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  undefined1 local_3;
  
  iVar4 = f_1379_0043(param_1);
  local_3 = 0;
  for (uVar5 = 0; uVar5 < g_91df; uVar5 = uVar5 + 1) {
    if (((*((int FAR*)MK_DG(uVar5 * 0x12 + 4)) == param_2) && (*((uint FAR*)MK_DG(uVar5 * 0x12 + 2)) <= iVar4 + 1U)) &&
       (iVar4 - 2U <= (*((int FAR*)MK_DG(uVar5 * 0x12 + 2)) + (uint)*((byte FAR*)MK_DG(uVar5 * 0x12 + 7))) - 1)) {
      bVar2 = *((byte FAR*)MK_DG(uVar5 * 0x12 + 9));
      if ((bVar2 != 0xff) &&
         (uVar3 = *(undefined4 FAR*)((uint)bVar2 << 2), *(char FAR*)((int)uVar3 + 0x3f) == param_3)) {
        *((undefined2 FAR*)MK_DG(uVar5 * 0x12 + 0xf)) = g_9067;
        if (*((char FAR*)MK_DG(uVar5 * 0x12 + 0xb)) != '\0') {
          pcVar1 = ((char FAR*)MK_DG(uVar5 * 0x12 + 0xb));
          *pcVar1 = *pcVar1 + -1;
        }
        if (*((char FAR*)MK_DG(uVar5 * 0x12 + 0xb)) == '\0') {
          *((undefined1 FAR*)MK_DG(uVar5 * 0x12 + 0xe)) = 1;
        }
        local_3 = 1;
      }
    }
  }
  return local_3;
}

