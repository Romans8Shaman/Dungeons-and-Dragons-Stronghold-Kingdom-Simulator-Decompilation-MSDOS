/* sks: ret=al near=0 args=--budget 3000000 */
/* PARKED (2026-12-08 continuation, part 62): gates not met.
   Default screen 354 OK / 5 DIFF / 41 budget at the original 150k
   budget; all 5 DIFFs are exit-BP only, caused by the real
   f_3247_1ffe writing over this function's saved-BP slot through
   the record pointer, in ways that depend on the caller's own
   code address on the stack (the PROOF part 22 class; B contents
   at the 1ffe call verified byte-identical on both sides).
   Two blockers: (1) even with all 5 excluded, 354/400 = 88.5%
   fails the >=90% OK guard at 150k, so a budget raise is needed
   first (the 3M screen in this header was interrupted twice by
   VM replacements and never completed); (2) the official
   --ret-filter run OOM-kills on this VM at trial 85's recording
   re-run (three attempts), so the part 22 exclusion cannot be
   produced through the official path here. Retry when the
   environment can run --ret-filter, starting from the 3M screen. */
/* Manual port (2026-12-08 continuation) of x_3247_2301 (3247:2301),
   the unit-record spawn/refresh routine. Args: a1 (kept in SI),
   a2 (kept in DI), a3 byte. If g_9096 == 0 the scan is skipped.
   Scan: for i in 0..(u8)g_8ffe-1 over the 0x34-byte records in
   segment 0x1726: skip unless rec[+0x2d]==0, rec word[+0x1b]==SI
   and (rec word[+0x2b] & 0xae4)==0. On a match: rec[+0x2d]=1;
   then unless (rec[+0x11]==0 and f_1408_002f(rec word[0])!=0),
   f_3247_1d87(i)!=0 returns 1 at once; otherwise the record is
   copied into the stack block B, B[0xc]=ff, f_13d5_004d(i,0) and
   f_3247_1ffe(B, DI, 1, a3) are called and 1ffe's AL returned.
   If no record matches: if (u8)g_8ffe >= 0x18 return 0. Else
   build a fresh record in B from the g_908e:g_9090 array element
   SI (stride 0x37): memset 0x34, B[0xc]=ff, P far pointer at
   B+0x17, SI at B+0x1b, table pointer T = (0x195d,
   recP[+0xd]*0x95+0x26d6) at B+0x1d; if f_3247_288b()==0 then
   recP[+0x31] = recP[+0x32]; B[0x22] = recP[+0x32],
   B[0x21] = recP[+0x31]; flag byte B[0x35] = recP word[+0x16]&1;
   q far pointer at B+0x13 from the T entry (stride 0xc, index =
   flag): recP[+0xf] >= 0xa -> words [+0xb]/[+0xd], >= 4 ->
   [+7]/[+9], else [+3]/[+5] (offset word first, then segment);
   B[0xe] = ff; B[0x2f] = T byte[0]; B[0x11]: if q dwords at
   +0x68 and +0x58 are both nonzero -> f_1337_005c(2), elif the
   +0x68 dword is nonzero -> 1; B[4] = f_1337_005c(2)*2-1;
   B[0xf]: B[4] > 0 -> 0, B[4] < 0 -> 1, else f_1337_005c(2);
   finally f_3247_1ffe(B, DI, 0, a3), return its AL.
   The whole frame is the original's sub sp,0x3c as one byte array
   B (B[k] at [bp-(0x3c-k)]): the record occupies B+0..B+0x33, the
   flag is B[0x35], the loop index the word at B+0x36, and the P
   far pointer the words at B+0x38 (off) and B+0x3a (seg); T lives
   at B+0x1d (off) / B+0x1f (seg) and q at B+0x13 / B+0x15, all at
   odd offsets, so word access goes through byte-pointer casts
   exactly as the original's unaligned accesses. There are no
   other locals. SI/DI are the argument registers in the original,
   held in the register mirror. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern char FAR s_095d[];
#define SEGOF(s) ((u16)((u32)(void FAR *)(s) >> 16))
extern u16 FAR g_8ffe;
extern u16 FAR g_9090;
extern u16 FAR g_908e;
extern u8 FAR g_9096;
extern int FN f_3247_1d87();
extern int FN f_3247_1ffe();
extern int FN f_3247_288b();

/* Callees in the 1000/2337/2408/23d5 segments are reached
   in the flat image through unrelocated jmp stubs at the raw
   segment addresses; the FN names below use the resident
   aliases (file segment = raw - 0x1000) whose LB-relocated
   form lands exactly on those stubs: f_0000_2666/26d7 (the
   RTL memset/memcpy), f_1337_005c (the shared random byte),
   f_1408_002f, f_13d5_004d. */
