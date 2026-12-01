#include "ghidra.h"
extern int FN f_0000_0e30();
extern int FN f_0000_2d31();


char * FN x_3247_1c79(char *param_1,undefined2 param_2,undefined2 param_3)
{
  char cVar1;
  
  f_0000_2d31((char FAR*)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2,param_3);
  cVar1 = f_0000_0e30((int)*param_1);
  *param_1 = cVar1;
  return (char FAR*)param_1;
}

