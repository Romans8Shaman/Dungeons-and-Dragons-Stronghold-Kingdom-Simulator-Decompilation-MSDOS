/* sks: ret=al near=0 args=--keys --plant d8516=0-3,d9418=8a5,d941a=1000,d941c=8a5,d941e=1000,d9420=8a5,d9422=1000,d861a=8a5,d861c=1000,d861e=8a5,d8620=1000,d8622=8a5,d8624=1000 */
/* r16z: read a line of up to 0x41 characters into p from the keyboard (f_12a6_0057 = key):
   Esc prints DS:5e4f and exits (f_0000_08fd(0)); Enter ends (AL = 0x0d); Backspace (0x0e08) with
   text prints DS:5e51 and removes the last character, then returns (AL = printf's AL); any key that
   f_5176_021e(p, key) accepts is echoed (printf DS:5e55, key & 0xff) and appended, while the length
   is at most 0x40. The original keeps the length in SI (seen by the DOS calls in printf/getkey) and
   pops printf's arguments into CX (seen by the next int): both reproduced; SI is saved by hand
   below the 2-byte local, as the original does. */
/* Test header (owner decision 2026-12-02, documented exception, PROOF.md r16z part 11): the Esc
   path calls the RTL exit, which runs the atexit table and three exit vectors. Data-like values
   stay random: the handler count DGROUP 0x8516 is planted at a random 0..3 per trial. The code
   pointers (atexit entries 0x9418.., vectors 0x861a/0x861e/0x8622) are program state whose only
   realistic value is the RTL's do-nothing routine 1000:08a5 (the image's own value), so they are
   planted with that fixed code address. --keys feeds random keystrokes. */
#include "ghidra.h"
extern u16 FN f_12a6_0057();
extern u16 FN f_0000_2747();
extern void FN f_0000_08fd();
extern u8 FN f_5176_021e();
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_cx(void);
#pragma aux pop_cx = 0x59 modify exact [cx sp];
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void zero_si(void);
#pragma aux zero_si = 0x33 0xf6 modify exact [];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void dec_si(void);
#pragma aux dec_si = 0x4e modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* les bx,[bp+6]; mov es:[bx+si],al */
void put_si(u8 v);
#pragma aux put_si = 0xc4 0x5e 0x06 0x26 0x88 0x00 parm [al] modify exact [bx es];
/* les bx,[bp+6]; mov byte es:[bx+si],0  (AL kept) */
void put0_si(void);
#pragma aux put0_si = 0xc4 0x5e 0x06 0x26 0xc6 0x00 0x00 modify exact [bx es];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u8 FN x_5176_029f(char FAR *p)
{
  volatile u16 k;
  save_si();
  zero_si();
  p[0] = 0;
  for (;;) {
    k = f_12a6_0057();
    if (k == 0x11b) {
      push_w(DGSEG); push_w(0x5e4f); f_0000_2747(); pop_cx(); pop_cx();
      push_w(0); f_0000_08fd(); pop_cx();
    }
    if (k == 0x1c0d) { rest_si(); return 0x0d; }
    if (k == 0x0e08 && (int)get_si() > 0) {
      push_w(DGSEG); push_w(0x5e51); f_0000_2747(); pop_cx(); pop_cx();
      dec_si();
      put0_si();
      rest_si();
      return (u8)rd_ax();                     /* printf's AL */
    }
    if ((int)get_si() <= 0x40 && f_5176_021e(p, k)) {
      f_0000_2747(MK_DG(0x5e55), k & 0xff);
      put_si((u8)k);
      inc_si();
      put0_si();
    }
  }
}
