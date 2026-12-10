/* sks: ret=void near=0 args=--plant d9097=1-8,d908e=0,d9090=8000,d899f=2-1f,d899d=0-7,a80000=0-1f,a80002=0-7,a80037=0-1f,a80039=0-7,a8006e=0-1f,a80070=0-7,a800a5=0-1f,a800a7=0-7,a800dc=0-1f,a800de=0-7,a80113=0-1f,a80115=0-7,a8014a=0-1f,a8014c=0-7,a80181=0-1f,a80183=0-7 */
/* PARKED (2026-12-07 continuation): default clean 192/0/208. Deep at the standard
   budget was 190/2/208 after two fixes made here (CX pushed around the bound checks --
   the original never touches CX and Watcom parked g_899f-2 there; DX pinned to DGROUP
   before the final call when the loop ran). Both remaining standard-budget DIFFs are
   budget races in chaotic trials (in deep the record segment plant does not hold, so
   sprintf wanders random strings). With --budget 1000000 on both sides deep improves
   to 296/1/103, but the one DIFF (trial 169) is structural: deep inside f_59bd_11d2's
   chain, code at 0x1ea5:0x000b reads the return offset of the 11d2 call off the stack
   (orig 0x11cc, ours the scratch link offset) and uses it as data -- the caller's own
   code address leaks into execution, the part-50 / x_2ad5_081e class, and the reading
   instruction is inside a known function so the part-22 ret-filter cannot exclude it.
   Not counted. */
/* r16z: cycle the type of every record (0x37 bytes, far g_908e) at x in [g_899f-2,
   g_899f+1] (unsigned) and y == g_899d: type byte +0x0d += 1, wrapping to 0 at >= 0x2a, and show
   its name (sprintf f_1337_007a of DS:0x6f33 with the long at s_095d:(type*0x95 + 0x26fa) into an
   80-byte local, f_12c4_003e). Then clear g_00d9 and g_9096 and call f_59bd_11d2(1).
   Test: record count planted at random 0..0x21c (the game's limit; 403f compares with 0x21c). */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern volatile u16 __near g_899d;
extern volatile u16 __near g_899f;
extern volatile u8 FAR g_00d9;
extern volatile u8 FAR g_9096;
extern char FAR s_095d[];
extern long FN f_1337_007a();
extern int FN f_12c4_003e();
extern int FN f_59bd_11d2();
u16 ld_899f(void);   /* mov dx,[899fh] (DS-relative g_899f) into DX, so no CX temp */
#pragma aux ld_899f = 0x8b 0x16 0x9f 0x89 value [dx] modify exact [dx];
/* The original never touches CX; Watcom parked the g_899f-2 bound in CX, and the deep
   test sees it inside the callees (firstdiv trial 61: CX = 0x000c vs the entry 0 at the
   first callee). CX is pushed around the two bound checks and popped before any call,
   so SP and CX at the calls match the original. */
void push_cx(void);
#pragma aux push_cx = 0x51 modify exact [sp];
void pop_cx(void);
#pragma aux pop_cx = 0x59 modify exact [sp];
void FN x_59bd_108a(void)
{
  char buf[0x50];
  uint i;
  for (i = 0; i < g_9097; i++) {
    u16 v;
    /* the cell bound first, then the record (les): no CX temp, which f_59bd_11d2 would see */
    push_cx();
    v = ld_899f() - 2;
    if (v > *(u16 FAR*)(g_908e + i * 0x37)) { pop_cx(); continue; }
    v = ld_899f() + 1;
    if (v < *(u16 FAR*)(g_908e + i * 0x37)) { pop_cx(); continue; }
    pop_cx();
    if (*(u16 FAR*)(g_908e + i * 0x37 + 2) != g_899d) continue;
    g_908e[i * 0x37 + 0xd]++;
    if (g_908e[i * 0x37 + 0xd] >= 0x2a) g_908e[i * 0x37 + 0xd] = 0;
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)MK_FP(DGSEG, 0x6f33),
                            *(long FAR*)(s_095d + (u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26fa)));
  }
  g_00d9 = 0;
  g_9096 = 0;
  /* Every pass through the original's loop body leaves DX = 0x2410 (DGROUP) from its
     mov dx,0x2410 / mov es,dx pairs, and f_59bd_11d2's wild trajectories read it; pin
     it when the loop ran at least once (with zero iterations the original keeps the
     entry DX, and so do we). */
  if (i != 0) rm_set_dx(DGSEG);
  f_59bd_11d2(1);
}

/* MANDATE RUN (2026-12-09, part 111): default gate fully clean at 100%
   coverage (192/0/208); deep 190/2/208, both DIFFs traced to the
   callee's int 16h boundary / layout-dependent memory reads, not this
   function's logic (analysis/deviation/108a/run1/). Promoted under
   CHANGES.md deviation D11 into the FUNCTIONAL count only. */
