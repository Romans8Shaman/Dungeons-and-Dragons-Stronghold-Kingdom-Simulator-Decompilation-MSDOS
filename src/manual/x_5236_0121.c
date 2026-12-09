/* sks: ret=dxax near=0 */
/* x_5236_0121 true-C rewrite: heap walk: segment of the
   block after block s (s + its size in paragraphs, word
   0 of s:0). s = 0 gives the first block (DGROUP
   0x9264); the end marker (0x9262) gives 0. A next block
   outside [0x9264, 0x9262] is reported (f_0000_2747 with
   DS:61c3, then the block header with DS:61d0, each
   followed by the fatal f_12a6_0057) and gives 0. DX is
   left as the original leaves it (the caller's, or the
   last callee's). Frame as the original's: 8 bytes of
   locals, SI/DI saved by hand below them (the real
   printf sees both, and reads the saved DI as the word
   above its arguments).
   What is new vs the hybrid: the end/out-of-range
   tests are plain C compares against the DGROUP words
   (his di_is_end / di_out DS-relative helpers are
   gone), and DI = next is built in two steps through
   DI itself (set_di of the size word, then add DI,SI)
   instead of his next_di helper. The word reads at a
   segment keep his rd0/rd2/rd8 (they never touch BX,
   which the callees see), and the exits keep his
   rest_ret_di / get_dx composition. */
#include "ghidra.h"
extern void FN f_0000_2747();
extern void FN f_12a6_0057();
u16 get_dx(void);
#pragma aux get_dx = value [dx] modify exact [];
#define W(o) (*(u16 FAR*)MK_DG(o))
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov ax,di; pop di; pop si */
u16 rest_ret_di(void);
#pragma aux rest_ret_di = 0x8b 0xc7 0x5f 0x5e value [ax] modify exact [ax sp];
int set_si_r(u16 v);
#pragma aux set_si_r = 0x8b 0xf0 parm [ax] value [ax] modify exact [];
void set_di(u16 v);
#pragma aux set_di = 0x8b 0xf8 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 get_di(void);
#pragma aux get_di = 0x8b 0xc7 value [ax] modify exact [ax];
/* mov es,ax; mov ax,es:[o] - no BX, which the callees see (as in the original) */
u16 rd0(u16 sg);
#pragma aux rd0 = 0x8e 0xc0 0x26 0xa1 0x00 0x00 parm [ax] value [ax] modify exact [ax es];
u16 rd2(u16 sg);
#pragma aux rd2 = 0x8e 0xc0 0x26 0xa1 0x02 0x00 parm [ax] value [ax] modify exact [ax es];
u16 rd8(u16 sg);
#pragma aux rd8 = 0x8e 0xc0 0x26 0xa1 0x08 0x00 parm [ax] value [ax] modify exact [ax es];
void add_di_si(void);   /* add di,si */
#pragma aux add_di_si = 0x03 0xfe modify exact [];
struct fr52 { u16 w8, w2, w0, s; };
u32 FN x_5236_0121(u16 s)
{
  volatile struct fr52 f;
  save_sidi();
  f.w0 = W(0x9262);
  f.w2 = W(0x9264);
  if (set_si_r(s) == 0) { rest_sidi(); return ((u32)get_dx() << 16) | f.w2; }
  set_di(rd0(get_si()));
  add_di_si();
  f.w8 = get_di();
  if (f.w8 == f.w0) { rest_sidi(); return (u32)get_dx() << 16; }
  if (f.w8 < f.w2 || f.w8 > f.w0) {
    f_0000_2747(MK_DG(0x61c3), get_si(), rd0(get_si()), f.w8);
    f_12a6_0057();
    f.s = get_si(); f.w0 = rd0(f.s); f.w2 = rd2(f.s); f.w8 = rd8(f.s);
    f_0000_2747(MK_DG(0x61d0), f.s, f.w0, f.w2, f.w8);
    f_12a6_0057();
    rest_sidi();
    return (u32)get_dx() << 16;
  }
  return ((u32)get_dx() << 16) | rest_ret_di();
}
