/* sks: ret=dxax near=0 */
/* r16z: show screen page n on the VGA segment 0xa000: when DGROUP byte 0x78e1 is 0, the
   mouse/cursor object at DGROUP 0x44a is hidden first (f_12de_0020) and shown again at the end
   (f_12de_0025). DGROUP 0x430 = 0xa000; when n is the current page (DGROUP byte 0x8980) its saved
   byte 0x9082[page] is restored first (f_12bb_0043(b, 0xa000)); then f_12bb_0048(n, 0xa000).
   Address taken: DX:AX is the last callee's DX:AX, as in the original. */
#include "ghidra.h"
extern u32 FN f_12de_0020();
extern u32 FN f_12de_0025();
extern u32 FN f_12bb_0043();
extern u32 FN f_12bb_0048();
#define B(o) (*(u8 FAR*)MK_DG(o))
u16 get_si(void);
#pragma aux get_si = value [si] modify exact [];
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
void set_dx(u16 v);
#pragma aux set_dx = parm [dx] modify exact [];
struct fr1b { u8 pad; u8 flag; };   /* flag at bp-1 */
/* the original keeps n in SI, which the mouse driver (int 33h in the callees) sees */
void set_si(u16 v);
#pragma aux set_si = parm [si] modify exact [];
u32 FN x_59bd_1be0(u16 n)
{
  volatile struct fr1b f;
  set_si(n);
  if (B(0x78e1) == 0) { f_12de_0020(MK_DG(0x44a)); f.flag = 1; } else f.flag = 0;
  *(u16 FAR*)MK_DG(0x430) = 0xa000;
  if (B(0x8980) == get_si()) {
    push_w(0xa000);
    push_w(B(0x9082 + B(0x8980)));
    set_dx(DGSEG);              /* the original's DX here (callees may leave it) */
    f_12bb_0043();
    pop_4();
  }
  if (!f.flag) return f_12bb_0048(get_si(), 0xa000);
  f_12bb_0048(get_si(), 0xa000);
  return f_12de_0025(MK_DG(0x44a));
}
