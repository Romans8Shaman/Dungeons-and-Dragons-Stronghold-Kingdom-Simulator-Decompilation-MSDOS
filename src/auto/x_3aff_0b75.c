#include "ghidra.h"


undefined2 FN x_3aff_0b75(byte param_1)
{
  sdword sVar1;
  
  sVar1 = LDIV(1000000,(long)(int)(0x100 - (uint)param_1));
  return (int)sVar1;
}

