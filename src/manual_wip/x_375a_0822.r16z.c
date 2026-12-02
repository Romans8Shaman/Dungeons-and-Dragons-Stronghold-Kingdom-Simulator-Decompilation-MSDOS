/* sks: ret=dxax near=0 args=--plant r0=0,r1=0,r2=0|1000,r3=0 */
/* r16z: resize block old to n bytes, retrying (as x_375a_075a): old == 0 -> x_375a_075a(n).
   Otherwise f_12f8_0039(0), then loop: fatal 0x13 if n == 0; f_13a6_002f(old, n) if g_61b0 else
   f_0000_19a6(old, n); on failure f_375a_12dc(n) (0 -> return 0).
   Test header: --plant old = 0 (falls to x_375a_075a) and n = 0 (fatal 0x13) or 0x1000, so those
   paths run (random values never hit them). */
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
extern volatile u8 FAR g_61b0;
extern void FAR * FN f_0000_19a6();
extern void FAR * FN f_13a6_002f();
extern void FAR * FN f_375a_075a();
extern int FN f_12f8_0039();
extern int FN f_12ce_0020();
extern u8 FN f_375a_12dc();
void FAR * FN x_375a_0822(void FAR *old, u32 n)
{
  void FAR * volatile p;
  if (or_bp6_8() == 0) return f_375a_075a(n);
  f_12f8_0039(0);
  do {
    if (or_bpa_c() == 0) f_12ce_0020(0x13);
    if (g_61b0) p = f_13a6_002f(old, n);
    else p = f_0000_19a6(old, n);
    if (p_nz() == 0 && f_375a_12dc(n) == 0) return 0;
  } while (p_nz() == 0);
  return p;
}
/* PARKED r16z: register mirror fixed the int 66h DX leak (deep 267/0 and 285/0 unplanted), but with the planted n = 0 / 0xfa0f paths: 075a default 229/2, deep 277/1; 0822 deep 250/1. In the n = 0 trials the original's trace shows no call for the fatal f_12ce_0020(0x1c) while ours does (our call target 0x320a0); needs a look at how that stub is traced. Not counted. */
