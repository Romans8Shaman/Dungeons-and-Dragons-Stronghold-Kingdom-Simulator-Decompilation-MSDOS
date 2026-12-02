/* sks: ret=al near=0 args= */
/* r16z: nearest unit of another side. Among the g_8ffe units (0x34 bytes in s_0726) whose
   side byte +0x2f differs from u->side, find the smallest Manhattan distance |dx|+|dy| (unsigned
   compare) to unit u (far, x +0, y +2); the dist pointer gets it (0xffff if none), sx/sy get the signs of dx,
   dy from f_12da_002f. Returns 1 if one was found. The auto C read u through s_0726. */
#include "ghidra.h"
extern char FAR s_0726[];
extern u8 __near g_8ffe;
extern int FN f_12da_002f();
u8 FN x_2b98_093e(int FAR *u, int FAR *sx, int FAR *sy, u16 FAR *dist)
{
  volatile u8 v[2];
  u16 d;
  v[1] = ((u8 FAR*)u)[0x2f];
  *dist = 0xffff;
  for (v[0] = 0; v[0] < g_8ffe; v[0]++) {
    int FAR *e;
    int a, b;
    if ((u8)s_0726[(u16)v[0] * 0x34 + 0x2f] == v[1]) continue;
    e = (int FAR*)(s_0726 + (u16)v[0] * 0x34);
    a = e[0] - u[0]; if (a < 0) a = -a;
    b = ((int FAR*)(s_0726 + (u16)v[0] * 0x34))[1] - u[1]; if (b < 0) b = -b;
    d = a + b;
    if (*dist <= d) continue;
    *dist = d;
    *sx = f_12da_002f(((int FAR*)(s_0726 + (u16)v[0] * 0x34))[0] - u[0]);
    *sy = f_12da_002f(((int FAR*)(s_0726 + (u16)v[0] * 0x34))[1] - u[1]);
  }
  return *dist != 0xffff;
}
