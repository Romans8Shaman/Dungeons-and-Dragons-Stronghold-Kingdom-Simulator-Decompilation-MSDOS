/* sks: ret=dxax near=0 */
/* r16w: percentage-style value for side k (byte): v = f_2f6d_0451(k), stored in g_9014; if v != 0
   the result is (DGROUP byte 0x9082[k] * 0x50) / v (signed long divide), capped at 0x50; else 0.
   Returns AL; the address is taken, so AH/DX are reproduced: AH = high byte of the uncapped
   quotient's low word, DX = its high word (0 path: AH = 0, DX = f_2f6d_0451's DX). */
#include "ghidra.h"
extern u16 FAR g_9014;
extern u32 FN f_2f6d_0451();
u32 FN x_2f6d_21ef(int kk)
{
  u8 k = (u8)kk;
  u32 r = f_2f6d_0451(k);
  u16 v = (u16)r, x, y;
  s32 q;
  g_9014 = v;
  if (g_9014 == 0) return r & 0xffff0000UL;
  q = (s32)((u32)*(u8 FAR*)MK_DG(0x9082 + k) * 0x50UL) / (s32)(u32)g_9014;
  x = (u16)q;
  y = x > 0x50 ? 0x50 : x;
  return ((u32)q & 0xffff0000UL) | (x & 0xff00) | (u8)y;
}
