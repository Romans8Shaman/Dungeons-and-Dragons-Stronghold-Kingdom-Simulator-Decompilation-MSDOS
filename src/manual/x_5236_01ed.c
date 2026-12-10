/* sks: ret=dxax near=0 */
/* r11: hand-fixed. Paragraph-block allocator: walks blocks (f_5236_0121), takes the
   first free block (word 2 == 0) big enough for (n+0x13)>>4 paragraphs, splits off the rest
   (f_5236_01b9) and returns seg:0004. The r7 g2c C was wrong (found by the DOSBox demo test). */
#include "ghidra.h"
extern u16 FAR g_9266;
extern int FN f_5236_0121();
extern int FN f_5236_01b9();

u32 FN x_5236_01ed(u16 lo, u16 hi)
{
  u16 paras, seg, sz, ns;
  paras = (u16)LXRSH(((u32)hi << 16 | lo) + 0x13, 4);
  seg = 0;
  for (;;) {
    seg = f_5236_0121(seg);
    if (seg == 0) return 0;
    if (seg >= g_9266) return 0;
    if (*(u16 FAR*)MK_FP(seg, 2) != 0) continue;
    sz = *(u16 FAR*)MK_FP(seg, 0);
    if (paras > sz) continue;
    *(u16 FAR*)MK_FP(seg, 0) = paras;
    *(u16 FAR*)MK_FP(seg, 2) = *(u16 FAR*)MK_FP(seg, 8);
    if (paras < sz) {
      ns = seg + paras;
      *(u16 FAR*)MK_FP(ns, 0) = sz - paras;
      *(u16 FAR*)MK_FP(ns, 2) = 0;
      *(u16 FAR*)MK_FP(ns, 8) = seg;
      f_5236_01b9(ns);
    }
    return (u32)seg << 16 | 4;
  }
}
