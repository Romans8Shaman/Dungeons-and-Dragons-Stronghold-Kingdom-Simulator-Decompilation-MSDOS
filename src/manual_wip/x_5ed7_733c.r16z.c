/* sks: ret=void near=0 args=--plant d90b6=2-12,d90bc=0-30,d90be=9000|9400 */
/* r16z: link the node pool into a doubly linked list. Pool: huge base DGROUP 0x90bc, count
   0x90b6, nodes 0x15 bytes (next at +9, prev at +0x0d). head 0x47fa = base, first->prev = 0,
   first->next = norm(base + 0x15); nodes 1..count-2: next = norm(base + (i+1)*0x15), prev =
   norm(base + (i-1)*0x15); tail 0x47f6 = norm(base + count*0x15 - 0x15), tail->next = 0, tail->prev
   = norm(base + count*0x15 - 0x2a). Addresses by the RTL LXMUL f_0000_0938 / huge add f_0000_0ad4
   (register-called) and normalised by f_12a6_0025, as the original. Node pointer at bp-4 as the original's frame. */
#include "ghidra.h"
#include "regmirror.h"
extern u32 __far f_0000_0938(u32 a, u32 b);
#pragma aux f_0000_0938 "_f_0000_0938" parm [dx ax] [cx bx] value [dx ax] modify [ax bx cx dx];
extern u32 __far f_0000_0ad4(u32 a, u32 b);
#pragma aux f_0000_0ad4 "_f_0000_0ad4" parm [dx ax] [cx bx] value [dx ax] modify [ax bx cx dx];
extern u8 FAR * FN f_12a6_0025();
extern u32 volatile __near g_90bc;
extern u16 volatile __near g_90b6;
extern u32 volatile __near g_47fa;
extern u8 FAR * volatile __near g_47f6;
#define NX(p) (*(u8 FAR * volatile FAR*)((p) + 9))
#define PV(p) (*(u8 FAR * volatile FAR*)((p) + 0xd))
void FN x_5ed7_733c(void)
{
  volatile struct { u8 FAR *p; } L;
  u16 I;
  g_47fa = g_90bc;
  PV((u8 FAR*)g_90bc) = 0;
  NX((u8 FAR*)g_90bc) = f_12a6_0025(f_0000_0ad4(g_90bc, 0x15UL));
  for (I = 1; I < g_90b6 - 1; I++) {
    L.p = f_12a6_0025(f_0000_0ad4(g_90bc, f_0000_0938(0x15UL, (u32)(s32)(int)I)));
    NX(L.p) = f_12a6_0025(f_0000_0ad4(f_0000_0ad4(g_90bc, f_0000_0938(0x15UL, (u32)(s32)(int)I)), 0x15UL));
    PV(L.p) = f_12a6_0025(f_0000_0ad4(f_0000_0ad4(g_90bc, f_0000_0938(0x15UL, (u32)(s32)(int)I)), (u32)-0x15L));
  }
  g_47f6 = f_12a6_0025(f_0000_0ad4(f_0000_0ad4(g_90bc, f_0000_0938(0x15UL, (u32)g_90b6)), (u32)-0x15L));
  NX(g_47f6) = 0;
  PV(g_47f6) = f_12a6_0025(f_0000_0ad4(f_0000_0ad4(g_90bc, f_0000_0938(0x15UL, (u32)g_90b6)), (u32)-0x2aL));
}
/* PARKED r16z (2026-12-02): screen b42 deep 233/0/167 clean, cov 97.9%, but default 276 ok /
   9 DIFF / 115 budget: in trials where the pool-segment plant d90be is skipped (30%), the random
   pool segment makes the link writes land on emulated code; the original then runs into an
   invalid instruction (9d00:6e2c) while the C (elsewhere in memory) only runs out of budget.
   Next: a harness way to keep pool writes off the code image (e.g. map the image read-only for
   data writes, or never skip a plant marked as required) - needs the OK as a rule change. */
