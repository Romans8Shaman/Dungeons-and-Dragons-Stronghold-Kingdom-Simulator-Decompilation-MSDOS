/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FN f_1337_005c();

u16 FN x_566f_05c3(u8 n)
{
  u8 FAR * FAR *tbl = (u8 FAR * FAR *)MK_DG(0x6601);
  u8 FAR *p;
  u16 off;
  p = tbl[n];
  off = (u8)f_1337_005c((u16)*p);
  p = tbl[n];                                  /* re-read after the call, as the original */
  off += (u16)(u32)p;
  return (off & 0xff00) | *(u8 FAR*)MK_FP((u16)((u32)p >> 16), off + 1);
}
