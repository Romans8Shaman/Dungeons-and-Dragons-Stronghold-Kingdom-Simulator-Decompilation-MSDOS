#include "ghidra.h"
extern u16 FAR g_8a09;




bool FN x_663c_0708(int param_1,int param_2)
{
  return (*((uint FAR*)MK_DG(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x128)) & 3) == 3;
}

