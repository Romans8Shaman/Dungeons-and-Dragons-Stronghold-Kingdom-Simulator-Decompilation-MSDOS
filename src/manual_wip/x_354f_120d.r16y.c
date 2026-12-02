/* sks: ret=void near=0 args=--budget 2000000 */
/* r16y: save n text lines to a file: name = f_1337_004d(DS:273d, DGROUP:8c6c), h = f_1337_0061
   (create); unless h < 0: write the count as text (sprintf(buf, DS:2749, n), f_0000_2c7f) and then
   each line with f_354f_10c5(h, s), and close h (f_0000_2225). The DOS calls in the callees see the
   caller's DI (= h, as in the original) and the buffer address (bp-0x14, frame 0x18 deep as there). */
#include "ghidra.h"
extern char FAR * FN f_1337_004d();
extern int FN f_1337_0061();
extern void FN f_0000_2c7f();
extern void FN f_354f_10c5(void);
extern void FN f_0000_2225(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void pop_6(void);
#pragma aux pop_6 = 0x83 0xc4 0x06 modify exact [sp];
void set_di(u16 v);
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void FN x_354f_120d(char FAR * FAR *lines, u16 n)
{
  struct { u16 pad[2]; char b[0x0e]; } fb;   /* b at bp-0x14 */
  int h;
  u16 i;
  fb.pad[0] = 0;
  h = f_1337_0061(f_1337_004d(MK_DG(0x273d), MK_DG(0x8c6c)));
  if (h < 0) return;
  f_0000_2c7f((char FAR*)fb.b, MK_DG(0x2749), n);
  push_w(get_ss()); push_w((u16)(void __near*)fb.b); push_w(h);
  set_di(h);
  f_354f_10c5();
  pop_6();
  for (i = 0; i < n; i++) {
    push_w((u16)((u32)lines[i] >> 16)); push_w((u16)(u32)lines[i]); push_w(h);
    set_di(h);
    f_354f_10c5();
    pop_6();
  }
  push_w(h);
  set_di(h);
  f_0000_2225();
  pop_2();
}
