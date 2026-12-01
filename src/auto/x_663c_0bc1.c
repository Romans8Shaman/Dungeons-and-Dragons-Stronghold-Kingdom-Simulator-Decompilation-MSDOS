#include "ghidra.h"
extern int FN f_1356_0034();


uint FN x_663c_0bc1(void)
{
  undefined4 uVar1;
  uint uVar2;
  undefined4 NP *puVar3;
  
  uVar2 = f_1356_0034();
  if ((byte)uVar2 == 0xff) {
    uVar2 = uVar2 & 0xff00;
  }
  else {
    puVar3 = (undefined4 FAR*)((uVar2 & 0xff) << 2);
    uVar1 = *puVar3;
    if (*((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x86))) < 4) {
      uVar2 = CONCAT11((char)((uint)puVar3 >> 8),4);
    }
    else {
      uVar1 = *(undefined4 FAR*)((uVar2 & 0xff) << 2);
      if (*((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x86))) < 9) {
        puVar3 = (undefined4 FAR*)((uVar2 & 0xff) << 2);
        uVar1 = *puVar3;
        uVar2 = CONCAT11((char)((uint)puVar3 >> 8),*((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x86))) + '\x01');
      }
      else {
        uVar2 = (uint)(byte)((byte)uVar2 >> 6) << 8;
      }
    }
  }
  return uVar2;
}

