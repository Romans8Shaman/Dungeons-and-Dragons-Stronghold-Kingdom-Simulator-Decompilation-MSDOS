#include "ghidra.h"
extern char FAR g_240d[];
extern char FAR g_4fb1[];
extern int FN f_1391_0020();
extern int FN f_13ac_002f();


bool FN x_3ce8_1146(undefined4 param_1)
{
  char cVar1;
  
  f_13ac_002f((char FAR*)g_4fb1,DGSEG);
  cVar1 = f_1391_0020(0x4933,DGSEG,2,0,0,0);
  if (cVar1 != '\0') {
    *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x34))) = cVar1 + -1;
  }
  return cVar1 != '\0';
}

