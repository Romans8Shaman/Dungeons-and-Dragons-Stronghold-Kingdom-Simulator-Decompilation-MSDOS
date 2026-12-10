/* sks: ret=ax near=0 */
/* r16z: wait for a key or a click on the map view. Each new timer value (*g_015b) runs
   f_1ed2_0938; paused (g_8990) -> close (f_12de_0020(g_044a), f_1ed2_0ad1) and 0. A key
   (f_12a6_0061): close, read keys with f_1ed2_0adf until none are left, return the last one
   (trace points 0x3b / 0x35, format g_024c). A mouse event (f_12de_002f(&x, &y)) at a new
   position, or after the mouse was idle once: g_00e8 = 1 when it was not idle, close, g_00ea =
   screen pixel under the mouse (a000:y*320+x), trace point 0x36, return -1.
   Register structure (mandate part 156): the original keeps x0 in DI and the key
   result in SI (both saved at entry: sub sp,8 / push si / push di = 12 bytes below
   bp) and its callees are leftover-sensitive, so the port mirrors that structure
   with regmirror.h: rm_save_sidi/rm_rest_sidi at the boundaries, DI := g_00e4
   after the open call, SI := each f_1ed2_0adf result. The timer compare/update
   runs through tprime/tload so AX = timer high word and DX = timer low word at
   every call, exactly as the original's loads at 1ed2:0d69-0d8c leave them. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_00e4;
extern volatile u16 __near g_00e6;
extern volatile u16 __near g_00e8;
extern volatile u8 __near g_00ea;
extern volatile u32 FAR * volatile __near g_015b;
extern volatile u8 FAR g_8990;
extern volatile u16 FAR g_898e;
extern volatile u8 FAR g_0438;
extern char FAR g_044a[];
extern char __near g_024c[];
extern int FN f_12de_0025();
extern int FN f_12de_0020();
extern int FN f_12de_002f();
extern u8 FN f_12a6_0061();
extern int FN f_1ed2_0938();
extern int FN f_1ed2_0ad1();
extern int FN f_1ed2_0adf();
extern int FN f_0000_2747();
#define POINT(n) do { g_898e = (n); if (g_0438 != 0) f_0000_2747((char FAR*)g_024c, g_898e); } while (0)
/* The original stores the -1 initial `last` with immediate stores (1ed2:0d3d/0d42)
   and reaches f_12de_0025 with AX still holding its entry value; Watcom's u32
   constant store loads AX = 0xffff first. init_last emits the original's two
   immediate stores into the candidate's `last` slots (low [bp-8], high
   [bp-6] -- the restructured frame is sub sp,8 with the rm_save_sidi pushes
   below it, exactly the original's layout; re-check with wdis if it changes). */
void init_last(void);    /* mov word [bp-8], 0xffff; mov word [bp-6], 0xffff */
#pragma aux init_last = 0xc7 0x46 0xf8 0xff 0xff 0xc7 0x46 0xfa 0xff 0xff modify exact [];
/* tprime: les bx, [0x15b]; mov ax, es:[bx+2]; mov dx, es:[bx] -- the original's
   timer loads on the unchanged path, leaving AX = high, DX = low. */
void tprime(void);
#pragma aux tprime = 0xc4 0x1e 0x5b 0x01 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 \
  modify exact [ax bx dx es];
/* tload: tprime + mov [bp-6], ax; mov [bp-8], dx -- the original's timer
   update stores (1ed2:0d89/0d8c) into the candidate's `last` slots. */
void tload(void);
#pragma aux tload = 0xc4 0x1e 0x5b 0x01 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 \
  0x89 0x46 0xfa 0x89 0x56 0xf8 modify exact [ax bx dx es];
int FN x_1ed2_0d35(void)
{
  volatile u32 last;
  volatile u8 idle;
  volatile u16 y0;
  rm_save_sidi();
  init_last();
  f_12de_0025((char FAR*)g_044a);
  last = 0xffffffffUL;   /* same value init_last already stored; the C-level
                            assignment keeps the variable "assigned" for the
                            compiler (W200/-we) -- it runs after the open call,
                            where an AX clobber is unobservable (the next
                            statements reload AX before any call) */
  idle = 0;
  rm_set_di(g_00e4);
  y0 = g_00e6;
  g_00e8 = 0;
  for (;;) {
    if (*g_015b != last) {
      tload();
      f_1ed2_0938();
      if (g_8990 != 0) {
        f_12de_0020((char FAR*)g_044a);
        f_1ed2_0ad1();
        rm_rest_sidi();
        return 0;
      }
    } else tprime();
    if (f_12a6_0061() != 0) {
      POINT(0x3b);
      f_12de_0020((char FAR*)g_044a);
      f_1ed2_0ad1();
      do rm_set_si(f_1ed2_0adf()); while (f_12a6_0061() != 0);
      POINT(0x35);
      { int rv = rm_get_si(); rm_rest_sidi(); return rv; }
    }
    if (f_12de_002f((u16 FAR*)&g_00e4, (u16 FAR*)&g_00e6) == 0) {
      idle = 1;
      continue;
    }
    if (idle == 0 && rm_get_di() == g_00e4 && y0 == g_00e6) continue;
    if (idle == 0) g_00e8 = 1;
    f_12de_0020((char FAR*)g_044a);
    g_00ea = *(u8 FAR*)MK_FP(0xa000, (u16)(g_00e6 * 0x140 + g_00e4));
    f_1ed2_0ad1();
    POINT(0x36);
    rm_rest_sidi();
    return -1;
  }
}
/* RESOLVED (mandate part 156): the deep DIFFs (byte swaps between stack and
   DGROUP, SI/DI differing) were the port's register structure, not a layout
   mystery: every traced DIFF trial diverged first at a callee entry where the
   candidate's leftovers differed from the original's register variables --
   AX = 0xffff at the f_12de_0025 open call (the u32 -1 store), then SI/DI
   swapped at f_1ed2_0938 (original: DI = x0, SI = entry/key value; Watcom had
   x0 in SI and the key result in a frame slot). The restructure above mirrors
   the original's structure (regmirror save/set/rest, timer loads via
   tprime/tload). Gates: default 200/0/200, deep 212/0/188, both FULLY CLEAN;
   game test g149 15/16 part 13. STRICT. */
