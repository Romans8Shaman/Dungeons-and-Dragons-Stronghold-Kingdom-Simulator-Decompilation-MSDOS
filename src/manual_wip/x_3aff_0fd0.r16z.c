/* sks: ret=dxax near=0 */
/* x_3aff_0fd0 true-C rewrite of the hybrid: the
   logic and the manual-push call discipline are his,
   unchanged (the callees' int handlers see the
   caller's registers, so the pushes and the AX/DX
   pins are load-bearing - see his notes below). The
   one change: get_ax0 / get_dx0, which materialised
   AX/DX through 2-byte mov pins, are empty-body auxes
   returning the register itself - same values, no
   helper bytes. The original notes follow. */
/* r16z draft, DX-leak fix (part 43 park): load a whole file into the pool.
   fd = f_1337_0066(name) (open); fd < 0 -> fatal f_12ce_0020(0x23). n = f_0000_238b(fd)
   (file length), + 0xf if flag. res = f_3aff_0eda(n) (pool node). buf =
   f_1337_0043(min(n, 0xc000)) (signed compare, as the original). While n: c =
   min(n, 0xc000); f_0000_2666(buf, 0, c) (memset); f_0000_0d07(fd, buf, c) (read);
   f_3aff_0721(g_90b4, buf, (u32)c); n -= c. f_0000_2225(fd) (close), f_1337_0070(buf)
   (free), return res.
   The callees' int 21h handlers record every register, and several callees leak
   caller registers to their ints (open's int 24h save/restore sees entry AX/DX;
   read's int 21h sees AL; close's int 21h sees AX/DX left by the last
   f_3aff_0721; free's cleanup sees DX likewise; malloc sees DX:AX = res).
   So those calls are made with manual pushes and the original's registers
   pinned (entry AX/DX captured first; DX:AX pinned from the captured res/buf
   words). In the loop the pushes are the original's own byte sequences
   (push si / push [bp-0xa] / push [bp-0xc] / push di ...), which leave AX/DX
   exactly as the previous callee left them, as in the original; the loop test
   uses BX (erased by the read callee before any int, and by close before
   free). That also keeps the loop body as lean as the original's, which
   matters: with a mocked f_0000_238b the loop runs ~3600 times and a heavier
   C loop loses the 150k-instruction budget race the original wins. fd in DI,
   c in SI as in the original; the 16-byte frame keeps the original's layout:
   the entry-AX/DX captures reuse the dead n words of the frame. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_90b4;
extern void FN f_1337_0066(void);
extern void FN f_12ce_0020();
extern s32 FN f_0000_238b();
extern void FN f_3aff_0eda(void);
extern void FN f_1337_0043(void);
extern void FN f_0000_2666(void);
extern void FN f_0000_0d07(void);
extern void FN f_3aff_0721(void);
extern void FN f_0000_2225(void);
extern void FN f_1337_0070(void);
u16 get_ax0(void);
#pragma aux get_ax0 = "" value [ax] modify exact [];
u16 get_dx0(void);
#pragma aux get_dx0 = "" value [dx] modify exact [];
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
void pop_8(void);
#pragma aux pop_8 = 0x83 0xc4 0x08 modify exact [sp];
void pop_10(void);
#pragma aux pop_10 = 0x83 0xc4 0x0a modify exact [sp];
void regs_axdx(u16 a, u16 d);
#pragma aux regs_axdx = parm [ax] [dx] modify exact [];
void regs_ax(u16 a);
#pragma aux regs_ax = parm [ax] modify exact [];
/* the original's own loop sequences, on this frame (buf seg/off at bp-0xa/bp-0xc,
   n low/high at bp-8/bp-6, c in SI, fd in DI) */
