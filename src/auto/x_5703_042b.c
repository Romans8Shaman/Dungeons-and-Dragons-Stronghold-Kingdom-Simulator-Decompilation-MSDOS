#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u16 FAR g_92ca;
extern u8 FAR g_92cc;
extern int FN f_1356_0034();
extern int FN f_1356_003e();
extern int FN f_5703_004d();
extern int FN f_5703_030a();
extern int FN f_5703_048f();
extern int FN f_5703_04e5();


void FN x_5703_042b(void)
{
  byte bVar1;
  char cVar2;
  uint uVar3;
  
  f_5703_030a();
  bVar1 = f_1356_0034();
  if ((bVar1 != 0xff) && (*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar1 << 2)) + 0x86) < 9)) {
    uVar3 = f_1356_003e();
    bVar1 = f_5703_04e5();
    if (bVar1 <= uVar3) {
      uVar3 = f_5703_048f();
      if (uVar3 <= g_92ca) {
        cVar2 = f_5703_004d(1);
        if (cVar2 != '\0') {
          g_92cc = g_92cc + '\x01';
        }
      }
    }
  }
  return;
}

