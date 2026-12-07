/* sks: ret=dxax near=0 args=--budget 2000000 */
/* r16 draft, hand-fixed r16z-style: scans unit records (0x34 bytes in s_0726) from *idx
   up to g_8ffe for an enemy of p (owner byte via +0x1d differs from p's side at 0x2f) with level
   (+0x17 -> byte 0xf) <= lvl that passes f_4d16_052d(p, &s_122b[a], id). Returns it and advances
   *idx past it; NULL when done.
   Register mirror: the original never touches CX/SI/DI, and at its call to f_4d16_052d it leaves
   AX = a*0x21, DX = 0, BX = idx offset, ES = idx segment (the callee reads/writes through those
   leftovers, so they are functionally load-bearing). push_call replicates the original's exact
   push sequence and register state; ret_success/ret_zero replicate its exit registers
   (success: DX:AX = s_0726 + old*0x34, BX/ES = idx ptr; zero: AX = DX = 0, ES = seg g_8ffe,
   BX = idx offset). The record checks also run in a byte helper (chk_pass): Watcom's C codegen
   for the far-pointer derefs used SI as a temp and pushed it in the prologue, leaving SP 2 low
   at the callee, which the deep test catches (the callee's stack-relative behaviour diverges).
   All params volatile and no locals: the compiled frame is exactly push bp / mov bp,sp.
   Segment values are passed in as aux parms (immediate seg fixups). */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern char FAR s_122b[];
extern u8 FAR g_8ffe;
extern u8 FN f_4d16_052d();
/* The two record checks, in bytes so Watcom never allocates SI/DI (its les-into-SI temp made
   the prologue push SI, shifting SP at the callee by 2 -- the deep test's last divergence).
   parm DX = seg s_0726; returns AX = 1 if level byte <= lvl and owner byte != p[0x2f], else 0.
   push dx; les bx,[bp+0xe]; mov ax,es:[bx]; mov dx,0x34; imul dx; pop dx; mov bx,ax; mov es,dx;
   les bx,es:[bx+0x17]; mov al,es:[bx+0xf]; cmp al,[bp+0xc]; ja fail;
   push dx; les bx,[bp+0xe]; mov ax,es:[bx]; mov dx,0x34; imul dx; pop dx; mov bx,ax; mov es,dx;
   les bx,es:[bx+0x1d]; mov al,es:[bx]; les bx,[bp+6]; cmp al,es:[bx+0x2f]; je fail;
   mov ax,1; jmp done; fail: xor ax,ax; done: */
u16 chk_pass(u16 seg0726);
#pragma aux chk_pass = \
  0x52 0xc4 0x5e 0x0e 0x26 0x8b 0x07 0xba 0x34 0x00 0xf7 0xea 0x5a 0x8b 0xd8 0x8e 0xc2 \
  0x26 0xc4 0x9f 0x17 0x00 0x26 0x8a 0x47 0x0f 0x3a 0x46 0x0c 0x77 0x27 \
  0x52 0xc4 0x5e 0x0e 0x26 0x8b 0x07 0xba 0x34 0x00 0xf7 0xea 0x5a 0x8b 0xd8 0x8e 0xc2 \
  0x26 0xc4 0x9f 0x1d 0x00 0x26 0x8a 0x07 0xc4 0x5e 0x06 0x26 0x3a 0x47 0x2f 0x74 0x05 \
  0xb8 0x01 0x00 0xeb 0x02 0x33 0xc0 \
  parm [dx] value [ax] modify exact [ax bx dx es sp];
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
#pragma disable_message(202)
void FAR * FN x_4d16_1beb(u8 FAR * volatile p, volatile u8 a, volatile u8 lvl, int FAR * volatile idx)
{
  while ((int)g_8ffe > *idx) {
    if (chk_pass((u16)((u32)(void FAR*)s_0726 >> 16))) {
      push_call((u16)((u32)(void FAR*)s_122b >> 16));
      if (f_4d16_052d()) {
        drop10();
        return (void FAR*)ret_success((u16)((u32)(void FAR*)s_0726 >> 16));
      }
      drop10();
    }
    (*idx)++;
  }
  return (void FAR*)ret_zero((u16)((u32)(void FAR*)&g_8ffe >> 16));
}
