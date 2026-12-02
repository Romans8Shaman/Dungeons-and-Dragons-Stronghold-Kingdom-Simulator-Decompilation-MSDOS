/* sks: ret=dxax near=0 args=--plant d90b6=0-d92 */
/* r16z: as x_3aff_0eda (allocate a 0x15-byte node from the pool, same RTL calls), then
   f_3aff_0721(g_90b4, name, n) and f_1337_0070(name): take the next record (index g_90b6++,
   fatal f_12ce_0020(0x24) at 0xd93, local left unset then, as the original), p = normalise(pool
   base + index*0x15); p+5 = n, p[0] = 0, p+1 = running offset (DS dword 0x47fe), +0x11/+9/+0x0d
   = 0; the offset grows by n. Returns p.
   The DS words are read DS-relative (no ES load), so the callees get ES = the record's segment
   as from the original.
   Test header: --plant g_90b6 = 0..0xd92, so the pool path runs. */
#include "ghidra.h"
void dx_nlo(void);   /* mov dx,[bp+0ah]: DX = low word of n, as the original leaves it */
#pragma aux dx_nlo = 0x8b 0x56 0x0a modify exact [dx];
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
extern int FN f_3aff_0721();
extern int FN f_1337_0070();
extern volatile u32 __near g_47fe;
extern u16 __near g_90b4;
#define W(o) (*(u16 FAR*)MK_DG(o))
#define D(o) (*(u32 FAR*)MK_DG(o))
u8 FAR * FN x_3aff_08ee(char FAR * name, u32 n)
{
  u8 FAR * volatile p;
  if (W(0x90b6) < 0xd93) {
    u16 k = W(0x90b6)++;
    prep_ad4(f_0000_0938(0x15UL, (u32)k));
    p = f_12a6_0025(f_0000_0ad4());
  } else f_12ce_0020(0x24);
  *(u32 FAR*)(p + 5) = n;
  p[0] = 0;
  *(u32 FAR*)(p + 1) = g_47fe;
  *(u32 FAR*)(p + 0x11) = 0;
  g_47fe += n;
  *(u32 FAR*)(p + 0x09) = 0;
  *(u32 FAR*)(p + 0x0d) = 0;
  f_3aff_0721((dx_nlo(), g_90b4), name, n);
  f_1337_0070(name);
  return p;
}

/* PARKED r16z (new draft, box): twin of the counted x_3aff_0eda plus two calls. DX and ES
   at the callees now as the original (DS-relative globals, DX = low word of n): default 316/0/84,
   deep 291/1/108 - one trial where the original crashes (invalid instruction at 5000:0012) and
   ours runs out of budget; possibly a stack write through the random pool pointer. Next: try the
   deep run with --stk-filter (90% guard). */
