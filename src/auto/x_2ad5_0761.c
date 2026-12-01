#include "ghidra.h"
extern int FN f_0000_26d7();
extern int FN f_12cb_0025();


void FN x_2ad5_0761(uint param_1,int param_2,int param_3)
{
  if ((param_1 & 0xf) == 0) {
    f_12cb_0025(param_1,param_2);
  }
  else {
    f_0000_26d7(param_1 & 0xfff0,param_2 + 1,param_1,param_2,param_3 + -0xf);
    f_12cb_0025(param_1 & 0xfff0,param_2 + 1);
  }
  return;
}

