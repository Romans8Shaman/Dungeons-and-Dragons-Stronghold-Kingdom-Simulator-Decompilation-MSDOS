/* sks: ret=dxax near=0 args=--plant r0=fa0f|0|1000,r1=0 */
/* r16z: allocate n bytes, retrying: n == 0xfa0f returns one cached block (g_2a57, made once
   with f_0000_1842). Otherwise f_12f8_0039(0), then loop: fatal 0x1c if n == 0; allocate with
   f_13a6_0025 if g_61b0 else f_0000_1842; on failure ask f_375a_12dc(n) to free memory (0 -> give up,
   return 0). The block is passed to f_12a6_0025, whose DX:AX the original returns (no reload).
   p is passed to it as two words so Watcom loads them through AX, not DX.
   Test header: --plant n = 0xfa0f (the cached block), 0 (fatal 0x1c) or 0x1000, so those paths run
   (random 32-bit n never hit them). */
#include "ghidra.h"
/* Zero tests of the 32-bit arguments and pointers through AX only (mov ax,[bp+x]; ... or ax,[bp+x+2]), as the
   original: Watcom would use DX, and the callees' int 66h sees DX (the caller's DX here). */
u16 n_xor_fa0f(void);
#pragma aux n_xor_fa0f = 0x8b 0x46 0x06 0x35 0x0f 0xfa 0x0b 0x46 0x08 value [ax] modify exact [ax];
u16 or_bp6_8(void);
#pragma aux or_bp6_8 = 0x8b 0x46 0x06 0x0b 0x46 0x08 value [ax] modify exact [ax];
u16 p_nz(void);       /* mov ax,[bp-4]; or ax,[bp-2]: the local block pointer p */
#pragma aux p_nz = 0x8b 0x46 0xfc 0x0b 0x46 0xfe value [ax] modify exact [ax];
u16 g2a57_nz(void);   /* mov ax,[2a57]; or ax,[2a59] */
#pragma aux g2a57_nz = 0xa1 0x57 0x2a 0x0b 0x06 0x59 0x2a value [ax] modify exact [ax];
u16 or_bpa_c(void);
#pragma aux or_bpa_c = 0x8b 0x46 0x0a 0x0b 0x46 0x0c value [ax] modify exact [ax];
extern void FAR * volatile __near g_2a57;
extern volatile u8 FAR g_61b0;
extern void FAR * FN f_0000_1842();
extern void FAR * FN f_13a6_0025();
extern int FN f_12f8_0039();
extern int FN f_12ce_0020();
extern u8 FN f_375a_12dc();
extern void FAR * FN f_12a6_0025();   /* registers the block; its DX:AX is what the original returns */
void FAR * FN x_375a_075a(u32 n)
{
  void FAR * volatile p;
  if (n_xor_fa0f() == 0) {
    if (g2a57_nz() == 0) g_2a57 = f_0000_1842(n);
    return g_2a57;
  }
  f_12f8_0039(0);
  do {
    if (or_bp6_8() == 0) f_12ce_0020(0x1c);
    if (g_61b0) p = f_13a6_0025(n);
    else p = f_0000_1842(n);
    if (p_nz() == 0 && f_375a_12dc(n) == 0) return 0;
  } while (p_nz() == 0);
  return f_12a6_0025(((volatile u16 *)&p)[0], ((volatile u16 *)&p)[1]);
}
/* PARKED r16z: register mirror fixed the int 66h DX leak (deep 267/0 and 285/0 unplanted), but with the planted n = 0 / 0xfa0f paths: 075a default 229/2, deep 277/1; 0822 deep 250/1. In the n = 0 trials the original's trace shows no call for the fatal f_12ce_0020(0x1c) while ours does (our call target 0x320a0); needs a look at how that stub is traced. Not counted. */
/* r16z (2nd look, 8 min): a plain run of the original with n = 0 does call the fatal
   stub (trace: 0x3afbf(0), 0x320a0(28), then its int 21h output), so the stub is traced fine.
   In the DIFF trial the original's trace goes 0x3afbf -> nested 0x4887c(0,0) -> malloc 0x11842(0,0)
   without the fatal call, i.e. with the random globals f_12f8_0039 (or its nested 0x4887c) changes
   what the original sees after it returns (stack write?). Not resolved; still parked. */
