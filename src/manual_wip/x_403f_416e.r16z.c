/* sks: ret=al near=0 */
/* Hand port (2026-12-09 continuation) of x_403f_416e (403f:416e, 1032 B):
   search around (*px, *py) for a usable cell. x0 = *px and y0 = *py are
   held in SI/DI for the whole search, as in the original. t is the byte at
   offset 0x3f of the far pointer table117a[b1*4]; mask = 0x1000 << t.
   First the start cell is validated (f_403f_3c93, f_403f_40ad; either
   failing returns 0). Then for j = 1..0x93, i = 0..j, dy,dx in {-1,+1},
   two candidate cells are tried per step: (x0 + dy*i - (dy<0), y0 + dx*j)
   and (x0 + dy*j - (dy<0), y0 + dx*i) -- note the extra -1 on x when
   dy < 0. A candidate inside x in [4, 0x90), y in (0, 0x3b) goes through
   the check chain (see body()); a hit returns 0 or 1 depending on the
   check. If nothing hits, table117a[b1]'s byte at +0x5d gains bit 2
   (unless flags & 1), the px/py cells are restored and 0 is returned.
   Register state: SI = x0 and DI = y0 at every callee entry in the
   original; the pins are re-declared with truthful modify lists so
   Watcom saves/restores the caller's SI/DI itself (x_375a_008f lesson). */
#include "ghidra.h"
#include "regmirror.h"
#pragma aux rm_set_si = 0x8b 0xf0 parm [ax] modify exact [si];
#pragma aux rm_set_di = 0x8b 0xf8 parm [ax] modify exact [di];
extern char FAR s_117a[];
#define TBLPTR(b) (*(char FAR* FAR*)(s_117a + (u16)((b) * 4)))
extern u32 FN f_403f_3c93();
extern uint FN f_403f_40ad();
extern u16 FN f_403f_3d25();
extern u8 FN f_403f_3f3b();
extern u8 FN f_403f_3f8d();
extern int FN f_403f_3a6b();
extern int FN f_403f_3dc7();

/* The check chain run for each in-range candidate (the px/py cells
   already hold it). A hit returns from the function directly.
   EXACT3 selects the original's first-body test (flags == 3) vs
   the second body's ((flags & 3) == 3). A macro, not a helper
   function: the harness linker cannot resolve static helpers. */
#define CHAIN(EXACT3) do { \
  rm_set_si(x0); rm_set_di(y0); \
  if ((u8)f_403f_3c93((int)*px, (int)*py, b1, mask) != 0) return 0; \
  if (t != 0) { \
    rm_set_si(x0); rm_set_di(y0); \
    if (f_403f_3d25((int)*px, (int)*py) != 0) return 1; \
  } \
  if (EXACT3 ? (flags == 3) : ((flags & 3) == 3)) { \
    rm_set_si(x0); rm_set_di(y0); \
    if (f_403f_3f3b((int)*px, (int)*py, mask) != 0) { \
      rm_set_si(x0); rm_set_di(y0); \
      if (f_403f_3f8d(t, (int)x0, (int)y0, (int)*px, (int)*py) != 0) return 0; \
    } \
  } \
  if (!(flags & 1) && b2 == 0) { \
    rm_set_si(x0); rm_set_di(y0); \
    if ((u8)f_403f_3a6b((int)*px, (int)*py) != 0) { \
      rm_set_si(x0); rm_set_di(y0); \
      if (f_403f_3f8d(t, (int)x0, (int)y0, (int)*px, (int)*py) != 0) return 1; \
    } \
  } \
  if (!(flags & 2)) { \
    rm_set_si(x0); rm_set_di(y0); \
    if (f_403f_3dc7((int)*px, (int)*py, (int)b1) != 0) { \
      rm_set_si(x0); rm_set_di(y0); \
      if (f_403f_3f8d(t, (int)x0, (int)y0, (int)*px, (int)*py) != 0) return 1; \
    } \
  } \
} while (0)

u8 FN x_403f_416e(u16 FAR *px, u16 FAR *py, u8 b1, u8 flags, u8 b2)
{
  volatile u16 x0, y0, mask;
  volatile u8 t;
  volatile int j, i;
  volatile signed char dy, dx;
  x0 = *px; y0 = *py;
  t = *(u8 FAR*)(TBLPTR(b1) + 0x3f);
  mask = (u16)(0x1000 << (t & 0x1f));
  rm_set_si(x0); rm_set_di(y0);
  if ((u8)f_403f_3c93((int)x0, (int)y0, b1, mask) != 0) return 0;
  rm_set_si(x0); rm_set_di(y0);
  if ((u8)f_403f_40ad(px, py, (char)b1, mask) != 0) return 0;
  for (j = 1; j < 0x94; j++) {
    for (i = 0; i <= j; i++) {
      for (dy = -1; dy <= 1; dy += 2) {
        for (dx = -1; dx <= 1; dx += 2) {
          *px = (u16)(x0 + (int)dy * i);
          if (dy < 0) *px = (u16)(*px - 1);
          *py = (u16)(y0 + (int)dx * j);
          if (*px >= 4 && *px < 0x90 && *py > 0 && *py < 0x3b) CHAIN(1);
          *px = (u16)(x0 + (int)dy * j);
          if (dy < 0) *px = (u16)(*px - 1);
          *py = (u16)(y0 + (int)dx * i);
          if (*px >= 4 && *px < 0x90 && *py > 0 && *py < 0x3b) CHAIN(0);
        }
      }
    }
  }
  if (!(flags & 1)) {
    *(u8 FAR*)(TBLPTR(b1) + 0x5d) |= 2;
  }
  *px = x0; *py = y0;
  return 0;
}
