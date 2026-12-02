/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;     /* far array of 0x37-byte records */
extern volatile u16 FAR g_9097;          /* record count */
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_136f_0034();

/* Sums w*h*h (bytes 0xe, 0xf of each active record) into two long totals:
   records whose kind (byte 0xd) has its 0x26d6 flag set go to *param_2, others to *param_1. */
void FN x_2f6d_277b(long FAR *param_1,long FAR *param_2)
{
  uint i;
  char flag;

  *param_2 = 0;
  *param_1 = 0;
  for (i = 0; i < g_9097; i++) {
    if ((char)f_136f_0034(*(u16 FAR*)(g_908e + i * 0x37), *(u16 FAR*)(g_908e + i * 0x37 + 2)) == 0)
      continue;
    flag = *((char FAR*)MK_S095d((uint)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6));
    if (flag != 0)
      *param_2 += (int)((int)g_908e[i * 0x37 + 0xe] * (int)g_908e[i * 0x37 + 0xf] * (int)g_908e[i * 0x37 + 0xf]);
    else
      *param_1 += (int)((int)g_908e[i * 0x37 + 0xe] * (int)g_908e[i * 0x37 + 0xf] * (int)g_908e[i * 0x37 + 0xf]);
  }
}
