#include "ghidra.h"


void FN x_0000_032f(int param_1,undefined2 param_2,uint param_3,int param_4,uint param_5,int param_6)
{
  bool bVar1;
  
  (*(u8 FAR*)MK_FP(0x0000,0x02bd)) = (*(u8 FAR*)MK_FP(0x0000,0x02b7));
  (*(u8 FAR*)MK_FP(0x0000,0x02bf)) = param_3;
  (*(u8 FAR*)MK_FP(0x0000,0x02c1)) = param_4;
  (*(u8 FAR*)MK_FP(0x0000,0x02c3)) = 0;
  (*(u8 FAR*)MK_FP(0x0000,0x02c5)) = param_1;
  (*(u8 FAR*)MK_FP(0x0000,0x02c7)) = param_2;
  if ((param_5 & 1) != 0) {
    (*(u8 FAR*)MK_FP(0x0000,0x02b9)) = 2;
    (*(u8 FAR*)MK_FP(0x0000,0x02bb)) = 0;
    (*(*(u8 FAR*)MK_FP(0x0000,0x02b1)))(0x1000);
    bVar1 = 0xfffe < (*(u8 FAR*)MK_FP(0x0000,0x02bf));
    (*(u8 FAR*)MK_FP(0x0000,0x02bf)) = (*(u8 FAR*)MK_FP(0x0000,0x02bf)) + 1;
    (*(u8 FAR*)MK_FP(0x0000,0x02c1)) = (*(u8 FAR*)MK_FP(0x0000,0x02c1)) + (uint)bVar1;
    (*(u8 FAR*)MK_FP(0x0000,0x02c5)) = (*(u8 FAR*)MK_FP(0x0000,0x02c5)) + 1;
    bVar1 = param_5 == 0;
    param_5 = param_5 - 1;
    param_6 = param_6 - (uint)bVar1;
    if ((param_6 == 0) && (param_5 == 0)) {
      return;
    }
  }
  (*(u8 FAR*)MK_FP(0x0000,0x02b9)) = param_5;
  (*(u8 FAR*)MK_FP(0x0000,0x02bb)) = param_6;
  (*(*(u8 FAR*)MK_FP(0x0000,0x02b1)))(0x1000);
  return;
}