extern int FN f_0000_2666();
extern int FN f_0000_26d7();
extern int FN f_1337_005c();
extern int FN f_1408_002f();
extern int FN f_13d5_004d();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,cx" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [cx] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,cx" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [cx] [dx] value [ax] modify exact [es bx];
void st8(u16 seg, u16 off, u8 v);
#pragma aux st8 = "mov es,ax" "mov bx,dx" "mov byte ptr es:[bx],cl" parm [ax] [dx] [cx] modify exact [es bx];

#define BW(k) (*(volatile u16 *)(B + (k)))
#define RECB(k) ld8(SEGOF(s_0726), (u16)(BW(0x36) * 0x34 + (k)))
#define RECW(k) ld16(SEGOF(s_0726), (u16)(BW(0x36) * 0x34 + (k)))
#define PB(k) ld8(BW(0x3a), (u16)(BW(0x38) + (k)))
#define PW(k) ld16(BW(0x3a), (u16)(BW(0x38) + (k)))
#define TB(k) ld8(BW(0x1f), (u16)(BW(0x1d) + (u16)B[0x35] * 0xc + (k)))
#define TW(k) ld16(BW(0x1f), (u16)(BW(0x1d) + (u16)B[0x35] * 0xc + (k)))
#define QB(k) ld8(BW(0x15), (u16)(BW(0x13) + (k)))
#define QW(k) ld16(BW(0x15), (u16)(BW(0x13) + (k)))

