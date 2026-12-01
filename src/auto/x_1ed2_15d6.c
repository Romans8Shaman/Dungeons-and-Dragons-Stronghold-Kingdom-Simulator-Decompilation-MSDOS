#include "ghidra.h"
extern s8 FAR g_0438;
extern char FAR g_23fc[];
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a09;
extern s8 FAR g_90e4;
extern s8 FAR g_90e5;




char * FN x_1ed2_15d6(void)
{
  char *pcVar1;
  int iVar2;
  
  if (g_0438 == '\0') {
    if (g_90e5 == '\0') {
      pcVar1 = ((char FAR*)MK_DG(0x1));
    }
    else if ((g_90e5 == '\x01') && (g_90e4 != '\0')) {
      pcVar1 = (char FAR*)g_23fc + 5;
    }
    else {
      pcVar1 = (char FAR*)g_240d + 3;
      for (iVar2 = 0; iVar2 < 3; iVar2 = iVar2 + 1) {
        pcVar1 = (char FAR*)((g_899f + iVar2) * 2);
        if ((*(uint FAR*)(pcVar1 + (int)g_8a09 + g_899d * 0x128 + -4) & 8) != 0) {
          return (char FAR*)CONCAT11((char)((uint)pcVar1 >> 8),1);
        }
      }
      pcVar1 = (char FAR*)((uint)pcVar1 & 0xff00);
    }
  }
  else {
    pcVar1 = (char FAR*)g_23fc + 5;
  }
  return pcVar1;
}

