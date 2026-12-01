#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_23fc[];
extern s8 FAR g_899c;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern s8 FAR g_8ffe;
extern int FN f_456d_3200();


char * FN x_488d_1eeb(undefined2 param_1,uint param_2,char param_3)
{
  uint uVar1;
  uint uVar2;
  char NP *pcVar3;
  int iVar4;
  
  if (g_899c == '\0') {
    uVar2 = g_899d;
    if (g_899d == param_2) {
      uVar1 = f_456d_3200(param_1);
      uVar2 = f_456d_3200(g_899f);
      if (uVar1 == uVar2) {
        iVar4 = 0;
        while( true ) {
          if ((int)(uint)g_8ffe <= iVar4) {
            return ((char FAR*)MK_S0726(0x0));
          }
          if (((*((uint FAR*)MK_S0726(iVar4 * 0x34 + 0x2b)) & 0xae4) == 0) &&
             (*((char FAR*)MK_S0726(iVar4 * 0x34 + 0x2f)) == param_3)) break;
          iVar4 = iVar4 + 1;
        }
        return (char FAR*)CONCAT11((char)((uint)(iVar4 * 0x34) >> 8),1);
      }
    }
    pcVar3 = ((char FAR*)MK_S0726(uVar2 & 0xff00));
  }
  else {
    pcVar3 = (char FAR*)g_23fc + 4;
  }
  return pcVar3;
}

