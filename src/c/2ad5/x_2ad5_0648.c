/* sks: ret=void near=0 */
/* r15 draft with mandate fixes (parts 135-136).
   Logic fixes vs the r15 C (all genuine defects, main path):
   (1) f_1337_007f's table argument was read through a far pointer built
       from the bare offset (segment 0 -- the IVT) instead of the entry
       at s_0703 + param_1*4 (asm: es = 0x703, bx = param_1*4).
   (2) The returned far pointer's segment (DX) was never stored: the C
       assigned CONCAT22(seg,off) to the u16 g_07a2, truncating it, and
       never wrote g_07a4 -- the asm stores DX->[0x7a4], AX->[0x7a2],
       and zeroes BOTH words after the f_1337_0070 free (C: only 07a2).
   (3) The segment passed to f_12a6_00a7 and used for the +5 word read
       was assumed to be SEGOF(s_0703); the asm uses the segment
       f_1337_007f actually returned ([0x7a4] / les bx,[0x7a2]).
   Register mirror (deep test records registers at ints inside the
   callees): the original holds SI = param_2 for the whole body (loaded
   at entry, saved/restored around it) and never writes BX, so BX at
   each call is a leftover of its own code: entry BX at the
   f_12a6_00b1 / f_12a6_00de / f_1337_0070 calls, param_1*4 at
   f_1337_007f (mov bx,ax at 06d8), res_off at f_12a6_00a7 and the
   calls after it (les bx,[0x7a2] at 070e). All call arguments are
   staged in volatile locals first so Watcom's argument setup cannot
   clobber the mirrored BX after it is set. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0703[];
extern u16 FAR g_07a2;
extern u16 FAR g_07a4;
extern s8 FAR g_07a9;
extern s8 FAR g_07ab;
extern s8 FAR g_07ac;
extern s8 FAR g_07b5;
extern s8 FAR g_2a4e;
extern char FAR g_240d[];
extern int FN f_0000_2747();
extern int FN f_12a6_00a7();
extern int FN f_12a6_00ac();
extern int FN f_12a6_00b1();
extern int FN f_12a6_00c5();
extern int FN f_12a6_00de();
extern int FN f_1337_0070();
extern void FAR * FN f_1337_007f();
extern int FN f_1337_0070_na();
#pragma aux f_1337_0070_na "_f_1337_0070" modify exact [ax bx cx dx si di es];
extern void FAR * FN f_1337_007f_na();
#pragma aux f_1337_007f_na "_f_1337_007f" modify exact [ax bx cx dx si di es];
extern int FN f_12a6_00a7_na();
#pragma aux f_12a6_00a7_na "_f_12a6_00a7" modify exact [ax bx cx dx si di es];
extern int FN f_0000_2747_na();
#pragma aux f_0000_2747_na "_f_0000_2747" modify exact [ax bx cx dx si di es];
u16 rm_get_bx(void);
#pragma aux rm_get_bx = 0x8b 0xc3 value [ax] modify exact [ax];
void rm_set_bx(u16 v);
#pragma aux rm_set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
u16 rm_get_dx(void);
#pragma aux rm_get_dx = 0x8b 0xc2 value [ax] modify exact [ax];
void rm_set_ax(u16 v);
#pragma aux rm_set_ax = parm [ax] modify exact [];
u16 rm_get_ax(void);
#pragma aux rm_get_ax = 0x90 value [ax] modify exact [];
u16 rm_get_cx(void);
#pragma aux rm_get_cx = 0x8b 0xc1 value [ax] modify exact [ax];
/* Argument-push helpers (the push0025 pattern from x_3247_1cae): Watcom
   pushes word arguments via AX (mov ax,local; push ax), which would
   clobber a mirrored AX after it is set. These auxes push the arguments
   first (AX/CX are free at that point); the caller then sets the
   mirrored registers and calls the no-arg prototype. */
void push2args(u16 hi, u16 lo);
#pragma aux push2args = 0x50 0x51 parm [ax] [cx] modify exact [sp];
void push00a7args(u16 a2, u16 a1);
#pragma aux push00a7args = 0x6a 0x00 0x50 0x51 parm [ax] [cx] modify exact [sp];
void pushw(u16 v);
#pragma aux pushw = 0x50 parm [ax] modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];

