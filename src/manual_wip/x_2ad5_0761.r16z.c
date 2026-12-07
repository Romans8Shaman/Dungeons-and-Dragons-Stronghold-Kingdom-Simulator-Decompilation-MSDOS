/* sks: ret=dxax near=0 */
/* r16z + hand fix: paragraph-align a buffer: when p's offset is a multiple of 16 return
   f_12cb_0025(p) (normalised p); else move n - 15 bytes from p down to (p's segment + 1):(offset
   & 0xfff0) (f_0000_26d7) and return that pointer normalised. As in the original: the offset is
   in SI (saved below the 6-byte locals: aligned offset at bp-6, segment + 1 at bp-4, segment at
   bp-2).
   Hand fix: the two f_12cb_0025 calls are NOT made with a plain lcall. The random pointer's
   memmove can overwrite the 12cb thunk region itself; the original then executes the moved
   bytes as code, and that path (via x_220a_0000) reads the call's return CS word off the stack
   ([bp+6] in its frame) and uses it as an index (bx = cs*4; push [bx+0x13e]/[bx+0x140]).
   A replacement running at F800 has the wrong CS there and diverges (default trial 297:
   SI 0x3ad5 vs 0xf800 at 220a:0007, extra int 16h, int 33h with different BX).
   So both paths leave through crafted frames + retf jumps (Watcom inlines the aux bytes, so
   the stack is exactly the function's own). Aligned path: push the args, push a fake return
   frame (CS = 0x3ad5 = LB+0x2ad5, the original's own segment; IP = 0x077c, the original's
   return offset), push the thunk's far address (segment taken from &f_12cb_0025 so the
   linker applies the LB fixup; offset 0x25), retf into the thunk; its retf lands on the
   original's epilogue bytes at 0x077c. Move path: the memmove itself is entered through a
   fake return frame to 0x07ae, so the entire tail runs on the original's own bytes (see
   call_move_tail below). Callee segments are parked in the f.s slot ([bp-2]): the thunk
   segment before ld_si (a scratch clobber of SI is harmless there), the memmove segment
   after setup_move has consumed f.s. */
#include "ghidra.h"
extern u32 FN f_12cb_0025();
extern void FN f_0000_26d7();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x06 modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* f.s = seg(p); f.s1 = f.s + 1 (via AX); f.o = SI & 0xfff0 (via DX); then push n - 15, p, the
   new pointer: the callee starts with AX = n - 15 and DX = f.o, as in the original:
   (f.s = seg(p) in C, then) mov ax,[bp-2]; inc ax; mov dx,si; and dx,0fff0h; mov [bp-4],ax;
   mov [bp-6],dx; mov ax,[bp+0a]; add ax,0fff1h; push ax; push [bp+8]; push [bp+6];
   push [bp-4]; push [bp-6] */
void setup_move(void);
#pragma aux setup_move = 0x8b 0x46 0xfe 0x40 0x8b 0xd6 0x83 0xe2 \
    0xf0 0x89 0x46 0xfc 0x89 0x56 0xfa 0x8b 0x46 0x0a 0x05 0xf1 0xff 0x50 0xff 0x76 0x08 0xff \
    0x76 0x06 0xff 0x76 0xfc 0xff 0x76 0xfa modify exact [ax dx sp];
/* Crafted call to f_12cb_0025, aligned path: push [bp+8]; push [bp+6]; push 0x3ad5;
   push 0x077c; push [bp-2] (thunk segment); push 0x0025; retf.
   0x077c in the original is "add sp,4; jmp 07bf (pop si; leave; retf)". Never returns. */
void call_norm_aligned(void);
#pragma aux call_norm_aligned = 0xff 0x76 0x08 0xff 0x76 0x06 \
    0x68 0xd5 0x3a 0x68 0x7c 0x07 0xff 0x76 0xfe 0x68 0x25 0x00 0xcb modify exact [sp];
/* Move path: enter f_0000_26d7 itself through a crafted frame (setup_move has already
   pushed its 5 args): push 0x3ad5; push 0x07ae; push [bp-2] (memmove segment, parked in
   f.s after setup_move consumed it); push 0x26d7; retf. The memmove's retf lands on the
   original's own bytes at 0x07ae (add sp,0xa; push [bp-4]; push [bp-6]; lcall 12cb:0025;
   add sp,4; pop si; leave; retf) with this function's BP and locals, so the whole tail -
   including any execution of memmove-moved bytes when the move clobbers the thunk or the
   2ad5 segment itself - runs in the original segment with the original's stack, never
   depending on this replacement's F800 bytes after the move (the move can overwrite the
   F800 window: default trial [5,62288,65534], dest F351:0000 len 0xfff1). Never returns. */
void call_move_tail(void);
#pragma aux call_move_tail = 0x68 0xd5 0x3a 0x68 0xae 0x07 0xff 0x76 0xfe \
    0x68 0xd7 0x26 0xcb modify exact [sp];
struct fr { u16 o; u16 s1; u16 s; };   /* bp-6, bp-4, bp-2 */
#pragma disable_message(202)
u32 FN x_2ad5_0761(void FAR *p, u16 n)
{
  volatile struct fr f;
  save_si();
  f.s = (u16)((u32)(void FAR *)f_12cb_0025 >> 16);   /* before ld_si: SI not yet loaded */
  ld_si();
  if (!(get_si() & 0xf)) { call_norm_aligned(); return 0; }
  f.s = (u16)((u32)p >> 16);
  setup_move();
  f.s = (u16)((u32)(void FAR *)f_0000_26d7 >> 16);   /* f.s dead now; SI no longer needed */
  call_move_tail();
  return 0;
}
