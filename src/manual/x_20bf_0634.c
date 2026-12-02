/* sks: ret=ax near=0 args= */
/* r16z: draw as many characters of s (up to NUL or '\n') as fit: starting at x = g_042c,
   add each glyph width (font byte +0xa1+ch) while x + w <= lim + 1 (unsigned); then draw those n
   characters with f_20bf_028c(ch, font, colour) and return n. Register-exact second loop: index in
   SI, and the colour and character are pushed as whole AX words after mov al,.. (AH left over), as
   in the original, so the callee argument words match. Locals as in the original (bp-4, bp-2). */
#include "ghidra.h"
#pragma disable_message(202)
extern u16 __near g_042c;
extern int FN f_20bf_028c();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void set_di(u16);       /* the original keeps x in DI, which the callee sees */
#pragma aux set_di = 0x8b 0xf8 parm [ax] modify exact [];
void push_cx(void);     /* the original never touches CX: keep the caller's CX for the callee */
#pragma aux push_cx = 0x51 modify exact [sp];
void pop_cx(void);
#pragma aux pop_cx = 0x59 modify exact [cx sp];
void start2(void);      /* mov ax,[bp-4]; mov [bp-2],ax; xor si,si */
#pragma aux start2 = 0x8b 0x46 0xfc 0x89 0x46 0xfe 0x33 0xf6 modify exact [ax];
u16 si_lt_n(void);      /* cmp si,[bp-2]; sbb bx,bx */
#pragma aux si_lt_n = 0x3b 0x76 0xfe 0x1b 0xdb value [bx] modify exact [bx];
void push_args(void);   /* mov al,[bp+10h]; push ax; push [bp+0ch]; push [bp+0ah]; les bx,[bp+6]; mov al,es:[bx+si]; push ax */
#pragma aux push_args = 0x8a 0x46 0x10 0x50 0xff 0x76 0x0c 0xff 0x76 0x0a 0xc4 0x5e 0x06 0x26 0x8a 0x00 0x50 modify exact [ax bx es sp];
void drop8_inc(void);   /* add sp,8; inc si */
#pragma aux drop8_inc = 0x83 0xc4 0x08 0x46 modify exact [sp];
u16 FN x_20bf_0634(u8 FAR *s, u8 FAR *font, u16 lim, u8 colour)
{
  volatile struct { int n4; int n2; } l;
  int i;
  u16 x;
  save_sidi();
  push_cx();
  if (s[0] == 0) { pop_cx(); rest_sidi(); return 0; }
  l.n2 = 0;
  l.n4 = 0;
  x = g_042c;
  for (i = 0; s[i] != 0 && s[i] != '\n' && x + font[s[i] + 0xa1] <= lim + 1; i++) {
    l.n4 = i + 1;
    x += font[s[i] + 0xa1];
  }
  set_di(x);
  pop_cx();
  start2();
  while (si_lt_n()) {
    push_args(); f_20bf_028c(); drop8_inc();
  }
  rest_sidi();
  return l.n2;
}
