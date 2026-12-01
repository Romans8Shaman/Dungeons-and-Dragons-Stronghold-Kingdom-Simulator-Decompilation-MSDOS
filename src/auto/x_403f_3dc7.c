#include "ghidra.h"
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern int FN f_136f_0039();


uint FN x_403f_3dc7(int param_1,int param_2,byte param_3)
{
  uint uVar1;
  int iVar2;
  
  if ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_3 << 2) + 0x5d) & 4) == 0) {
    uVar1 = *(uint FAR*)((int)g_8a0d + param_1 * 0x78 + param_2 * 2);
    if (uVar1 < 0xf8) {
      iVar2 = f_136f_0039(param_1,param_2);
      if (iVar2 == -1) {
        uVar1 = (uint)*(byte FAR*)((int)g_8995 + uVar1 * 9);
        if ((*(uint FAR*)(uVar1 * 0x27 + 0x121) & 0x20) == 0) {
          uVar1 = 0;
        }
        else if (*(char FAR*)(uVar1 * 0x27 + 0x131) == '\0') {
          if (*(char FAR*)((int)*(undefined4 FAR*)((uint)param_3 << 2) + 0x2f) == '\x05') {
            uVar1 = uVar1 + 0x18;
          }
          else {
            uVar1 = uVar1 + 6;
          }
        }
      }
      else {
        uVar1 = 0;
      }
    }
    else {
      uVar1 = 0;
    }
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

