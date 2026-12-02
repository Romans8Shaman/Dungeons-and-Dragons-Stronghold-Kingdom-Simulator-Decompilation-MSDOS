#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern char FAR g_20ff[];
extern u8 FAR g_90e6;


char * FN x_5703_0000(void)
{
  int iVar1;
  
  iVar1 = 0;
  while( true ) {
    if ((int)(uint)g_90e6 <= iVar1) {
      return ((char FAR*)MK_S117a(0x1));
    }
    if ((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a(iVar1 * 4)) + 0x3d) != '\0') &&
       (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a(iVar1 * 4)) + 0x3f) != '\0')) break;
    iVar1 = iVar1 + 1;
  }
  return (char FAR*)g_20ff + 1;
}

