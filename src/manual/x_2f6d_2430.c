/* sks: ret=void near=0 args= */
/* r16z: step unit u (far: x +0, y +2) one cell. dir 0xff: start at a random direction
   (f_1337_005c(4)) and try the 4 directions in turn with f_2f6d_23ab(&x, y, dir, side) (side =
   type flag s_095d:(type*0x95 + 0x26d6)); give up if none is free. Else the direction is reversed
   (dir ^ 2). Then y += dy[dir] (DS:0x889), x = f_136f_0066(x + dx[dir] (DS:0x885), y), then
   f_2f6d_0c2a() and g_8ffd = 1. Register-exact try call: the byte arguments are pushed as whole AX
   words after mov al,.. (AH left over), as in the original. Locals as in the original. */
#include "ghidra.h"
#pragma disable_message(202)
extern char FAR s_095d[];
extern volatile u8 FAR g_8ffd;
extern char __near g_0889[];
extern char __near g_0885[];
extern u8 FN f_1337_005c();
extern char FN f_2f6d_23ab();
extern int FN f_136f_0066();
extern int FN f_2f6d_0c2a();
/* mov al,[bp-8]; push ax; mov al,[bp+0ah]; push ax; les bx,[bp+6]; push es:[bx+2]; push ss;
   lea ax,[bp-6]; push ax */
void push_try(void);
#pragma aux push_try = 0x8a 0x46 0xf8 0x50 0x8a 0x46 0x0a 0x50 0xc4 0x5e 0x06 0x26 0xff 0x77 0x02 \
  0x16 0x8d 0x46 0xfa 0x50 modify exact [ax bx es sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void FN x_2f6d_2430(int FAR * volatile u, volatile u8 dir)
{
  volatile struct { u8 side; u8 start; int x; int y0; int x0; } l;
  l.side = s_095d[(u16)((u8 FAR*)u)[0xd] * 0x95 + 0x26d6];
  if (dir == 0xff) {
    dir = f_1337_005c(4);
    l.start = dir;
    for (;;) {
      l.x = u[0];
      push_try(); f_2f6d_23ab(); drop10();
      if (rd_al() == 0) break;
      dir = (dir + 1) & 3;
      if (dir == l.start) return;
    }
  } else {
    l.x = u[0];
    dir ^= 2;
  }
  l.x0 = u[0];
  l.y0 = u[1];
  u[1] += g_0889[dir];
  u[0] = f_136f_0066(l.x + g_0885[dir], u[1]);
  f_2f6d_0c2a();
  g_8ffd = 1;
}
