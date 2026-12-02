#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u8 FAR g_4b6d;
extern u8 FAR g_4b6e;
extern u32 FAR g_908e;


int FN x_2d89_1045(int param_1)
{
  int iVar1;
  byte bVar2;
  undefined2 uVar3;
  
  iVar1 = (int)g_908e;
  uVar3 = (undefined2)((ulong)g_908e >> 0x10);
  if (g_4b6d == 0xfe) {
LAB_3d89_10c4:
    if (g_4b6e == -1) {
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar1 + param_1 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0') {
        iVar1 = 1;
      }
      else {
        iVar1 = 0;
      }
    }
    else {
      bVar2 = (byte)((uint)(param_1 * 0x37) >> 8);
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + param_1 * 0x37 + 0x1a))) == g_4b6e) {
        iVar1 = CONCAT11(bVar2,1);
      }
      else {
        iVar1 = (uint)bVar2 << 8;
      }
    }
  }
  else {
    if (*((byte FAR*)MK_S095d(g_4b6d + 0x4aee)) <= *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + param_1 * 0x37 + 0xf)))) {
      if (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + param_1 * 0x37 + 0xf))) <= *((byte FAR*)MK_S095d(g_4b6d + 0x4afa)))
      goto LAB_3d89_10c4;
    }
    iVar1 = 0;
  }
  return iVar1;
}

