/* sks: ret=al near=0 */
/* Play/show the frames of an animation/file record p1 (header read with f_1337_0039, magic word
   at buf+4 must be 0xaf11 else fatal error 0x47): allocate a 0xfa0f-byte buffer (f_1337_0043,
   pointer kept in DGROUP 0x8ff9/0x8ffb), then repeatedly draw a frame (f_5e8c_013a) and poll
   for input until Esc (0x11b -> 2), Enter (0x1c0d -> 1), f_12de_003e input or DGROUP flag
   0x8baf (1, or 2 if 0x8baf), waiting at least byte-arg timer ticks (f_1315_0034 on the
   *g_015b timestamp) between frames, for (buf word at +6)-1 frames. Finally DGROUP word
   0x430 = 0xa000, the buffer is freed (f_1337_0070) and the result byte returned.
   Register mirror: the last key in SI and the frame counter in DI, as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR * FAR g_015b;
extern int FN f_1337_0039();
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void set_ax(u16 v);
#pragma aux set_ax = parm [ax] modify exact [];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
extern int FN f_12ce_0020();
extern u32 FN f_1337_0043();
extern int FN f_5e8c_013a(u16, u16, u16, void FAR*);
extern int FN f_12de_0034();
extern u8 FN f_12a6_0061();
extern u16 FN f_12bb_007a();
extern int FN f_12de_003e();
extern u32 FN f_1315_0034(u32);
extern int FN f_1337_0070();
#define W(o) (*(volatile u16 FAR*)MK_DG(o))
#define B(o) (*(volatile u8 FAR*)MK_DG(o))
u8 FN x_5e8c_01a9(volatile u16 p1, volatile u16 p2, volatile u16 p3, volatile u8 p4)
{
  /* frame layout identical to the original's: buf at bp-0x86, flag at bp-5, pair at bp-4 */
  volatile struct { u8 buf[0x80]; u8 pad; u8 flag; u16 lo; u16 hi; } L;
  rm_save_sidi();
  /* manual pushes so the callee sees AX = buf offset and DX = 0, as in the original */
  push_w(0); push_w(0x80); push_w(get_ss()); push_w((u16)(void __near*)L.buf); push_w(p1);
  rm_set_dx(0);
  set_ax((u16)(void __near*)L.buf);
  f_1337_0039();
  drop10();
  if (*(volatile u16 __near*)(L.buf + 4) != 0xaf11) f_12ce_0020(0x47);
  { u32 bb = f_1337_0043(0xfa0fUL); L.lo = (u16)bb; L.hi = (u16)(bb >> 16); }
  W(0x8ff9) = L.lo;
  W(0x8ffb) = L.hi;
  f_5e8c_013a(p2, p3, p1, (void FAR*)(((u32)W(0x8ffb) << 16) | W(0x8ff9)));
  f_12de_0034();
  L.hi = g_015b[1]; L.lo = g_015b[0];
  L.flag = 0;
  rm_set_di(0);
  goto cond;
body:
  for (;;) {
    if (f_12a6_0061() != 0) {
      rm_set_si(f_12bb_007a());
      if (rm_get_si() == 0x11b) L.flag = 2;
      if (rm_get_si() == 0x1c0d) L.flag = 1;
    }
    if (f_12de_003e() != 0 || B(0x8baf) != 0) {
      L.flag = 1;
      if (B(0x8baf) != 0) L.flag = 2;
    }
    if (L.flag != 0) break;
    if (f_1315_0034(((u32)L.hi << 16) | L.lo) >= (u32)p4) {
      L.hi = g_015b[1]; L.lo = g_015b[0];
      break;
    }
  }
  if (L.flag != 0) goto done;
  f_5e8c_013a(p2, p3, p1, (void FAR*)(((u32)W(0x8ffb) << 16) | W(0x8ff9)));
  rm_set_di(rm_get_di() + 1);
cond:
  if ((u16)(*(volatile u16 __near*)(L.buf + 6) - 1) > rm_get_di()) goto body;
done:
  W(0x430) = 0xa000;
  f_1337_0070((void FAR*)(((u32)W(0x8ffb) << 16) | W(0x8ff9)));
  { u8 r = L.flag; rm_rest_sidi(); return r; }
}
