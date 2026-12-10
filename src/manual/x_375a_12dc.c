/* sks: ret=al near=0 */
/* r16z: make room for `need` bytes: 1 at once when f_12f8_0039(0) succeeds. Paragraphs
   t = (need + 0x13) >> 4 (signed long shift, RTL f_0000_0a93) + g_9266; limit (DI) = t capped at
   0xffff. When an EMS/XMS pool (g_07a2 or g_079e) is set and its free count g_07a4 < t, try
   f_12f8_0039(1). Then walk the cache list g_47fa (next +9): every loaded entry (block +0x11)
   whose size +0x13 is below the limit is freed (f_375a_0718) -> 1; else the smallest one is
   remembered (size in SI, the previous best in L.prev) and g_9266 = the smallest size seen. If
   nothing was freed: none loaded -> f_12f8_0039(1) ? 1 : (g_2a4e ? 0 : fatal f_12ce_0020(0x14));
   free the smallest, g_9266 = L.prev, 1. Register mirror: smallest size in SI, limit in DI;
   locals in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_079e, FAR g_07a0, FAR g_07a2, FAR g_07a4;
extern volatile u8 __near g_2a4e;
extern u8 FAR * volatile FAR g_47fa;
extern volatile u16 FAR g_9266;
extern int FN f_12ce_0020();
extern u8 FN f_12f8_0039();
extern int FN f_375a_0718();
extern s32 __far f_0000_0a93(s32 v, u16 n);
#pragma aux f_0000_0a93 "_f_0000_0a93" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx];
#define PW(q, k) (*(volatile u16 FAR*)((q) + (k)))
#define PD(q, k) (*(void FAR * volatile FAR*)((q) + (k)))
/* Leftover mirrors (mandate session, part 155): the original's codegen leaves
   deterministic BX/DX at the f_12f8_0039 pool calls (BX = DGROUP from 375a:130a,
   DX = 0 from the xor dx,dx before the compare) and a specific AX/DX at the
   walk's f_375a_0718 call (AX = [P+0x11]|[P+0x13] from the loaded test at
   375a:13bd, DX = the current P offset left by the loop advance). Both callees
   are leftover-sensitive, so the candidate mirrors those entry states. */
void mir_pool(void);     /* mov bx, ds; xor dx, dx */
#pragma aux mir_pool = 0x8c 0xdb 0x31 0xd2 modify exact [bx dx];
void push_free_walk(void); /* les bx,[bp-4]; mov ax,es:[bx+0x11]; or ax,es:[bx+0x13];
                              mov dx,[bp-4]; push es:[bx+0x13]; push es:[bx+0x11] */
#pragma aux push_free_walk = 0xc4 0x5e 0xfc 0x26 0x8b 0x47 0x11 0x26 0x0b 0x47 0x13 \
  0x8b 0x56 0xfc 0x26 0xff 0x77 0x13 0x26 0xff 0x77 0x11 modify exact [ax bx dx es sp];
void drop4(void);        /* add sp, 4 (caller cleanup for the no-arg call below) */
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
/* The original's loop advance (375a:1439) reads BOTH next-pointer words through
   the same ES:BX before storing either. The C comma expression
   L.ps = PW(P,0xb), L.po = PW(P,9) re-evaluates P after L.ps is stored, so the
   offset is read through (new seg : old off) -- a genuine draft bug, invisible
   whenever consecutive list nodes share a segment. This aux is the original's
   exact advance sequence: les bx,[bp-4]; mov ax,es:[bx+0xb]; mov dx,es:[bx+9];
   mov [bp-2],ax; mov [bp-4],dx. */
void advance(void);
#pragma aux advance = 0xc4 0x5e 0xfc 0x26 0x8b 0x47 0x0b 0x26 0x8b 0x57 0x09 \
  0x89 0x46 0xfe 0x89 0x56 0xfc modify exact [ax bx dx es];
u8 FN x_375a_12dc(volatile u32 need)
{
  volatile struct { u8 FAR *best; u32 t; u16 prev; u8 pad, freed; u16 po, ps; } L;
#define P ((u8 FAR*)MK_FP(L.ps, L.po))
  rm_save_sidi();
  if (f_12f8_0039(0) != 0) { rm_rest_sidi(); return 1; }
  L.t = (u32)f_0000_0a93((s32)(need + 0x13), 4);
  L.t += g_9266;
  if (L.t >= 0x10000UL) rm_set_di(0xffff);
  else rm_set_di((u16)L.t);
  if ((g_07a2 | g_07a4) != 0 && (u32)g_07a4 < L.t) { mir_pool(); f_12f8_0039(1); }
  else if ((g_079e | g_07a0) != 0 && (u32)g_07a4 < L.t) { mir_pool(); f_12f8_0039(1); }
  L.prev = 0xffff;
  g_9266 = 0xffff;
  rm_set_si(0xffff);
  L.freed = 0;
  for (L.po = PW((u8 FAR*)&g_47fa, 0), L.ps = PW((u8 FAR*)&g_47fa, 2); (L.po | L.ps) != 0;
       advance()) {
    if (PD(P, 0x11) == 0) continue;
    if (PW(P, 0x13) < rm_get_di()) {
      push_free_walk();
      f_375a_0718();
      drop4();
      PD(P, 0x11) = 0;
      L.freed = 1;
      continue;
    }
    if (PW(P, 0x13) < rm_get_si()) {
      L.prev = rm_get_si();
      rm_set_si(PW(P, 0x13));
      L.best = P;
    }
    if (PW(P, 0x13) < g_9266) g_9266 = PW(P, 0x13);
  }
  if (L.freed == 0) {
    if (rm_get_si() == 0xffff) {
      if (f_12f8_0039(1) != 0) { rm_rest_sidi(); return 1; }
      if (g_2a4e != 0) { rm_rest_sidi(); return 0; }
      f_12ce_0020(0x14);
    }
    f_375a_0718(PD(L.best, 0x11));
    PD(L.best, 0x11) = 0;
    g_9266 = L.prev;
  }
  rm_rest_sidi();
  return 1;
}
/* RESOLVED (mandate part 155): the park reason (deep DIFFs after the mocked fatal
   returns) and part 133's leftover finding both traced to port defects, now fixed:
   (1) mir_pool before both pool f_12f8_0039(1) calls -- the original enters with
   BX = DGROUP, DX = 0 (375a:130a/134c), Watcom's codegen entered with them swapped;
   (2) push_free_walk at the walk's f_375a_0718 call -- the original enters with
   AX = [P+0x11]|[P+0x13] (its loaded test at 375a:13bd) and DX = the current P
   offset (loop-advance leftover); (3) advance() for the loop step -- the C comma
   expression re-read the next offset through (new seg : old off), a genuine draft
   bug invisible when consecutive nodes share a segment. Gates: default 200/0/200,
   deep 288/0/112, both FULLY CLEAN; game test g148 15/16 part 13. STRICT. */
