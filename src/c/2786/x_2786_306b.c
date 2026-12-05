/* sks: ret=al near=0 */
/* r16z: can a 2x2 building go at map cell (x, y)? Out of the 148x60 map (x, y < 0 or x+1, y+1
   past the edge): g_8f90 = 2, 0. Blocked when flag bits 3 are set in the word grid g_8a09 at
   (x, y) or (x, y+1): g_8f90 = 1, 0. Otherwise the signed heights a = h[y+1][x], b = h[y+1][x+1]
   of the byte grid g_8a05: if max - min < 9, g_8f90 = 3 and 1; else 0. Registers at the
   returns (CX = min, DX = the last segment loaded) as the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_8f90;
extern u16 FAR * volatile FAR g_8a09;
extern signed char FAR * volatile FAR g_8a05;
u8 FN x_2786_306b(volatile int x, volatile int y)
{
  volatile struct { u16 u0, u2; int a, b; u16 u8, ua; int mx; } L;
  int mn;
  rm_save_sidi();
  rm_set_si(x); rm_set_di(y);
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) {
    g_8f90 = 2; rm_rest_sidi(); return 0;
  }
  if (g_8a09[y * 0x94 + x] & 3) { g_8f90 = 1; rm_set_dx(DGSEG); rm_rest_sidi(); return 0; }
  if (g_8a09[(y + 1) * 0x94 + x] & 3) { g_8f90 = 1; rm_set_dx(((u16)((u32)(void FAR*)g_8a09 >> 16))); rm_rest_sidi(); return 0; }
  L.a = g_8a05[y * 0x94 + x + 0x94];
  L.b = g_8a05[y * 0x94 + x + 0x95];
  mn = L.a; L.mx = L.a;
  if (L.b < mn) mn = L.b;
  if (L.b > L.mx) L.mx = L.b;
  if (L.mx - mn < 9) { g_8f90 = 3; rm_set_cx(mn); rm_set_dx(((u16)((u32)(void FAR*)g_8a05 >> 16))); rm_rest_sidi(); return 1; }
  rm_set_cx(mn); rm_set_dx(((u16)((u32)(void FAR*)g_8a05 >> 16)));
  rm_rest_sidi();
  return 0;
}
