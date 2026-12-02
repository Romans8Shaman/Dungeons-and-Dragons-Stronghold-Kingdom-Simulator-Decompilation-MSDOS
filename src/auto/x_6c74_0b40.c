#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_1356_0034();


int FN x_6c74_0b40(void)
{
  byte bVar1;
  int iVar2;
  
  bVar1 = f_1356_0034();
  if (bVar1 == 0xff) {
    iVar2 = 0;
  }
  else if (*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar1 << 2)) + 0x86) < 5) {
    iVar2 = 0x14;
  }
  else {
    iVar2 = (uint)*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar1 << 2)) + 0x86) * 4 + 0x14;
  }
  return iVar2;
}

