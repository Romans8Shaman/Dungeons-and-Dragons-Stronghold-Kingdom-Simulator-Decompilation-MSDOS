/* PARKED rewrite attempt (part 92): the C scan loop and
   checks compile cleanly except for one fatal codegen
   fact - Watcom loads the two record-pointer chases
   with les SI, destroying the entry SI, which the exit
   comparison requires intact (first DIFF ('si', 23130,
   75)); and saving SI by hand shifts SP at the
   f_4d16_052d call by 2, which the deep test rejects
   (the note). The two constraints together block
   every C form tried (direct double deref, named
   pointer local, u32 value form). The hybrid
   stands as the official source. */
/* sks: ret=dxax near=0 args=--budget 2000000 */
/* x_4d16_1beb true-C rewrite: scan unit records (0x34
   bytes in s_0726) from *idx up to g_8ffe for an enemy
   of p (owner byte via +0x1d differs from p's side at
   0x2f) with level (+0x17 -> byte 0xf) <= lvl that
   passes f_4d16_052d(p, &s_122b[a], id). Returns it and
   advances *idx past it; NULL when done.
   The scan loop and the two record checks are plain C
   (the hybrid ran the checks inside a 72-byte
   helper because Watcom's codegen for the far derefs
   used SI as a temp and pushed it in the prologue,
   leaving SP 2 low at the callee; here the checks are
   written as direct double derefs of the s_0726 symbol
   and the compiled prologue stays push bp / mov bp,sp,
   so CX/SI/DI keep their entry values throughout, as
   the original leaves them). What stays from his
   hybrid: push_call / drop10 / ret_success / ret_zero,
   which replicate the exact push sequence and register
   state at the f_4d16_052d call (AX = a*0x21, DX = 0,
   BX = idx offset, ES = idx segment - the callee reads
   those leftovers) and the two exit register sets. */
#include "ghidra.h"
extern char FAR s_0726[];
extern char FAR s_122b[];
extern u8 FAR g_8ffe;
extern u8 FN f_4d16_052d(void);
/* les bx,[bp+0xe]; push word es:[bx]; push ax(seg122b); mov al,[bp+0xa]; mov ah,0;
   mov dx,0x21; imul dx; push ax; push [bp+8]; push [bp+6]; les bx,[bp+0xe] */
void push_call(u16 seg122b);
#pragma aux push_call = \
  0xc4 0x5e 0x0e 0x26 0xff 0x37 0x50 0x8a 0x46 0x0a 0xb4 0x00 0xba 0x21 0x00 0xf7 0xea \
  0x50 0xff 0x76 0x08 0xff 0x76 0x06 0xc4 0x5e 0x0e \
  parm [ax] modify exact [ax bx dx es sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
/* push dx(seg0726); les bx,[bp+0xe]; mov ax,es:[bx]; inc word es:[bx]; mov dx,0x34; imul dx;
   pop dx */
u32 ret_success(u16 seg0726);
#pragma aux ret_success = \
  0x52 0xc4 0x5e 0x0e 0x26 0x8b 0x07 0x26 0xff 0x07 0xba 0x34 0x00 0xf7 0xea 0x5a \
  parm [dx] value [dx ax] modify exact [ax bx dx es sp];
/* mov es,ax(seg8ffe); mov bx,[bp+0xe]; xor ax,ax; xor dx,dx */
u32 ret_zero(u16 seg8ffe);
#pragma aux ret_zero = \
  0x8e 0xc0 0x8b 0x5e 0x0e 0x33 0xc0 0x33 0xd2 \
  parm [ax] value [dx ax] modify exact [ax bx dx es];
#pragma aux x_4d16_1beb "_*" modify [ax bx cx dx si di es];
#define SEG0726 ((u16)((u32)(void FAR*)s_0726 >> 16))
#define SEG122B ((u16)((u32)(void FAR*)s_122b >> 16))
#define SEG8FFE ((u16)((u32)(void FAR*)&g_8ffe >> 16))
void FAR * FN x_4d16_1beb(u8 FAR * volatile p, volatile u8 a, volatile u8 lvl, int FAR * volatile idx)
{
  while ((int)g_8ffe > *idx) {
    u32 q = *(u32 FAR *)(s_0726 + (u16)(*idx) * 0x34 + 0x17);
    if (((u8 FAR *)q)[0xf] <= lvl) {
      q = *(u32 FAR *)(s_0726 + (u16)(*idx) * 0x34 + 0x1d);
      if (((u8 FAR *)q)[0] != p[0x2f]) {
        push_call(SEG122B);
        if (f_4d16_052d()) {
          drop10();
          return (void FAR *)ret_success(SEG0726);
        }
        drop10();
      }
    }
    (*idx)++;
  }
  return (void FAR *)ret_zero(SEG8FFE);
}
