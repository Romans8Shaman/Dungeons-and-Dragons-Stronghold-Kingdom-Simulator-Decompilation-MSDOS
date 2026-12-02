/* sks: ret=al near=0 */
/* r16z: unit u is hit (by unit a, may be 0). Already dying (+0x24 == 2) -> 0. If a's type
   side equals a's side byte +0x2f, f_59bd_016b(u's stats, 1, a's stats) (credit). If u's stat
   +0x0e is 0 or == 1 (mod 16), u has any of flags 0xae4, or its type has flag 4 (+0x3e): it dies
   (+0x21 = 0, +0x23 = 10, +0x24 = 2); else it is stunned (+0x21 = type's +0x3b, +0x23 = 6,
   +0x24 = 1); word +6 = 0 either way. Then f_12ff_0034(u), f_137f_002a(side of record u+0x1b), and
   unless u has flags 0xae4, f_59bd_01e7(u) and 1. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern int FN f_59bd_016b();
extern int FN f_12ff_0034();
extern int FN f_137f_002a();
extern int FN f_59bd_01e7();
#define OBJ(p) (*(u8 FAR* FAR*)((p) + 0x1d))
#define STAT(p) (*(u8 FAR* FAR*)((p) + 0x17))
u8 FN x_59bd_063f(u8 FAR * volatile a, u8 FAR * volatile u)
{
  if (u[0x24] == 2) return 0;
  if (a != 0 && OBJ(a)[0] == a[0x2f]) f_59bd_016b(STAT(u), 1, STAT(a));
  if (STAT(u)[0xe] == 0 || STAT(u)[0xe] % 16 == 1 || (*(u16 FAR*)(u + 0x2b) & 0xae4)
      || (*(u16 FAR*)(OBJ(u) + 0x3e) & 4)) {
    u[0x21] = 0;
    u[0x23] = 0xa;
    u[0x24] = 2;
    *(u16 FAR*)(u + 6) = 0;
  } else {
    u[0x21] = OBJ(u)[0x3b];
    u[0x23] = 6;
    u[0x24] = 1;
    *(u16 FAR*)(u + 6) = 0;
  }
  f_12ff_0034(u);
  f_137f_002a(g_908e[*(u16 FAR*)(u + 0x1b) * 0x37 + 0x1a]);
  if (*(u16 FAR*)(u + 0x2b) & 0xae4) return 0;
  f_59bd_01e7(u);
  return 1;
}
/* PARKED r16z: deep 1 DIFF: callee f_137f_002a path does DOS write (int 21h AH=40h) of a stack buffer; DX differs by our SI/DI save depth (4 bytes). Watcom always uses SI here. */