void FN x_2ad5_0648(byte param_1,int param_2)
{
  volatile u16 bx0, e0, e1, a0, a1, a2, p0, p1;
  volatile u16 resoff, resseg, dxcur, seg0703, axcur, t4, o2, cxcur;
  char cVar1;
  int iVar2;
  void FAR *res;

  bx0 = rm_get_bx();
  dxcur = rm_get_dx();
  cxcur = rm_get_cx();
  seg0703 = (u16)((u32)(void FAR*)s_0703 >> 16);
  p0 = 0x7d6;
  p1 = DGSEG;
  rm_save_si();
  rm_set_si((u16)param_2);
  if (((g_07ac != '\0') && (g_07ab != '\0')) &&
     ((g_07b5 == param_1 || ((param_2 != 1 || (axcur = (u16)(u8)g_07b5, rm_set_bx(bx0), rm_set_dx(dxcur), rm_set_ax(axcur), iVar2 = f_12a6_00b1(), dxcur = rm_get_dx(), cxcur = rm_get_cx(), axcur = (u16)iVar2, iVar2 != 1)))))
     ) {
    if (param_2 != 1 || g_07b5 == param_1) axcur = (u16)(u8)g_07b5;
    do {
      if (param_2 != 2) break;
      rm_set_bx(bx0);
      rm_set_dx(dxcur);
      rm_set_ax(axcur);
      iVar2 = f_12a6_00b1();
      dxcur = rm_get_dx();
      cxcur = rm_get_cx();
      axcur = (u16)iVar2;
    } while (iVar2 == 1);
    rm_set_bx(bx0);
    rm_set_dx(dxcur);
    rm_set_ax(axcur);
    f_12a6_00de();
    dxcur = rm_get_dx();
    cxcur = rm_get_cx();
    g_2a4e = 1;
    g_07a9 = 1;
    if (g_07a2 != 0 || g_07a4 != 0) {
      e0 = g_07a2; e1 = g_07a4;
      o2 = g_07a2 | g_07a4;
      push2args(e1, e0);
      rm_set_bx(bx0);
      rm_set_dx(dxcur);
      rm_set_cx(cxcur);
      rm_set_ax(o2);
      f_1337_0070_na();
      drop4();
      dxcur = rm_get_dx();
      cxcur = rm_get_cx();
    }
    g_07a4 = 0;
    g_07a2 = 0;
    { u16 FAR *entry = (u16 FAR *)(s_0703 + (uint)param_1 * 4);
      e0 = entry[0]; e1 = entry[1]; }
    t4 = (u16)((uint)param_1 * 4);
    push2args(e1, e0);
    rm_set_bx(t4);
    rm_set_dx(seg0703);
    rm_set_cx(cxcur);
    rm_set_ax(t4);
    res = f_1337_007f_na();
    drop4();
    cxcur = rm_get_cx();
    resoff = (u16)(u32)res;
    resseg = (u16)((u32)res >> 16);
    g_07a2 = resoff;
    g_07a4 = resseg;
    g_2a4e = 0;
    if (res != 0) {
      g_07a9 = 0;
      a0 = resoff + 0xd;
      a1 = resseg;
      a2 = *(u16 FAR *)((u8 FAR *)res + 5);
      push00a7args(a2, a1);
      pushw(a0);
      rm_set_bx(resoff);
      rm_set_dx(resseg);
      rm_set_cx(cxcur);
      rm_set_ax(a0);
      cVar1 = f_12a6_00a7_na();
      drop8();
      dxcur = rm_get_dx();
      cxcur = rm_get_cx();
      axcur = rm_get_ax();
      if (cVar1 == '\0') {
        push2args(p1, p0);
        rm_set_bx(resoff);
        rm_set_dx(dxcur);
        rm_set_cx(cxcur);
        rm_set_ax(axcur);
        f_0000_2747_na();
        drop4();
      }
      else {
        rm_set_bx(resoff);
        rm_set_dx(dxcur);
        rm_set_ax(axcur);
        f_12a6_00ac(100,0);
        dxcur = rm_get_dx();
        cxcur = rm_get_cx();
        axcur = rm_get_ax();
        rm_set_bx(resoff);
        rm_set_dx(dxcur);
        rm_set_ax(axcur);
        f_12a6_00c5(0);
      }
      g_07b5 = param_1;
    }
  }
  rm_set_bx(bx0);
  rm_rest_si();
  return;
}
