#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_0000_172e();
extern int FN f_0000_1842();
extern int __near __cdecl n_18bf();
extern int __near __cdecl n_193b();


undefined2 FN x_0000_19a6(undefined2 param_1,int param_2,uint param_3,uint param_4)
{
  undefined2 uVar1;
  uint uVar2;
  
  (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)g_240d + 3;
  (*(u8 FAR*)MK_FP(0x0000,0x15f6)) = param_4;
  (*(u8 FAR*)MK_FP(0x0000,0x15f8)) = param_3;
  if (param_2 == 0) {
    uVar1 = f_0000_1842(param_3,param_4);
  }
  else {
    if (param_3 == 0 && param_4 == 0) {
      f_0000_172e(param_3,param_2);
    }
    else {
      uVar2 = param_4 + (0xffec < param_3);
      if ((!CARRY2(param_4,(uint)(0xffec < param_3))) && ((uVar2 & 0xfff0) == 0)) {
        uVar2 = CONCAT11((byte)(param_3 + 0x13 >> 0xc) | (char)uVar2 * '\x10',
                         (char)(param_3 + 0x13 >> 4));
        if (*((uint FAR*)MK_DG(0x0)) < uVar2) {
          uVar1 = n_18bf();
          return uVar1;
        }
        if (uVar2 < *((uint FAR*)MK_DG(0x0))) {
          uVar1 = n_193b();
          return uVar1;
        }
        (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)((int)(char FAR*)g_240d + 3);
        return 4;
      }
    }
    uVar1 = 0;
  }
  return uVar1;
}

