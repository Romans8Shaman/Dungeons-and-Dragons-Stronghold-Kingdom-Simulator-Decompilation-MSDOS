#include "ghidra.h"
extern int FN f_0000_06f8();


void FN x_0000_0730(undefined2 param_1,undefined2 param_2)
{
  int iVar1;
  
  (*(u8 FAR*)MK_FP(0x0000,0x06f3)) = (byte)param_1 ^ 0x55;
  (*(u8 FAR*)MK_FP(0x0000,0x06f4)) = param_1._1_1_ ^ 0x55;
  (*(u8 FAR*)MK_FP(0x0000,0x06f5)) = (byte)param_2 ^ 0x55;
  (*(u8 FAR*)MK_FP(0x0000,0x06f6)) = param_2._1_1_ ^ 0x55;
  (*(u8 FAR*)MK_FP(0x0000,0x06f2)) = 0;
  (*(u8 FAR*)MK_FP(0x0000,0x06f7)) = 0;
  iVar1 = 200;
  do {
    f_0000_06f8();
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  return;
}

