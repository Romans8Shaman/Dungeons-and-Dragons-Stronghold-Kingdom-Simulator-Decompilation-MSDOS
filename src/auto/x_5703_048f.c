#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u16 FAR g_92ca;
extern u8 FAR g_92cc;
extern int FN f_1356_0034();


int FN x_5703_048f(void)
{
  byte bVar1;
  int iVar2;
  
  bVar1 = f_1356_0034();
  if (bVar1 == 0xff) {
    iVar2 = 0;
  }
  else if (*(byte FAR*)(*((int FAR*)MK_S117a((uint)bVar1 * 4)) + 0x86) < 9) {
    iVar2 = (uint)g_92cc * 0x32 + 0x32;
  }
  else {
    iVar2 = g_92ca;
  }
  return iVar2;
}

