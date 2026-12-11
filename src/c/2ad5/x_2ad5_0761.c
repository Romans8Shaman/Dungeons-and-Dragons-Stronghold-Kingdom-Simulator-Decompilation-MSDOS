/* sks: ret=dxax near=0 */
/* r16w semantics, register-exact genuine port (mandate part 160):
   paragraph-align a buffer: when p's offset is a multiple of 16, return
   f_12cb_0025(p); else move n - 15 bytes from p to (p's segment + 1):
   (offset & 0xfff0) via f_0000_26d7 (RTL memmove) and return
   f_12cb_0025(that pointer). The callee's DX:AX passes through.
   As in the original: the offset is kept in SI (saved at bp-8, below the
   6-byte locals: aligned offset at bp-6, segment + 1 at bp-4, segment at
   bp-2), and AX at the aligned f_12cb_0025 call is the ENTRY AX (the
   branch test runs on SI, and the entry AX is parked in the bp-2 slot
   first). All SI/local handling goes through aux sequences reading the
   stack slots directly, so Watcom allocates no register variable and the
   frame is the original's exactly.
   The r16z draft instead left through crafted frames + retf jumps
   into the original's own epilogue/thunk bytes at 2ad5:077c/07ae so the
   stack would carry a fake return CS = the original's segment; in the
   hybrid EXE those bytes are this compiled C and the demo never lit up
   (part 50, g59f 0/16). This port makes only genuine calls. The harness
   trials where the memmove overwrites the 12cb thunk and the executed
   bytes read the call's return CS as a table index diverge for any port
   in the F800 scratch window; they are covered by the deviation in
   CHANGES.md (D40) with proofs in analysis/deviation/0761/run1/. */
#include "ghidra.h"
extern u32 FN f_12cb_0025();
extern void FN f_0000_26d7();
void cap_ax(void);       /* mov [bp-4], ax: park the entry AX in the seg slot */
#pragma aux cap_ax = 0x89 0x46 0xfc modify exact [];
void rest_ax(void);      /* mov ax, [bp-4] */
#pragma aux rest_ax = 0x8b 0x46 0xfc modify exact [ax];
void set_si_arg(u16 v);  /* mov si, [bp+6] (v is a dummy load to use the arg) */
#pragma aux set_si_arg = 0x8b 0x76 0x06 parm [ax] modify exact [si];
u8 si_aligned(void);     /* test si,0xf -> 1 in AL when aligned (8086 only) */
#pragma aux si_aligned = 0xf7 0xc6 0x0f 0x00 0xb0 0x00 0x75 0x02 0xfe 0xc0 \
  value [al] modify exact [al];
void set_loc0(void);     /* mov ax,[bp+6]; and ax,0xfff0; mov [bp-8],ax */
#pragma aux set_loc0 = 0x8b 0x46 0x06 0x25 0xf0 0xff 0x89 0x46 0xf8 \
  modify exact [ax];
void push_p(void);       /* push word [bp+8]; push word [bp+6] */
#pragma aux push_p = 0xff 0x76 0x08 0xff 0x76 0x06 modify exact [sp];
/* push_move: the original's memmove setup (2ad5:078b-07a6), on this
   build's slots (seg+1 at [bp-6], aligned offset at [bp-8]):
   mov dx,[bp-8]; mov ax,[bp+0xa]; add ax,0xfff1; push ax; push [bp+8];
   push [bp+6]; push [bp-6]; push [bp-8] (DX = aligned offset,
   AX = n - 15 at the call). */
void push_move(void);
#pragma aux push_move = 0x8b 0x56 0xf8 0x8b 0x46 0x0a 0x05 0xf1 0xff 0x50 \
  0xff 0x76 0x08 0xff 0x76 0x06 0xff 0x76 0xfa 0xff 0x76 0xf8 \
  modify exact [ax dx sp];
void push_q(void);       /* push word [bp-6]; push word [bp-8] */
#pragma aux push_q = 0xff 0x76 0xfa 0xff 0x76 0xf8 modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
u32 capture_dxax(void);  /* the DX:AX the last callee left */
#pragma aux capture_dxax = value [dx ax] modify exact [];
u32 FN x_2ad5_0761(u16 off, u16 sg, int n)
{
  volatile u16 loc[3];   /* this build: loc[0] = [bp-8] aligned off, loc[1] = [bp-6] seg+1, loc[2] = [bp-4] seg; Watcom's own push si at [bp-2] is the SI save (frame depth 8 below bp, as the original) */
  cap_ax();
  set_si_arg(off);
  if (si_aligned()) {
    rest_ax();
    push_p();
    f_12cb_0025();
    drop4();
    return capture_dxax();
  }
  loc[2] = sg;
  loc[1] = loc[2] + 1;
  set_loc0();
  push_move();
  f_0000_26d7();
  drop10();
  push_q();
  f_12cb_0025();
  drop4();
  return capture_dxax();
}
