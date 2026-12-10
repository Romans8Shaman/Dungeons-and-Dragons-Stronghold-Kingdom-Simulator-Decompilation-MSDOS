/* sks: ret=dxax near=0 args=--plant d9088=0-4e */
/* r16z: take the next 0xb0-byte block from the pool g_908a:g_908c (index g_9088++, fatal
   f_12ce_0020(0x36) at 0x4f; the local is then left unset, as in the original), normalised by
   f_12a6_0025, cleared (f_0000_2642(p, 0xb0, 0)). For each of the n 0x1e-byte entries e of list
   until one with e[0x1b] == 0: slot t = e[0]: p[t] (far pointers) = e; then e[0x1b] calls of
   f_13ed_0020(), the first one's result stored as the long at p + t*4 + 0x58. Returns p.
   Register mirror: entry index in DI and call counter in SI as in the original; locals one struct
   in the original's frame layout.
   Test header: --plant g_9088 = 0..0x4e, so the pool path runs. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_9088;
extern volatile u16 FAR g_908a;
extern volatile u16 FAR g_908c;
extern u8 FAR * FN f_12a6_0025();
extern int FN f_12ce_0020();
extern int FN f_0000_2642();
extern u32 FN f_13ed_0020();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
/* The original's f_12a6_0025 call sequence: mov dx,0xb0 / imul dx (AX = k, so DX:AX = k*0xb0),
   mov dx, [0x908a] / add dx, ax, push [0x908c] / push dx - so at the call AX = the product's
   low word and DX = g_908a + that word. Watcom's MK_FP argument evaluation left AX = the
   offset and DX = garbage (firstdiv deep trial 21). push0025k replicates the sequence
   (DS-relative pool reads, as DS is DGROUP on both sides); the C call follows with no args. */
void push0025k(u16 k);
#pragma aux push0025k = 0xba 0xb0 0x00 0xf7 0xea 0x8b 0x16 0x8a 0x90 0x03 0xd0 \
  0xff 0x36 0x8c 0x90 0x52 parm [ax] modify exact [ax dx sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
/* The original reaches every f_13ed_0020 call through its compare sequence at 0x8c5:
   mov ax,di / mov dx,0x1e / imul dx / les bx,[bp+6] / add bx,ax / mov al,es:[bx+0x1b] /
   mov ah,0 - so at the call AX = the entry's count byte and DX = the high word of
   i*0x1e. Watcom's C condition loaded the count into DX instead (firstdiv deep trial 21:
   orig AX=0x24 DX=0, ours AX=0 DX=0x24 at the first f_13ed_0020 call). pin0020 runs the
   register part of that sequence (ES:BX still points at the entry from the condition's
   own load) immediately before the call. An earlier version that re-ran the whole load
   for the condition (cnt_and_pin) fixed the same leak but perturbed the wild trials
   (341/7 default), so the pin is kept minimal. The pin ends with or si,si: in the
   original that is the last flag-setting instruction before both call sites, and the
   callee's wild trajectories are flag-sensitive (with the imul's flags last, 4 wild
   default trials diverged at 344/4). */
void pin0020(void);
#pragma aux pin0020 = 0x8b 0xc7 0xba 0x1e 0x00 0xf7 0xea 0x26 0x8a 0x47 0x1b 0xb4 0x00 \
  0x0b 0xf6 modify exact [ax dx];
#define E(o) (*(volatile u8 FAR*)(list + rm_get_di() * 0x1e + (o)))
u8 FAR * FN x_3aff_07d3(u8 FAR * volatile list, volatile u16 n)
{
  volatile struct { u8 FAR *p; u16 t; } L;
  u32 r;
  rm_save_sidi();
  if (g_9088 < 0x4f) {
    u16 k = g_9088++;
    push0025k(k); L.p = f_12a6_0025(); drop4();
  } else f_12ce_0020(0x36);
  f_0000_2642(((volatile u16 *)&L.p)[0], ((volatile u16 *)&L.p)[1], 0xb0, 0);   /* pushed from the frame, DX untouched */
  for (rm_set_di(0); rm_get_di() < n; inc_di()) {
    if (E(0x1b) == 0) break;
    L.t = E(0);
    ((u8 FAR * FAR*)L.p)[L.t] = list + rm_get_di() * 0x1e;
    for (rm_set_si(0); E(0x1b) > rm_get_si(); inc_si()) {
      if (rm_get_si() == 0) {
        pin0020();
        r = f_13ed_0020();
        *(u32 FAR*)(L.p + L.t * 4 + 0x58) = r;
      } else { pin0020(); f_13ed_0020(); }
    }
  }
  rm_rest_sidi();
  return L.p;
}

/* PARKED (2026-12-07 continuation): with push0025k the pool path is exact and default is
   348/0/52; deep is 334/3/63, all three DIFFs the AX/DX leak at the f_13ed_0020 calls
   (orig AX = count byte, DX = (i*0x1e) high word; Watcom's condition leaves AX = SI,
   DX = count). pin0020 (kept above, unused) fixes that leak, but every variant of the
   pin perturbed the wild trials (n = 0xffff, list in random memory, the callee
   overwrites the list as it goes): default fell to 344/4 and the deep DIFFs became
   wild-trial divergences instead. The original park reason (fatal-path DX) was
   traced and is part of the same wild class. Not counted.
   MANDATE RUN (2026-12-09, part 103): pin0020 enabled before both f_13ed_0020 call
   sites (inside each branch, immediately before the call -- a single pin before the
   branch is clobbered by rm_get_si). The deep AX/DX leak is gone. Gates: default
   344/4/52, deep 334/3/63. ALL 7 DIFF trials (default 35, 72, 98, 203; deep 88, 196,
   219) were traced with tools/firstdiv.py: in every one the candidate's ENTIRE
   out-of-function trace is register-identical to the original's prefix; the only
   difference is that the original's runaway trajectory inside the f_13ed_0020 /
   f_5ed7_0000 chain (over a random-memory list with n up to 65535, callees writing
   through wild pointers, incl. over the list and the stack) continues longer.
   --ret-filter excludes 0, --stk-filter (deep) excludes only 1 unrelated trial.
   Promoted under CHANGES.md deviation D3 into the FUNCTIONAL count only. */