void push_memset_args(void);   /* push si; push 0; push [bp-0xa]; push [bp-0xc] */
#pragma aux push_memset_args = 0x56 0x6a 0x00 0xff 0x76 0xf6 0xff 0x76 0xf4 modify exact [sp];
void push_read_args(void);     /* push si; push [bp-0xa]; push [bp-0xc]; push di */
#pragma aux push_read_args = 0x56 0xff 0x76 0xf6 0xff 0x76 0xf4 0x57 modify exact [sp];
void push_0721_args(void);     /* push 0; push si; push [bp-0xa]; push [bp-0xc]; push [0x90b4] */
#pragma aux push_0721_args = 0x6a 0x00 0x56 0xff 0x76 0xf6 0xff 0x76 0xf4 0xff 0x36 0xb4 0x90 modify exact [sp];
void sub_n_si(void);           /* sub [bp-8],si; sbb word [bp-6],0 */
#pragma aux sub_n_si = 0x29 0x76 0xf8 0x83 0x5e 0xfa 0x00 modify exact [];
u16 test_n_bx(void);           /* mov bx,[bp-8]; or bx,[bp-6] (AX/DX preserved) */
#pragma aux test_n_bx = 0x8b 0x5e 0xf8 0x0b 0x5e 0xfa value [bx] modify exact [];
void si_big(void);             /* mov si,0xc000 */
#pragma aux si_big = 0xbe 0x00 0xc0 modify exact [];
void si_small(void);           /* mov si,[bp-8] */
#pragma aux si_small = 0x8b 0x76 0xf8 modify exact [];
void push_di(void);
#pragma aux push_di = 0x57 modify exact [sp];
#define W(i) (((volatile u16 *)&L.res)[i])   /* 0/1 res, 2/3 buf, 4/5 n, 6/7 t (low,high) */
u8 FAR * FN x_3aff_0fd0(char FAR * volatile name, volatile u8 flag)
{
  volatile struct { u8 FAR *res; u8 FAR *buf; s32 n; s32 t; } L;
  W(4) = get_ax0();          /* entry AX -> n_lo (dead until 238b) */
  W(5) = get_dx0();          /* entry DX -> n_hi */
  W(6) = (u16)((u32)name >> 16);   /* name seg/off -> t (dead until 238b) */
  W(7) = (u16)name;
  rm_save_sidi();
  push_w(W(6)); push_w(W(7));
  regs_axdx(W(4), W(5));     /* open's ints see the entry AX/DX, as in the original */
  f_1337_0066();
  pop_4();
  rm_set_di(get_ax0());
  if ((int)rm_get_di() < 0) f_12ce_0020(0x23);
  L.t = f_0000_238b(rm_get_di());
  L.n = L.t;
  if (flag != 0) L.n += 0xf;
  push_w(W(5)); push_w(W(4));
  regs_axdx(W(7), W(6));     /* original: AX/DX still hold the raw f_0000_238b result
                                (the +0xf for flag is a memory-only add in the original) */
  f_3aff_0eda();
  pop_4();
  W(0) = get_ax0();          /* res words land in the res field itself */
  W(1) = get_dx0();
  if (L.n >= 0xc000L) { push_w(0); push_w(0xc000); }
  else { push_w(W(5)); push_w(W(4)); }
  regs_axdx(W(0), W(1));     /* original: DX:AX still hold res at the malloc call */
  f_1337_0043();
  pop_4();
  W(2) = get_ax0();          /* buf words land in the buf field itself */
  W(3) = get_dx0();
  regs_ax(W(2));             /* restore AX = buf off (DX still buf seg), as the original */
  while (test_n_bx()) {
    if (L.n >= 0xc000L) si_big(); else si_small();
    push_memset_args();
    f_0000_2666();
    pop_8();
    push_read_args();        /* AX/DX flow through from memset, as in the original */
    f_0000_0d07();
    pop_8();
    push_0721_args();
    f_3aff_0721();
    pop_10();
    sub_n_si();              /* AX/DX flow through from 0721 to the close call */
  }
  push_di();
  f_0000_2225();
  pop_2();
  push_w(W(3)); push_w(W(2));   /* DX still holds the original's DX for free */
  f_1337_0070();
  pop_4();
  rm_rest_sidi();
  return L.res;
}
