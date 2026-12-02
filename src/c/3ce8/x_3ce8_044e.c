/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_90e6;


uint FN x_3ce8_044e(void)
{
  byte bVar1;
  int iVar2;
  uint uVar3;
  
  uVar3 = 0;
  bVar1 = 0;
  for (iVar2 = 0; iVar2 < (int)(uint)g_90e6; iVar2 = iVar2 + 1) {
    if ((*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar2 * 4)) + 0x3d) != '\0') &&
       (*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar2 * 4)) + 0x3f) == '\0')) {
      uVar3 = uVar3 + *(byte FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar2 * 4)) + 0x84);
      bVar1 = bVar1 + 1;
    }
  }
  if (bVar1 != 0) {
    uVar3 = uVar3 / bVar1;
  }
  return uVar3;
}

