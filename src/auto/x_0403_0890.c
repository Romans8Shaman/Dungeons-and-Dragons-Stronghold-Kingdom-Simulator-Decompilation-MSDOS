#include "ghidra.h"
extern char FAR g_0004[];
extern u16 FAR g_0110;
extern char FAR g_240d[];
extern int __near __cdecl n_05a1();


void FN x_0403_0890(undefined2 param_1,undefined2 param_2)
{
  char NP *pcVar1;
  
  pcVar1 = DGSEG;
  if ((*(int FAR*)&g_0110 == *((int FAR*)MK_DG(0x0))) &&
     ((*(int FAR*)((char FAR*)g_0004 + 0xc) == 0 ||
      (((char FAR*)g_0004)[0x1c] == -0x33)))) {
    n_05a1();
    ((char FAR*)g_0004)[0x16] =
         ((char FAR*)g_0004)[0x16] & 0xf7;
    (*(code FAR*)*((undefined2 FAR*)MK_DG(0x86)))(0x1000,param_2,pcVar1);
  }
  return;
}

