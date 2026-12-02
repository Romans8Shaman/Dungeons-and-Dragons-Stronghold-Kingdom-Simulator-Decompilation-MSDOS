#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_909d;
extern int FN f_1356_0034();


char FN x_5703_04e5(void)
{
  int iVar1;
  int iVar2;
  byte bVar3;
  char cVar4;
  
  bVar3 = f_1356_0034();
  if (bVar3 == 0xff) {
    cVar4 = 'd';
  }
  else {
    iVar1 = (((int FAR*)MK_S117a((uint)bVar3 * 4)))[1];
    iVar2 = *((int FAR*)MK_S117a((uint)bVar3 * 4));
    if (*((byte FAR*)MK_S117a(iVar2 + 0x86)) < 9) {
      if (g_909d == '\x01') {
        if (*((byte FAR*)MK_S117a(iVar2 + 0x86)) < 5) {
          cVar4 = *((char FAR*)MK_S117a(iVar2 + 0x86)) * '\x02' + '5';
        }
        else {
          cVar4 = *((char FAR*)MK_S117a(iVar2 + 0x86)) + '9';
        }
      }
      else if (g_909d == '\x02') {
        cVar4 = *((char FAR*)MK_S117a(iVar2 + 0x86)) * '\x02' + '5';
      }
      else {
        cVar4 = *((char FAR*)MK_S117a(iVar2 + 0x86)) * '\x03' + '4';
      }
    }
    else {
      cVar4 = 'd';
    }
  }
  return cVar4;
}

