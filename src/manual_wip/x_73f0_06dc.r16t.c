/* sks: ret=dxax near=0 args=--budget 2000000 */
/* 2026-12-07 continuation: the draft was deep-clean (397/0/3) but default 399/1 --
   at the f_12ce_0020 call (default trial 41) Watcom had parked si0 in CX (orig CX = the
   entry value) and the frame was 4 bytes short (12 below BP vs the original's sub sp,0xc
   + push si + push di = 16). si0, m and dx are now volatile frame locals: the frame is
   exactly 16 below BP and CX is never touched. */
/* r16t: hand-written from the disassembly (the g2c C read the record through s_0726).
   P = far record. R = far pointer at (far table P+0x13)[P[0x12]]. Row = (P->w2 >> 1) clamped 0..7.
   Columns lo = (P->w0 - R->w17) >> 1, hi = (P->w0 + R->w17) >> 1, each clamped 0..0x68
   (f_12ce_0020(0x1e) if hi < lo). Scans s_0726 grids at row*0x69 + col: +0x8fa/+0x963 when
   P[0x11] == 0, else +0x4e0/+0x549/+0x5b2. Returns AL=1 on the first non-zero cell, else AL=0.
   The function's address is taken, so AH/DX are reproduced: after a scanned cell AH is the high
   byte of row*0x69 and DX=the segment of s_0726; with no cell scanned AH=0 and DX is R's offset word (or the DX
   left by f_12ce_0020). f_12ce_0020 is an error routine whose DOS/BIOS calls see SI/DI, so the
   C gives it the original's values (SI = caller's SI, DI = row,
   AX = hi, BX = DX = R's offset). */
#include "ghidra.h"
extern char FAR s_0726[];
extern u32 FN f_12ce_0020();
#define B(p,o) (*(u8 FAR*)MK_FP(FP_SEG_(p),(u16)(FP_OFF_(p)+(o))))
#define W(p,o) (*(int FAR*)MK_FP(FP_SEG_(p),(u16)(FP_OFF_(p)+(o))))
#define FP_SEG_(p) ((u16)((u32)(void FAR*)(p)>>16))
#define FP_OFF_(p) ((u16)(u32)(void FAR*)(p))
#define CELL(m,c,o) (((u8 FAR*)s_0726)[(u16)((m)+(c)+(o))])
void set_di(int v);
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
void set_si(int v);
#pragma aux set_si = 0x89 0xc6 parm [ax] modify exact [si];
void set_axbxdx(int a, int b);
#pragma aux set_axbxdx = 0x89 0xda parm [ax] [bx] modify exact [dx];
int get_si(void);
#pragma aux get_si = 0x89 0xf0 value [ax] modify exact [ax];
u32 FN x_73f0_06dc(u8 FAR *p)
{
  volatile int si0 = get_si();
  u8 FAR *t = *(u8 FAR* FAR*)MK_FP(FP_SEG_(p),(u16)(FP_OFF_(p)+0x13));
  u8 FAR *r = *(u8 FAR* FAR*)MK_FP(FP_SEG_(t),(u16)(FP_OFF_(t)+(u16)B(p,0x12)*4));
  int row, lo, hi, c; volatile u16 m; volatile u16 dx;
  row = W(p,2) >> 1;
  if (row < 0) row = 0;
  if (row >= 8) row = 7;
  lo = (W(p,0) - W(r,0x17)) >> 1;
  hi = (W(p,0) + W(r,0x17)) >> 1;
  if (lo < 0) lo = 0;
  if (hi < 0) hi = 0;
  if (lo >= 0x69) lo = 0x68;
  if (hi >= 0x69) hi = 0x68;
  dx = FP_OFF_(r);
  if (hi < lo) { set_si(si0); set_di(row); set_axbxdx(hi, FP_OFF_(r)); dx = (u16)(f_12ce_0020(0x1e) >> 16); }
  m = (u16)(row * 0x69);
  if (lo > hi) return (u32)dx << 16;
  for (c = lo; c <= hi; c++) {
    if (B(p,0x11) == 0) {
      if (CELL(m,c,0x8fa) || CELL(m,c,0x963)) return ((u32)FP_SEG_(s_0726) << 16) | (m & 0xff00) | 1;
    } else {
      if (CELL(m,c,0x4e0) || CELL(m,c,0x549) || CELL(m,c,0x5b2)) return ((u32)FP_SEG_(s_0726) << 16) | (m & 0xff00) | 1;
    }
  }
  return ((u32)FP_SEG_(s_0726) << 16) | (m & 0xff00);
}
