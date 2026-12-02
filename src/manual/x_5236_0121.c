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
/* The original saves SI/DI after its locals (push si; push di below bp-8) and keeps s in SI, the next
   block in DI; the real printf f_0000_2747 sees both (and reads the saved DI as the word above its
   arguments). Done by hand so the stack and registers match; Watcom itself uses neither (the
   helpers move through AX, so it does not save them again). */
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov ax,di; pop di; pop si */
u16 rest_ret_di(void);
#pragma aux rest_ret_di = 0x8b 0xc7 0x5f 0x5e value [ax] modify exact [ax sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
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
/* the tests on the next block (DI) against DGROUP 0x9262/0x9264, DS-relative as in the original, so
   no DX is used for a segment load (the callees see DX) */
u16 di_is_end(void);
#pragma aux di_is_end = 0x31 0xc0 0x3b 0x3e 0x62 0x92 0x75 0x01 0x40 value [ax] modify exact [ax];
u16 di_out(void);
#pragma aux di_out = 0x31 0xc0 0x3b 0x3e 0x64 0x92 0x72 0x06 0x3b 0x3e 0x62 0x92 0x76 0x01 0x40 value [ax] modify exact [ax];
/* mov es,si; mov di,si; add di,es:[0]   (DI = next block, as the original computes it) */
void next_di(void);
#pragma aux next_di = 0x8e 0xc6 0x8b 0xfe 0x26 0x03 0x3e 0x00 0x00 modify exact [es];
struct fr52 { u16 w8, w2, w0, s; };
u32 FN x_5236_0121(u16 s)
{
  volatile struct fr52 f;
  save_sidi();
  set_si(s);
  if (get_si() == 0) { rest_sidi(); return ((u32)get_dx() << 16) | W(0x9264); }
  next_di();
  if (di_is_end()) { rest_sidi(); return (u32)get_dx() << 16; }
  if (di_out()) {
    f_0000_2747(MK_DG(0x61c3), get_si(), rd0(get_si()), get_di());
    f_12a6_0057();
    f.s = get_si(); f.w0 = rd0(f.s); f.w2 = rd2(f.s); f.w8 = rd8(f.s);
    f_0000_2747(MK_DG(0x61d0), f.s, f.w0, f.w2, f.w8);
    f_12a6_0057();
    rest_sidi();
    return (u32)get_dx() << 16;
  }
  return ((u32)get_dx() << 16) | rest_ret_di();
}
