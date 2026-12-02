/* sks: ret=dxax near=0 */
/* r16z: allocate n bytes, retrying: n == 0xfa0f returns one cached block (g_2a57, made once
   with f_0000_1842). Otherwise f_12f8_0039(0), then loop: fatal 0x1c if n == 0; allocate with
   f_13a6_0025 if g_61b0 else f_0000_1842; on failure ask f_375a_12dc(n) to free memory (0 -> give up,
   return 0). The block is passed to f_12a6_0025, whose DX:AX the original returns (no reload). */
#include "ghidra.h"
extern void FAR * volatile __near g_2a57;
extern volatile u8 FAR g_61b0;
extern void FAR * FN f_0000_1842();
extern void FAR * FN f_13a6_0025();
extern int FN f_12f8_0039();
extern int FN f_12ce_0020();
extern u8 FN f_375a_12dc();
extern void FAR * FN f_12a6_0025();   /* registers the block; its DX:AX is what the original returns */
void FAR * FN x_375a_075a(volatile u32 n)
{
  void FAR * volatile p;
  if (n == 0xfa0f) {
    if (g_2a57 == 0) g_2a57 = f_0000_1842(n);
    return g_2a57;
  }
  f_12f8_0039(0);
  do {
    if (n == 0) f_12ce_0020(0x1c);
    if (g_61b0) p = f_13a6_0025(n);
    else p = f_0000_1842(n);
    if (p == 0 && f_375a_12dc(n) == 0) return 0;
  } while (p == 0);
  return f_12a6_0025(p);
}
