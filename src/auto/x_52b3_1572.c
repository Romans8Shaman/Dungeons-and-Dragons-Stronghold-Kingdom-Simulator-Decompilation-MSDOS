#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern int FN f_1379_0043();


uint FN x_52b3_1572(int param_1)
{
  uint uVar1;
  uint uVar2;
  byte bVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)g_908e >> 0x10);
  if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x33))) & 2) == 0) {
    uVar2 = 0;
  }
  else {
    uVar1 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37))));
    uVar2 = f_1379_0043(g_899f);
    if (uVar1 == uVar2) {
      uVar5 = (undefined2)((ulong)g_908e >> 0x10);
      uVar2 = *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 2)));
      if (uVar2 == g_899d) {
        uVar1 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 4))));
        uVar2 = f_1379_0043(g_899f);
        if (uVar1 == uVar2) {
          uVar5 = (undefined2)((ulong)g_908e >> 0x10);
          iVar4 = (int)g_908e;
          uVar2 = *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + param_1 * 0x37 + 6)));
          if (uVar2 == g_899d) {
            if (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + param_1 * 0x37 + 8))) == 0) {
              bVar3 = (byte)((uint)(param_1 * 0x37) >> 8);
              if (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + param_1 * 0x37 + 10))) == 0) {
                uVar2 = CONCAT11(bVar3,1);
              }
              else {
                uVar2 = (uint)bVar3 << 8;
              }
            }
            else {
              uVar2 = param_1 * 0x37 & 0xff00;
            }
          }
          else {
            uVar2 = uVar2 & 0xff00;
          }
        }
        else {
          uVar2 = uVar2 & 0xff00;
        }
      }
      else {
        uVar2 = uVar2 & 0xff00;
      }
    }
    else {
      uVar2 = uVar2 & 0xff00;
    }
  }
  return uVar2;
}

