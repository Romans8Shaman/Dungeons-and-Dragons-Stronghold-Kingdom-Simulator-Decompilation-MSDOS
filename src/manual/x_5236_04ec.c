/* sks: ret=dxax near=0 args=--plant d9264=8000,d9262=80f0,a80000=10,a80002=0-1,a80100=20,a80102=0-1,a80300=40,a80302=0-1,a80700=80,a80702=0-1,r0=1-7f0,r1=0 */
/* r16z draft, hand-fixed: far-heap allocate n bytes (paragraph blocks). need = (n + 0x13) >> 4
   paragraphs (long shift through the runtime helper 0000:0a93). Walk the blocks (f_5236_0121(prev) ->
   next segment, 0 at the end) and take the LAST free one (owner word +2 == 0) whose size (+0) >= need.
   If it is bigger, it is split: the lower part keeps size - need and the new block is its top
   need paragraphs, linked to the old block; else it inherits word +8. The block's size and link
   (+2) are set, f_5236_01b9(block) is called, the low-water mark g_9266 updated, and seg:4 is
   returned (0:0 if none).
   Register/frame mirror (why the r16z draft failed --deep 332/55, then 385/2): the original keeps
   the walk in SI (current) / DI (best) and never touches BX/CX/DX after the shift helper, so when a
   garbage heap drives f_5236_0121 into its fatal-error printf (0000:2747), the int 16h / int 21h
   inside printf see BX = helper leftover (high word << 12), CX = entry CH : 12, DX = shift high
   word, and stack addresses at the original's exact depth. Fix: SI/DI mirrored with regmirror
   helpers, all header access through AX/ES-only aux helpers, BX/CX/DX captured right after the
   shift call and re-pinned before every call; captured again after the loop (an error-path 0121
   leaves printf's own leftovers in them, which the original then passes on to f_5236_01b9) and
   re-pinned before the 01b9 call. Frame depth matched exactly: 10 bytes of locals + push si +
   push di below BP = the original's sub sp,0xa + push si + push di; all locals volatile so
   Watcom itself needs no extra registers or saves. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_9266;
extern u16 FN f_5236_0121();
extern int FN f_5236_01b9();
#pragma aux LSHR "*" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LSHR) f_0000_0a93;
extern long __far f_0000_0a93(long, u16);
/* SI/DI saved/restored by hand after the locals, as in the original (push si; push di) */
#define save_di rm_save_sidi
#define rest_di rm_rest_sidi
/* zero-code register capture / pin for BX (regmirror.h covers SI/DI/CX/DX) */
u16 get_bx(void);
#pragma aux get_bx = value [bx] modify exact [];
void set_bx(u16 v);
#pragma aux set_bx = parm [bx] modify exact [];
u16 get_cx(void);
#pragma aux get_cx = value [cx] modify exact [];
u16 get_dx(void);
#pragma aux get_dx = value [dx] modify exact [];
/* header access exactly as the original: ES = SI or DI, value in AX; BX/CX/DX untouched */
u16 rd_si0(void);
#pragma aux rd_si0 = 0x8e 0xc6 0x26 0xa1 0x00 0x00 value [ax] modify exact [ax es];
u16 rd_si2(void);
#pragma aux rd_si2 = 0x8e 0xc6 0x26 0xa1 0x02 0x00 value [ax] modify exact [ax es];
u16 rd_di0(void);
#pragma aux rd_di0 = 0x8e 0xc7 0x26 0xa1 0x00 0x00 value [ax] modify exact [ax es];
u16 rd_di8(void);
#pragma aux rd_di8 = 0x8e 0xc7 0x26 0xa1 0x08 0x00 value [ax] modify exact [ax es];
void wr_di0(u16 v);
#pragma aux wr_di0 = 0x8e 0xc7 0x26 0xa3 0x00 0x00 parm [ax] modify exact [es];
void wr_di2(u16 v);
#pragma aux wr_di2 = 0x8e 0xc7 0x26 0xa3 0x02 0x00 parm [ax] modify exact [es];
/* the original's call sequence: push the SI/DI argument by hand, callee retf's, add sp, 2 */
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void push_di(void);
#pragma aux push_di = 0x57 modify exact [sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
u16 pop_ax(void);
#pragma aux pop_ax = 0x58 value [ax] modify exact [ax sp];
#define DI rm_get_di()
void FAR * FN x_5236_04ec(u32 n)
{
  volatile struct { u16 need, tmp, sbx, scx, sdx; } L;
  save_di();
  L.need = (u16)f_0000_0a93((long)n + 0x13, 4);
  L.sbx = get_bx(); L.scx = get_cx(); L.sdx = get_dx();
  rm_set_si(0); rm_set_di(0);
  for (;;) {
    set_bx(L.sbx); rm_set_cx(L.scx); rm_set_dx(L.sdx);
    push_si(); L.tmp = f_5236_0121(); drop1();
    rm_set_si(L.tmp);
    if (L.tmp == 0) break;
    if (rd_si2() == 0 && L.need <= rd_si0()) rm_set_di(L.tmp);
  }
  if (DI == 0) { rest_di(); return 0; }
  L.sbx = get_bx(); L.scx = get_cx(); L.sdx = get_dx();
  L.tmp = rd_di0();
  if (L.need < L.tmp) {
    L.tmp = (u16)(L.tmp - L.need);
    wr_di0(L.tmp);
    push_di();                      /* stash the old block: it becomes the new block's link */
    rm_set_di((u16)(DI + L.tmp));
    wr_di0(L.need);
    wr_di2(pop_ax());
  } else {
    wr_di0(L.need);
    wr_di2(rd_di8());
  }
  set_bx(L.sbx); rm_set_cx(L.scx); rm_set_dx(L.sdx);
  push_di(); f_5236_01b9(); drop1();
  if (DI < g_9266) g_9266 = DI;
  { void FAR *r = MK_FP(DI, 4); rest_di(); return r; }
}
