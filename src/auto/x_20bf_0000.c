#include "ghidra.h"
extern int FN f_0000_261e();


void FN x_20bf_0000(int param_1,undefined2 param_2,int param_3,undefined2 param_4,int param_5,int param_6)
{
  while (param_6 != 0) {
    f_0000_261e(param_3,param_4,param_1,param_2,param_5);
    param_3 = param_3 + param_5;
    param_1 = param_1 + 0x140;
    param_6 = param_6 + -1;
  }
  return;
}

