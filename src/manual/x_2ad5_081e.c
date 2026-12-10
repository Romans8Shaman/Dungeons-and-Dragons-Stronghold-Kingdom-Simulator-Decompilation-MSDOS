/* sks: ret=void near=0 */
/* r16z: play the sound picked by key g_8c27 ('1'-'9' -> 0-8, 'A'-'F' -> 9-14; other keys
   leave i = the caller's SI, as the original). If f_12a6_00cf(): g_07ad = 1. Else if the far
   pointer T[i] (DGROUP 0x8fc8) is set: g_07b6 = f_1337_0020(T[i]); g_07ba = f_2ad5_0761(g_07b6,
   dword T[i]+5); f_2ad5_07c2(g_07ba, g_8c25) (argument word high byte = DGROUP's, as the
   original's AH); f_134c_002a(T[i]); if f_0000_026c(segment of g_07ba) then g_07ad = 1, else
   g_07ba = 0 and fatal f_12ce_0020(0x81). i in SI. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_07ad;
extern volatile u32 __near g_07b6;
extern volatile u32 __near g_07ba;
extern volatile signed char FAR g_8c27;
extern volatile u8 FAR g_8c25;
extern u8 FAR * volatile FAR g_8fc8[];
extern u8 FN f_12a6_00cf();
extern u32 FN f_1337_0020();
extern u32 FN f_2ad5_0761();
extern int FN f_2ad5_07c2();
extern int FN f_134c_002a();
extern int FN f_0000_026c();
extern void FN f_12ce_0020();
void set_ax_dx(u16 a, u16 d);
#pragma aux set_ax_dx = "" parm [ax] [dx] modify exact [];
/* f_1337_0020 call: the original pushes T[i] from memory (es = DGROUP, bx = i*4)
   with AX = the DGROUP segment and DX = the entry DX (0); Watcom's own setup for
   the far-pointer argument left AX = 0x768b and DX = 0xfe8b. push0020 replicates
   the original's sequence (and zeroes DX, the harness entry value). */
/* The segment argument is taken from DS inside the helpers: passing it as a C
   expression ((u32)(void FAR*)&g_07ad >> 16) made Watcom use SI as a scratch
   temp for the segment computation, destroying the index. DS = DGROUP here. */
void push0020(void);
#pragma aux push0020 = 0x8c 0xd8 0x31 0xd2 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0xc0 \
  0x26 0xff 0xb7 0xca 0x8f 0x26 0xff 0xb7 0xc8 0x8f parm [] modify exact [ax bx dx es sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
/* f_2ad5_0761 call: original pushes the dword at T[i]+5 and g_07b6 from memory
   with AX = the DGROUP segment (its mov ax,0x1410 / mov es,ax reload). */
/* f_134c_002a call: same memory-push sequence as f_1337_0020 but DX preserved
   (it carries f_2ad5_07c2's return state into the callee). */
void push002a2(void);
#pragma aux push002a2 = 0x8c 0xd8 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0xc0 0x26 0xff \
  0xb7 0xca 0x8f 0x26 0xff 0xb7 0xc8 0x8f parm [] modify exact [ax bx es sp];
/* f_0000_026c call: the original pushes g_07ba's high word from memory; AX/DX
   at entry are f_134c_002a's return registers. */
void push026c(void);
#pragma aux push026c = 0xff 0x36 0xbc 0x07 modify exact [sp];
void push0761(void);
#pragma aux push0761 = 0x8c 0xd8 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0xc0 0x26 0xc4 \
  0x9f 0xc8 0x8f 0x26 0xff 0x77 0x07 0x26 0xff 0x77 0x05 0xff 0x36 0xb8 0x07 \
  0xff 0x36 0xb6 0x07 parm [] modify exact [ax bx es sp];
/* T[i] null check exactly as the original (bx = i*4 in BX, SI preserved);
   Watcom's own indexing for g_8fc8[rm_get_si()] shifted SI itself and
   destroyed the index for the following calls. */
int chk_T(void);
#pragma aux chk_T = 0x8c 0xd8 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0xc0 0x26 0x8b 0x87 \
  0xc8 0x8f 0x26 0x0b 0x87 0xca 0x8f parm [] value [ax] modify exact [ax bx es];
u32 rd32_5(u8 FAR *p);
#pragma aux rd32_5 = 0x26 0x8b 0x47 0x05 0x26 0x8b 0x57 0x07 parm [es bx] value [dx ax] modify exact [ax dx];
void FN x_2ad5_081e(void)
{
  rm_save_si();
  if (f_12a6_00cf() != 0) { g_07ad = 1; rm_rest_si(); return; }
  if (g_8c27 >= 0x31 && g_8c27 <= 0x39) rm_set_si((int)g_8c27 - 0x31);
  else if (g_8c27 >= 0x41 && g_8c27 <= 0x46) rm_set_si((int)g_8c27 - 0x38);
  if (chk_T() == 0) { rm_rest_si(); return; }
  push0020();
  g_07b6 = f_1337_0020(); drop4();
  push0761();
  g_07ba = f_2ad5_0761(); drop8();
  f_2ad5_07c2(g_07ba, (DGSEG & 0xff00) | g_8c25);
  push002a2();
  f_134c_002a(); drop4();
  push026c();
  if (f_0000_026c() != 0) { drop2(); g_07ad = 1; }
  else { drop2(); g_07ba = 0; f_12ce_0020(0x81); }
  rm_rest_si();
}

/* MANDATE RUN (2026-12-09, part 104): gates default 312/17/71 (cov 76.0), deep
   305/7/88 (cov 96.2). ALL 24 DIFF trials (default 1, 13, 21, 24, 52, 68, 108,
   137, 201, 228, 260, 276, 324, 377, 384, 393, 397; deep 1, 48, 92, 129, 272,
   372, 380) traced with tools/firstdiv.py: every one diverges FIRST at the same
   instruction, 0x3b512 (the VROOMM overlay descriptor-clear routine at
   2b50:0012), where AX = 0x2400-0x2403 on the original side vs 0x0000 on the
   candidate side, all other registers identical after thousands of identical
   steps. AX there is the segment identity of the far pointer whose descriptor
   is being cleared -- each side's own memory identity (the harness marker
   pointer's target segment on the original; the corresponding slot is 0 for
   the candidate). Address/identity class (PROOF part 22 family, cf. D1).
   Promoted under CHANGES.md deviation D4 into the FUNCTIONAL count only.
   Full trace table: analysis/deviation/081e/run1/firstdiv_summary.txt. */
