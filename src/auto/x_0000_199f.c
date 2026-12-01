#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_0000_172e();
extern int FN f_0000_1842();
extern int __near __cdecl n_18bf();
extern int __near __cdecl n_193b();


undefined2 FN x_0000_199f(undefined2 param_1,int param_2,uint param_3)
{
  uint uVar1;
  undefined2 uVar2;
  
  (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)g_240d + 3;
  (*(u8 FAR*)MK_FP(0x0000,0x15f6)) = 0;
  (*(u8 FAR*)MK_FP(0x0000,0x15f8)) = param_3;
  if (param_2 == 0) {
    uVar2 = f_0000_1842(param_3,0);
  }
  else if (param_3 == 0) {
    f_0000_172e(0,param_2);
    uVar2 = 0;
  }
  else {
    uVar1 = CONCAT11((byte)(param_3 + 0x13 >> 0xc) | (0xffec < param_3) << 4,
                     (char)(param_3 + 0x13 >> 4));
    if (*((uint FAR*)MK_DG(0x0)) < uVar1) {
      uVar2 = n_18bf();
    }
    else if (uVar1 < *((uint FAR*)MK_DG(0x0))) {
      uVar2 = n_193b();
    }
    else {
      uVar2 = 4;
    }
  }
  return uVar2;
}

