#include "ghidra.h"
extern int FN f_12ff_004d();
extern int FN f_1356_0057();


void FN x_59bd_0aa7(byte param_1,undefined1 param_2)
{
  byte bVar1;
  
  bVar1 = f_12ff_004d(param_2);
  if (bVar1 + 1 < param_1 + 0xf) {
    if (bVar1 + 1 < param_1 + 10) {
      f_1356_0057(2,6);
    }
    else {
      f_1356_0057(3,6);
    }
  }
  else {
    f_1356_0057(4,6);
  }
  return;
}

