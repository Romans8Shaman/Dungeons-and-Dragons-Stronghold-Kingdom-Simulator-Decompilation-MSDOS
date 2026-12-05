/* sks: ret=al near=0 */
/* r16z: apply a stat cap from object r's type record p = *(r + 0x17). If f_4d16_1eb7(p, k):
   f_13d5_0066(a, r) and 0. Else for every unit i < g_8ffe of the 0x34-byte table s_0726 with
   word +0x1b equal to r's: cap +0x22 at p[0x32], and +0x21 at +0x22. Then
   f_12f8_002f(0x1c, 0, f_12f8_0048(r)) and 1. i in SI as in the original; the k argument word
   carries the original's AH (high byte of p's segment). */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern volatile u8 FAR g_8ffe;
extern u8 FN f_4d16_1eb7();
extern int FN f_13d5_0066();
extern int FN f_12f8_0048();
extern int FN f_12f8_002f();
u16 mul34(u16 i);
#pragma aux mul34 = 0x6b 0xc0 0x34 parm [ax] value [ax] modify exact [ax];
u8 rd8(u8 FAR *q);
#pragma aux rd8 = 0x26 0x8a 0x07 parm [es bx] value [al] modify exact [al];
void wr8(u8 FAR *q, u8 v);
#pragma aux wr8 = 0x26 0x88 0x07 parm [es bx] [al] modify exact [];
#define UP(i, o) ((u8 FAR*)(s_0726 + mul34(i) + (o)))
#define UW(i, o) (*(u16 FAR*)(s_0726 + mul34(i) + (o)))
u8 FN x_4d16_1fe1(void FAR * volatile a, u8 FAR * volatile r, volatile u8 k)
{
  volatile struct { u8 FAR *p; } L;
  rm_save_si();
  L.p = *(u8 FAR* FAR*)(r + 0x17);
  if (f_4d16_1eb7(L.p, ((u16)((u32)(void FAR*)L.p >> 16) & 0xff00) | k) != 0) {
    f_13d5_0066(a, r);
    rm_rest_si();
    return 0;
  }
  for (rm_set_si(0); (int)rm_get_si() < (int)(u16)g_8ffe; rm_set_si(rm_get_si() + 1)) {
    if (UW(rm_get_si(), 0x1b) != *(u16 FAR*)(r + 0x1b)) continue;
    if (rd8(UP(rm_get_si(), 0x22)) > rd8(L.p + 0x32)) wr8(UP(rm_get_si(), 0x22), rd8(L.p + 0x32));
    if (rd8(UP(rm_get_si(), 0x21)) > rd8(UP(rm_get_si(), 0x22))) wr8(UP(rm_get_si(), 0x21), rd8(UP(rm_get_si(), 0x22)));
  }
  f_12f8_002f(0x1c, 0, f_12f8_0048(r));
  rm_rest_si();
  return 1;
}
