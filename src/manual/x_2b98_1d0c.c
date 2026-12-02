/* sks: ret=void near=0 */
/* r16: animation step: while g_896c is on and frame g_015f is 1..4, draws frame g_015f
   (far image table at DGROUP:8b71) at (g_897e + 320 * g_897c) on surface g_8ff7, then advances
   the frame, wrapping 5 -> 0. (The r7 C read g_015f as signed and the table without DGROUP.) */
#include "ghidra.h"
extern u8 FAR g_015f;
extern u8 FAR g_896c;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern u16 FAR g_8ff7;
extern void FAR * FAR g_8b71[];
extern void FN f_12d3_002a();
void FN x_2b98_1d0c(void)
{
  if (g_896c == 0 || g_015f == 0 || g_015f > 4) return;
  f_12d3_002a(g_8b71[g_015f], g_897e + g_897c * 0x140, g_8ff7);
  g_015f++;
  if (g_015f > 4) g_015f = 0;
}
