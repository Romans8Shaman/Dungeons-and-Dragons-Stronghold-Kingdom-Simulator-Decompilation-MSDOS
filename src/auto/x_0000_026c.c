#include "ghidra.h"
extern char FAR g_0251[];


bool FN x_0000_026c(int param_1)
{
  int iVar1;
  
  iRam00010266 = param_1 + -0x10;
                    
  iVar1 = (*(code FAR*)g_0251._19_2_)(0x1000);
  return iVar1 == 0;
}

