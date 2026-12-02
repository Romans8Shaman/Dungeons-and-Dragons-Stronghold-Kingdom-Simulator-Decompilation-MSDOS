/* sks: ret=void near=0 */
/* r16: marks record i (flag 2 in word 0x14) once, using up one point of its owner's
   counter (byte 0xa7 of the side's unit record in s_117a); ownerless (0xff) records are skipped. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern char FAR s_117a[];
void FN x_403f_1ca4(int i)
{
  u8 side;
  u8 FAR *u;
  if (g_908e[i * 0x37 + 0x1a] == 0xff) return;
  if (*(u16 FAR*)(g_908e + i * 0x37 + 0x14) & 2) return;
  side = g_908e[i * 0x37 + 0x1a];
  if ((((u8 FAR* FAR*)s_117a)[side])[0xa7] == 0) return;
  u = ((u8 FAR* FAR*)s_117a)[side];
  u[0xa7]--;
  *(u16 FAR*)(g_908e + i * 0x37 + 0x14) |= 2;
}
