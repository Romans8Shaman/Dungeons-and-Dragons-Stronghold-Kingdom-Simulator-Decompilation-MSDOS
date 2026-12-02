/* sks: ret=void near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_90de;
extern u8 FAR g_90e6;


void FN x_3ce8_0000(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < 5; iVar1 = iVar1 + 1) {
    ((undefined1 FAR*)&g_90de)[iVar1] = 0xff;
  }
  for (iVar1 = 0; iVar1 < (int)(uint)g_90e6; iVar1 = iVar1 + 1) {
    if ((*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar1 * 4)) + 0x3d) != '\0') &&
       (*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar1 * 4)) + 0x89) != -1)) {
      ((undefined1 FAR*)&g_90de)[*(byte FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a(iVar1 * 4)) + 0x89)] =
           (char)iVar1;
    }
  }
  return;
}

