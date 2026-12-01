#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern char FAR g_240d[];
extern char FAR g_61d0[];
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_5236_0121();


void FN x_5236_05aa(void)
{
  int iVar1;
  
  iVar1 = 0;
  while( true ) {
    iVar1 = f_5236_0121(iVar1);
    if (iVar1 == 0) break;
    if (*(int FAR*)&g_0002 == 0) {
      f_0000_2747((char FAR*)g_61d0 + 9,
                    DGSEG,iVar1,*((undefined2 FAR*)MK_DG(0x0)),0,
                    *(undefined2 FAR*)((char FAR*)g_0004 + 4));
      f_12a6_0057();
    }
  }
  return;
}

