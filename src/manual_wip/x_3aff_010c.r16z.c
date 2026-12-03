/* sks: ret=void near=0 args=--plant !d47fa=0|10|40,!d47fc=9000|9100,!d47f6=0|10|40,!d47f8=9000|9100,f900000100=0,f910000100=0,a90019=0|40,a9001b=9000,a90049=0|60,a9004b=9000|0,a9004d=10|0,a9004f=9000,a90015=0-ffff,a90011=0-ffff,a90041=0-ffff,a90045=1-400 */
/* r16z: debug dump of the node pool lists: walk the list from DGROUP 0x47fa (next at +9)
   and print each node with printf f_0000_2747("<4802>", node, index, dword +5, dword +1,
   dword +0x11), then the count ("<481d>") and f_12bb_007a; the same for the list from 0x47f6
   (link at +0x0d) with "<4829>" / "<4847>". Register mirror: index in SI; node pointer at bp-4. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile __near g_47fa;
extern u8 FAR * volatile __near g_47f6;
extern char __near g_4802[];
extern char __near g_481d[];
extern char __near g_4829[];
extern char __near g_4847[];
extern int FN f_0000_2747();
/* printf entered with the original's leftover AX = node.lo | node.hi (the loop test) and DX =
   node.lo (it can reach the output path); the count printf gets BX = the last node's offset as the
   original leaves it (BX untouched when the list is empty) */
extern int __far f_2747r(u16 axv, u16 dxv, char FAR *fmt, void FAR *p, u16 i, u32 a, u32 b, u32 c);
#pragma aux f_2747r "_f_0000_2747" parm caller [ax] [dx] modify [ax bx cx dx es];
extern int __far f_2747b(u16 axv, u16 dxv, u16 bxv, char FAR *fmt, u16 n);
#pragma aux f_2747b "_f_0000_2747" parm caller [ax] [dx] [bx] modify [ax bx cx dx es];
extern int __far f_2747c(u16 axv, u16 dxv, char FAR *fmt, u16 n);
#pragma aux f_2747c "_f_0000_2747" parm caller [ax] [dx] modify [ax bx cx dx es];
extern int FN f_12bb_007a();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define D(p, o) (*(volatile u32 FAR*)((p) + (o)))
#define LW(k) (((volatile u16*)&L.p)[k])
#define NEXT(o) do { u16 a_ = *(volatile u16 FAR*)(L.p + (o) + 2); LW(0) = *(volatile u16 FAR*)(L.p + (o)); LW(1) = a_; } while (0)
void FN x_3aff_010c(void)
{
  volatile struct { u8 FAR *p; } L;
  rm_save_si();
  rm_set_si(0);
  L.p = g_47fa;
  if ((LW(0) | LW(1)) != 0) {
    for (;;) {
      f_2747r(LW(0) | LW(1), LW(0), (char FAR*)g_4802, L.p, rm_get_si(), D(L.p, 5), D(L.p, 1), D(L.p, 0x11));
      inc_si();
      if ((*(volatile u16 FAR*)(L.p + 9) | *(volatile u16 FAR*)(L.p + 9 + 2)) == 0) break;
      NEXT(9);
    }
    f_2747b(0, 0, LW(0), (char FAR*)g_481d, rm_get_si());
    NEXT(9);
  } else f_2747c(0, 0, (char FAR*)g_481d, rm_get_si());
  f_12bb_007a();
  rm_set_si(0);
  L.p = g_47f6;
  if ((LW(0) | LW(1)) != 0) {
    for (;;) {
      f_2747r(LW(0) | LW(1), LW(0), (char FAR*)g_4829, L.p, rm_get_si(), D(L.p, 5), D(L.p, 1), D(L.p, 0x11));
      inc_si();
      if ((*(volatile u16 FAR*)(L.p + 0xd) | *(volatile u16 FAR*)(L.p + 0xd + 2)) == 0) break;
      NEXT(0xd);
    }
    f_2747b(0, 0, LW(0), (char FAR*)g_4847, rm_get_si());
    NEXT(0xd);
  } else f_2747c(0, 0, (char FAR*)g_4847, rm_get_si());
  f_12bb_007a();
  rm_rest_si();
}
/* PARKED r16z (19:16 ET): debug list dump (printf). Needs the original's leftover registers at the
   printf calls: AX = node.lo|node.hi, DX = node.lo (fixed with register-parm aliases f_2747r/c:
   40 trials 36 ok / 4 DIFF), and BX = last node offset at the count printf (f_12bb_007a then reads
   BX via int 16h). This version (BX via f_2747b and a restructured loop) makes Watcom use SI as a
   temporary -> 40/40 DIFF. Next: keep the f_2747r version and pass BX with an inline helper that
   loads it from [bp-4] right before the call (no C temporary). Plants: required list heads in
   9000/9100 with planted chains (see header). */
