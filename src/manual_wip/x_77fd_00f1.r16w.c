/* sks: ret=dxax near=0 */
/* r16t: menu loop. Copies the 0x24-byte item list at DS:0x84a8 to a local buffer, then:
   f_1356_0048(); show text k with f_77fd_0083(k); r = f_1391_0020(buf, 9, 0, 0, 0); done when
   r is 9 or 0, else k = r - 1. Returns AX=1 and the DX left by f_1391_0020 (address is taken).
   The pushed k word carries f_1356_0048's AH, as in the original. */
#include "ghidra.h"
extern u16 FN f_1356_0048();
extern u32 FN f_1391_0020();
extern void FN f_77fd_0083();
u32 FN x_77fd_00f1(void)
{
  u8 buf[0x24];
  u8 k = 0, r8;
  u32 r;
  u16 a;
  SCOPY(MK_DG(0x84a8), (void FAR*)buf, 0x24);
  for (;;) {
    a = f_1356_0048();
    f_77fd_0083((a & 0xff00) | k);
    r = f_1391_0020((u8 FAR*)buf, 9, 0, 0, 0);
    r8 = (u8)r;
    if (r8 == 9 || r8 == 0) break;
    k = r8 - 1;
  }
  return (r & 0xffff0000UL) | 1;
}
