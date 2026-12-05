/* sks: ret=dxax near=0 */
/* r16z: move a loaded record r into a new 0x15-byte pool node. By the kind r[0]: 1: size =
   dword r+1 + 9; 2: dword r+6 + 0xe; 3: word r+5 + 0xd; 4: dword r+0xc + 0x14; 5: size left
   uninitialised (as the original); 0: return r; other: fatal f_12ce_0020(0x18), return r.
   Node as x_3aff_0eda: while DGROUP 0x90b6 < 0xd93, q = f_12a6_0025(huge 0x90bc + count * 0x15)
   (RTL f_0000_0938 / f_0000_0ad4), count++; else f_12ce_0020(0x24) (q uninitialised). q: +5 =
   size, +0 = 0, +1 = DS dword 0x47fe, +0x11 = 0, 0x47fe += size, +9 = 0, +0xd = 0. If DGROUP
   0x438: f_0000_2747(&g_4855, r[0], size) and f_12a6_0057(). f_3aff_0721(g_90b4, r, size);
   f_1337_0070(r) (free); return q. Locals in the original's frame layout. */
#include "ghidra.h"
extern u32 __far f_0000_0938(u32 a, u32 b);
#pragma aux f_0000_0938 "_f_0000_0938" parm [dx ax] [cx bx] value [dx ax] modify [ax bx cx dx];
extern u32 __far f_0000_0ad4(void);
#pragma aux f_0000_0ad4 "_f_0000_0ad4" parm [] value [dx ax] modify [ax bx cx dx];
void prep_ad4(u32 off);
#pragma aux prep_ad4 = 0x50 0x52 0x8b 0x16 0xbe 0x90 0xa1 0xbc 0x90 0x59 0x5b parm [dx ax] modify exact [ax bx cx dx];
extern u8 FAR * FN f_12a6_0025();
extern void FN f_12ce_0020();
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_3aff_0721();
extern int FN f_1337_0070();
extern volatile u8 FAR g_0438;
extern char __near g_4855[];
#define W(o) (*(u16 FAR*)MK_DG(o))
#define D(o) (*(u32 FAR*)MK_DG(o))
u8 FAR * FN x_3aff_09ce(u8 FAR * volatile r)
{
  volatile struct { u32 size; u8 FAR *q; } L;
  switch (r[0]) {
  case 0: return r;
  case 1: L.size = *(u32 FAR*)(r + 1) + 9; break;
  case 2: L.size = *(u32 FAR*)(r + 6) + 0xe; break;
  case 3: L.size = (u16)(*(u16 FAR*)(r + 5) + 0xd); break;
  case 4: L.size = *(u32 FAR*)(r + 0xc) + 0x14; break;
  case 5: break;
  default: f_12ce_0020(0x18); return r;
  }
  if (W(0x90b6) < 0xd93) {
    u16 k = W(0x90b6)++;
    prep_ad4(f_0000_0938(0x15UL, (u32)k));
    L.q = f_12a6_0025(f_0000_0ad4());
  } else f_12ce_0020(0x24);
  *(u32 FAR*)(L.q + 5) = L.size;
  L.q[0] = 0;
  *(u32 FAR*)(L.q + 1) = D(0x47fe);
  *(u32 FAR*)(L.q + 0x11) = 0;
  D(0x47fe) += L.size;
  *(u32 FAR*)(L.q + 0x09) = 0;
  *(u32 FAR*)(L.q + 0x0d) = 0;
  if (g_0438 != 0) {
    f_0000_2747((char FAR*)g_4855, (u16)r[0], L.size);
    f_12a6_0057();
  }
  f_3aff_0721(W(0x90b4), r, L.size);
  f_1337_0070(r);
  return L.q;
}
