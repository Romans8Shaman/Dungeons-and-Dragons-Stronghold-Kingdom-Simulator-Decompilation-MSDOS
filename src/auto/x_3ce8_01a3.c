#include "ghidra.h"
extern int FN f_1337_005c();


char FN x_3ce8_01a3(char param_1,undefined1 param_2)
{
  char cVar1;
  char local_3;
  
  local_3 = '\0';
  while( true ) {
    if (param_1 == '\0') break;
    cVar1 = f_1337_005c(param_2);
    local_3 = cVar1 + local_3 + '\x01';
    param_1 = param_1 + -1;
  }
  return local_3;
}

