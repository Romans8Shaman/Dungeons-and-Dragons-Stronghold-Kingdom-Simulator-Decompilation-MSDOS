/* sks: ret=void near=0 */
/* x_5236_05aa true-C rewrite: walk blocks from
   f_5236_0121(prev) (segment, 0 = end). For each block
   with word2 == 0, call f_0000_2747 (printf, DS:61d9,
   seg, word0, word2, word8) then f_12a6_0057.
   The hybrid mirrored every register through
   frame slots after and before each call
   (capture_all / call0121_pre / printf_pre, ~90 bytes
   of helpers). That turns out to be unnecessary: the
   original never touches BX/CX/DX in its own code, so
   if the C loop's own code is kept to instructions
   that touch only AX/ES (and SI/DI through the pins),
   the physical registers already hold the previous
   callee's leftovers at every call, exactly as the
   original leaves them. What remains: read_block
   (the three segment reads with the original's exact
   aftermath AX = word8, DI = word2, ES = seg, storing
   word0/word8 to the frame's two words), printf_pre
   (the printf argument pushes only - the register
   reloads of the version are dropped), and the
   SI/DI entry save the original does below its
   4-byte frame. AX is re-pinned to word8 after the
   DI test (the test loads DI into AX; the original's
   or di,di leaves AX = word8). */
#include "ghidra.h"
extern u16 FN f_5236_0121(void);
extern void FN f_0000_2747(void);
extern void FN f_12a6_0057(void);
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void zero_si(void);
#pragma aux zero_si = 0x33 0xf6 modify exact [];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void si_from_ax(void);
#pragma aux si_from_ax = 0x89 0xc6 modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 get_di(void);
#pragma aux get_di = 0x8b 0xc7 value [ax] modify exact [ax];
void set_ax(u16 v);
#pragma aux set_ax = parm [ax] modify exact [];
void push_bx(void);
#pragma aux push_bx = 0x53 modify exact [sp];
void pop_bx(void);
#pragma aux pop_bx = 0x5b modify exact [bx sp];
void set_di(u16 v);
#pragma aux set_di = 0x8b 0xf8 parm [ax] modify exact [];
/* push [bp-4]; push di; push [bp-2]; push si; push ds; push 0x61d9 */
void printf_pre(void);
#pragma aux printf_pre = 0xff 0x76 0xfc 0x57 0xff 0x76 0xfe 0x56 0x1e 0x68 0xd9 0x61 \
  modify exact [sp];
void drop12(void);
#pragma aux drop12 = 0x83 0xc4 0x0c modify exact [sp];
#pragma aux x_5236_05aa "_*" modify [ax bx cx dx si di es];
struct fr5a { u16 w8, w0; };   /* w8 at bp-4, w0 at bp-2 */
void FN x_5236_05aa(void)
{
  volatile struct fr5a f;
  save_sidi();
  zero_si();
  for (;;) {
    push_si();
    f_5236_0121();
    drop2();
    si_from_ax();
    if (get_si() == 0) break;
    push_bx();
    f.w0 = *(u16 FAR *)MK_FP(get_si(), 0);
    set_di(*(u16 FAR *)MK_FP(get_si(), 2));
    f.w8 = *(u16 FAR *)MK_FP(get_si(), 8);
    pop_bx();
    if (get_di() != 0) { set_ax(f.w8); continue; }
    set_ax(f.w8);
    printf_pre();
    f_0000_2747();
    drop12();
    f_12a6_0057();
  }
  rest_sidi();
}
