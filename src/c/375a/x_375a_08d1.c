/* sks: ret=dxax near=0 */
/* r16x: allocate n bytes, retrying: f_12f8_0039(0); error 0x1c (f_12ce_0020) if n == 0; then
   allocate with f_13a6_002a(n) when DGROUP 0x61b0 is set, else f_0000_1842(n) (RTL farmalloc); when
   that fails, f_375a_1196() tries to free memory: retry if it returns nonzero, else return NULL.
   r16y: the pointer lives on the stack, not in SI/DI (the callees' DOS/BIOS calls see the caller's DI). */
#include "ghidra.h"
extern void FN f_12f8_0039(), f_12ce_0020();
extern void FAR * FN f_13a6_002a();
extern void FAR * FN f_0000_1842();
extern u8 FN f_375a_1196();
void FAR * FN x_375a_08d1(u32 n)
{
  volatile u32 p;   /* on the stack as in the original (bp-4): SI/DI stay the caller's */
  f_12f8_0039(0);
  if (n == 0) f_12ce_0020(0x1c);
  for (;;) {
    if (*(u8 FAR*)MK_DG(0x61b0)) p = (u32)f_13a6_002a(n);
    else p = (u32)f_0000_1842(n);
    if (p == 0 && f_375a_1196() == 0) return 0;
    if (p != 0) return (void FAR*)p;
  }
}
