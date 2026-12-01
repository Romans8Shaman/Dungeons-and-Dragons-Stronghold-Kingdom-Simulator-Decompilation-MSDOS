#include "ghidra.h"
extern u16 FAR g_90b4;
extern int FN f_12ce_0020();
extern int FN f_3aff_0721();
extern int FN f_3aff_0eda();


void FN x_3aff_0f95(undefined2 param_1,undefined2 param_2,int param_3,int param_4)
{
  if (param_3 == 0 && param_4 == 0) {
    f_12ce_0020(0x58);
  }
  f_3aff_0721(g_90b4,param_1,param_2,param_3,param_4);
  f_3aff_0eda(param_3,param_4);
  return;
}