void push_memcpy(u16 seg, u16 i);
#pragma aux push_memcpy = \
  "push 0x34" \
  "mov dx, 0x34" \
  "imul dx" \
  "push cx" \
  "push ax" \
  "push ss" \
  "mov bx, bp" \
  "sub bx, 0x3c" \
  "push bx" parm [cx] [ax] modify exact [ax bx dx sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
/* tpl_fix: the original's 288b fix (3247:24a3-24ad): les bx,[bp-4];
   mov al,es:[bx+0x32]; les bx,[bp-4]; mov es:[bx+0x31],al. (The C form
   made Watcom stage the segment through SI, and any Watcom SI scratch
   use adds its own SI save above the frame, shifting B by 2.) */
void tpl_fix(void);
#pragma aux tpl_fix = 0xc4 0x5e 0xfc 0x26 0x8a 0x47 0x32 0xc4 0x5e 0xfc \
  0x26 0x88 0x47 0x31 modify exact [ax bx es];
u8 FN x_3247_2301(volatile u16 a1, volatile u16 a2, volatile u8 a3)
{
  volatile u8 B[0x3c];

  rm_save_sidi();
  rm_set_si(a1);
  rm_set_di(a2);
  if (g_9096 != 0) {
    BW(0x36) = 0;
    while ((s16)BW(0x36) < (s16)(u8)g_8ffe) {
      if (RECB(0x2d) == 0
          && RECW(0x1b) == rm_get_si()
          && (RECW(0x2b) & 0xae4) == 0) {
        st8(SEGOF(s_0726), (u16)(BW(0x36) * 0x34 + 0x2d), 1);
        if (RECB(0x11) == 0) {
          if ((u8)f_1408_002f(RECW(0)) != 0) goto copy;
        }
        if (f_3247_1d87((u8)BW(0x36)) != 0) {
          rm_rest_sidi();
          return 1;
        }
      copy:
        push_memcpy(SEGOF(s_0726), BW(0x36));
        f_0000_26d7();
        drop10();
        B[0xc] = 0xff;
        f_13d5_004d(BW(0x36), 0);
        {
          u8 r = (u8)f_3247_1ffe((void FAR *)B, rm_get_di(), 1, a3);
          rm_rest_sidi();
          return r;
        }
      }
      BW(0x36)++;
    }
  }
  if ((u8)g_8ffe >= 0x18) {
    rm_rest_sidi();
    return 0;
  }
  BW(0x3a) = g_9090;
  BW(0x38) = g_908e + (u16)(rm_get_si() * 0x37);
  f_0000_2666((void FAR *)B, 0, 0x34);
  B[0xc] = 0xff;
  BW(0x17) = BW(0x38);
  BW(0x19) = BW(0x3a);
  BW(0x1b) = rm_get_si();
  BW(0x1d) = PB(0xd) * 0x95 + 0x26d6;
  BW(0x1f) = SEGOF(s_095d);
  if (f_3247_288b() == 0) {
    tpl_fix();
  }
  B[0x22] = PB(0x32);
  B[0x21] = PB(0x31);
  B[0x35] = (PW(0x16) & 1) ? 1 : 0;
  if (PB(0xf) >= 0xa) {
    BW(0x13) = TW(0xb);
    BW(0x15) = TW(0xd);
  } else if (PB(0xf) >= 4) {
    BW(0x13) = TW(7);
    BW(0x15) = TW(9);
  } else {
    BW(0x13) = TW(3);
    BW(0x15) = TW(5);
  }
  B[0xe] = 0xff;
  B[0x2f] = ld8(BW(0x1f), BW(0x1d));
  if ((QW(0x68) | QW(0x6a)) != 0 && (QW(0x58) | QW(0x5a)) != 0) {
    B[0x11] = (u8)f_1337_005c(2);
  } else if ((QW(0x68) | QW(0x6a)) != 0) {
    B[0x11] = 1;
  }
  B[4] = (u8)((u8)f_1337_005c(2) * 2 - 1);
  if ((s8)B[4] > 0) B[0xf] = 0;
  else if ((s8)B[4] < 0) B[0xf] = 1;
  else B[0xf] = (u8)f_1337_005c(2);
  {
    u8 r = (u8)f_3247_1ffe((void FAR *)B, rm_get_di(), 0, a3);
    rm_rest_sidi();
    return r;
  }
}

/* MANDATE RUN (2026-12-09, part 113): REAL BUG FOUND AND FIXED. The
   ld8/ld16 helpers took the segment in AX, the same register as their
   return value; after an ld8 with AL = 0, Watcom constant-tracked AX
   as still holding the segment (0x1726) and skipped the reload for a
   following ld16, which then read segment 0x1700 (OWN trace of deep
   chunk5 trial 19: the sides matched different records, 73 vs 14).
   ld8/ld16 now take the segment in CX (parm [cx] [dx]). Re-gate under
   M1 chunking at the header's 3M budget (analysis/deviation/2301/
   run2/): default 350/4/46, deep 342/2/56; all 6 remaining DIFFs
   trace-proven exit-BP class (PROOF part 22). BUT the game test
   REJECTS this function: g116 with it in the manifest scores 4/16
   (maxbright 35, seq 4) -- and g116c shows the pre-fix build
   breaks the demo identically, so the draft itself diverges on real
   game data in a path the harness barely covers (chunked-gate
   coverage only 57-89%; the fresh-record build path needs
   (u8)g_8ffe < 0x18 with a valid pointer array). NOT promoted; no
   D13 was issued. Stays parked pending a root-cause of the
   real-data divergence. The segment fix above is kept: it is
   proven correct by the deep gate. */

/* MANDATE RUN (2026-12-10, part 161): REAL-DATA BUG FOUND BY DOSBOX
   BISECT AND FIXED; PROMOTED under D41. The part 113 game-test
   rejection (4/16) was bisected in DOSBox: stub (runs), scan-only
   (runs), fresh-path-only (dies), fresh-build-without-the-1ffe-commit
   (runs) -- so the commit of the freshly built record killed the
   game. Root cause: the draft hard-coded the harness's flat-image
   segment values 0x1726 / 0x195d for the record segment and the T
   table segment. Those are loader-relocated values in the original
   (0x726 / 0x95d in the file); DOSBox loads the EXE at a different
   base than the harness's LB 0x1000, so in the real EXE the fresh
   build read its T table (and formed q) from the wrong segment and
   f_3247_1ffe committed garbage. the export hit the identical class in
   x_3247_0b05 (r15, "found by the DOSBox village-screen bisect").
   Fix: SEGOF(s_0726) / SEGOF(s_095d) -- the linker supplies the true
   relocated segment in both worlds (the values are unchanged in the
   harness). Two codegen guards (push_memcpy for the scan memcpy,
   tpl_fix for the 288b template fix) keep Watcom from using SI as a
   scratch register, which would add its own SI save above the frame
   and shift B by 2 (see the header note). Re-gate under M1 chunking
   at the header's 3M budget (analysis/deviation/2301/run4/): default
   351 OK / 3 DIFF / 46 budget, deep 342 OK / 2 DIFF / 56 budget --
   the deep aggregate is part 113 run2's exactly, and all 5 DIFFs
   were re-traced in this build to the same exit-BP signature
   (first divergence at the 0x12666 thunk entry, the same pointer
   values in permuted registers; PROOF part 22 class, D41). Game
   test on the full manifest: 15/16 part 13 (g166; the test-manifest
   runs g164t/g165t identical). */
