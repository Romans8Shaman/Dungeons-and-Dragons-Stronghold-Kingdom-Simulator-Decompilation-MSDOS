/* sks: ret=dxax near=0 */
/* r16z: heap walk: segment of the block after block s (s + its size in paragraphs, word 0 of
   s:0). s = 0 gives the first block (DGROUP 0x9264); the end marker (0x9262) gives 0. A next block
   outside [0x9264, 0x9262] is reported (f_0000_2747 with DS:61c3, then the block header with
   DS:61d0, each followed by the fatal f_12a6_0057) and gives 0. DX is left as the original leaves
   it (the caller's, or the last callee's). Frame as the original's: 8 bytes of locals. */
#include "ghidra.h"
extern void FN f_0000_2747();
extern void FN f_12a6_0057();
u16 get_dx(void);
#pragma aux get_dx = value [dx] modify exact [];
#define W(o) (*(u16 FAR*)MK_DG(o))
#define SW(s,o) (*(u16 FAR*)MK_FP((s), (o)))
struct fr52 { u16 w8, w2, w0, s; };
u32 FN x_5236_0121(u16 s)
{
  volatile struct fr52 f;
  u16 n, r;
  if (s == 0) { r = W(0x9264); return ((u32)get_dx() << 16) | r; }
  n = s + SW(s, 0);
  if (n == W(0x9262)) return (u32)get_dx() << 16;
  if (n < W(0x9264) || n > W(0x9262)) {
    f_0000_2747(MK_DG(0x61c3), s, SW(s, 0), n);
    f_12a6_0057();
    f.s = s; f.w0 = SW(s, 0); f.w2 = SW(s, 2); f.w8 = SW(s, 8);
    f_0000_2747(MK_DG(0x61d0), f.s, f.w0, f.w2, f.w8);
    f_12a6_0057();
    return (u32)get_dx() << 16;
  }
  return ((u32)get_dx() << 16) | n;
}
