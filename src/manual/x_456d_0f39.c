/* sks: ret=void near=0 args= */
/* r16z: recompute the 4 direction bits of map cell (x, y) (148 x 60 words, far g_8a09):
   clear bits 4-7, then for d = 0..3 set bit 4+d if f_456d_0af5(x, y, d) and bit 8+d if
   f_456d_0cdf(x, y, d). The auto C used DS instead of the far pointer. Register-exact helpers: x/y
   live in SI/DI, and d is pushed as the whole AX after mov al,[bp-1] (AH left over), as in the
   original, so the callee argument words match. */
#include "ghidra.h"
#pragma disable_message(202)
extern u8 FAR * FAR g_8a09;
extern char FN f_456d_0af5();
extern char FN f_456d_0cdf();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void load_sidi(void);   /* mov si,[bp+6]; mov di,[bp+8] */
#pragma aux load_sidi = 0x8b 0x76 0x06 0x8b 0x7e 0x08 modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 get_di(void);
#pragma aux get_di = 0x8b 0xc7 value [ax] modify exact [ax];
/* ADDR: mov ax,di; mov dx,0x128; imul dx; les bx,es:[0x8a09]; add bx,ax; mov ax,si; shl ax,1; add bx,ax */
#define ADDR 0x8b 0xc7 0xba 0x28 0x01 0xf7 0xea 0x26 0xc4 0x1e 0x09 0x8a 0x03 0xd8 0x8b 0xc6 0xd1 0xe0 0x03 0xd8
void clr_cell(u16 es);  /* ADDR; and word es:[bx],0xff0f */
#pragma aux clr_cell = ADDR 0x26 0x81 0x27 0x0f 0xff parm [es] modify exact [ax bx dx es];
void or_cell(u16 es, u16 bit);  /* mov ax,bit; mov cl,[bp-1]; shl ax,cl; push ax; ADDR; pop ax; or es:[bx],ax */
#pragma aux or_cell = 0x8a 0x4e 0xff 0xd3 0xe0 0x50 ADDR 0x58 0x26 0x09 0x07 parm [es] [ax] modify exact [ax bx cx dx es];
void push_args(void);   /* mov al,[bp-1]; push ax; push di; push si */
#pragma aux push_args = 0x8a 0x46 0xff 0x50 0x57 0x56 modify exact [ax sp];
void drop6(void);
#pragma aux drop6 = 0x83 0xc4 0x06 modify exact [sp];
char rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void FN x_456d_0f39(int x, int y)
{
  volatile u8 v[2];
  save_sidi();
  load_sidi();
  if ((int)get_si() >= 0x94) goto out;
  if ((int)get_si() < 0) goto out;
  if ((int)get_di() >= 0x3c) goto out;
  if ((int)get_di() < 0) goto out;
  clr_cell(DGSEG);
  for (v[1] = 0; v[1] < 4; v[1]++) {
    push_args(); f_456d_0af5(); drop6();
    if (rd_al()) or_cell(DGSEG, 0x10);
    push_args(); f_456d_0cdf(); drop6();
    if (rd_al()) or_cell(DGSEG, 0x100);
  }
out:
  rest_sidi();
}
