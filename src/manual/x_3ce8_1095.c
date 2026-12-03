/* sks: ret=al near=0 */
/* r16z: two-step choice for object o. A local copy of the 2-entry far-pointer table at
   DGROUP 0x4a03 is made with f_0000_094f (CX = 8, pops its own arguments). Loop: show text 0x4f9c
   (f_13ac_002f), menu f_1391_0020(DGROUP 0x4927, 3, 0, 0, 0) -> k; 0 -> 0. o[0x33] = k - 1, o[0x28] |= 4;
   if DGROUP byte 0x90e5 -> 1. Show text g_49e7[k], menu f_1391_0020(local table, 2, 0, 0, 0): 0 -> 0,
   1 -> 1, otherwise start again. */
#include "ghidra.h"
extern char __near g_4f9c[];
extern char __near g_4927[];
extern char FAR * __near g_49e7[];
extern volatile u8 __near g_90e5;
extern int FN f_13ac_002f();
extern u8 FN f_1391_0020();
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
u8 FN x_3ce8_1095(u8 FAR * volatile o)
{
  volatile struct { u16 k; char FAR *t[2]; } L;
  push_w(get_ss()); push_w((u16)(void __near*)L.t);
  push_w(DGSEG); push_w(0x4a03);
  set_cx(8);
  f_0000_094f();
  for (;;) {
    f_13ac_002f((char FAR*)g_4f9c);
    L.k = f_1391_0020((char FAR*)g_4927, 3, 0, 0, 0);
    if (L.k == 0) return 0;
    o[0x33] = (u8)L.k - 1;
    o[0x28] |= 4;
    if (g_90e5) return 1;
    f_13ac_002f(g_49e7[L.k]);
    L.k = f_1391_0020((char FAR*)L.t, 2, 0, 0, 0);
    if (L.k == 0) return 0;
    if (L.k == 1) return 1;
  }
}
