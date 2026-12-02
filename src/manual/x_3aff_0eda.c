/* sks: ret=dxax near=0 */
/* r16z: allocate a 0x15-byte node of n bytes of payload: while the count DGROUP 0x90b6 is
   below 0xd93, p = normalise(huge pool base 0x90bc + old count * 0x15) (RTL LXMUL f_0000_0938 and
   huge add f_0000_0ad4, register-called, then f_12a6_0025), count++; else the fatal error
   f_12ce_0020(0x24) (p left uninitialised; frame as the original's, p at bp-4). p: +5 = n,
   +0 = 0, +1 = running offset (DS dword 0x47fe), +0x11/+9/+0x0d = 0; the offset grows by n.
   Returns p. */
#include "ghidra.h"
extern u32 __far f_0000_0938(u32 a, u32 b);
#pragma aux f_0000_0938 "_f_0000_0938" parm [dx ax] [cx bx] value [dx ax] modify [ax bx cx dx];
extern u32 __far f_0000_0ad4(void);
#pragma aux f_0000_0ad4 "_f_0000_0ad4" parm [] value [dx ax] modify [ax bx cx dx];
/* as the original: push ax; push dx; mov dx,[90be]; mov ax,[90bc]; pop cx; pop bx (DS-relative)
   -> DX:AX = pool base, CX:BX = offset, for f_0000_0ad4 right after */
void prep_ad4(u32 off);
#pragma aux prep_ad4 = 0x50 0x52 0x8b 0x16 0xbe 0x90 0xa1 0xbc 0x90 0x59 0x5b parm [dx ax] modify exact [ax bx cx dx];
extern u8 FAR * FN f_12a6_0025();
extern void FN f_12ce_0020();
#define W(o) (*(u16 FAR*)MK_DG(o))
#define D(o) (*(u32 FAR*)MK_DG(o))
u8 FAR * FN x_3aff_0eda(u32 n)
{
  u8 FAR * volatile p;
  if (W(0x90b6) < 0xd93) {
    u16 k = W(0x90b6)++;
    prep_ad4(f_0000_0938(0x15UL, (u32)k));
    p = f_12a6_0025(f_0000_0ad4());
  } else f_12ce_0020(0x24);
  *(u32 FAR*)(p + 5) = n;
  p[0] = 0;
  *(u32 FAR*)(p + 1) = D(0x47fe);
  *(u32 FAR*)(p + 0x11) = 0;
  D(0x47fe) += n;
  *(u32 FAR*)(p + 0x09) = 0;
  *(u32 FAR*)(p + 0x0d) = 0;
  return p;
}
