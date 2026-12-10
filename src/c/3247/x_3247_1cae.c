/* sks: ret=void near=0 args= */
/* r16z draft, continued 2026-12-07: for each of n 30-byte entries in q, take list
   k = q[i*0x1e] of base (far list heads at base + 0x58 + k*4) and pass every node to
   f_134c_0025 after cutting its far next link (+1); the result for the first node becomes
   the new list head.
   Register mirror (firstdiv, default trial 31): the original keeps i in DI and k in SI,
   p and nx in a 10-byte frame (p at [bp-6], nx at [bp-0xa], first flag at [bp-1]), and at
   every f_134c_0025 call it arrives with AX = nx seg, DX = nx off (the loads of nx are the
   last register writes), ES = p seg, BX = p off, CX = the entry leftover. The plain C
   left AX = a segment temp, SI = nx seg, CX = p seg and a 6-byte-shallower stack
   (339/4/57 default, 310/4/86 deep). This version mirrors SI/DI and keeps every value in a
   volatile 10-byte frame struct in the original's layout (nx at [bp-0xa], p at [bp-6],
   first at [bp-1]). The calls go through push0025, which replicates the original's exact
   sequence (push [bp-4] / push [bp-6] / mov ax,[bp-8] / mov dx,[bp-0xa]) - a C-level pin
   before the call does not survive, because Watcom loads the far-pointer argument into
   DX:AX after it (wdis). The first node's result is stored to the head slot by store_head,
   the original's own push/pop sequence, so CX stays at the entry leftover (Watcom's C
   store cached the result in CX). */
#include "ghidra.h"
#include "regmirror.h"
extern void FAR * FN f_134c_0025();
/* push word [bp-4] ; push word [bp-6] ; mov ax, [bp-8] ; mov dx, [bp-0xa] ;
   mov bx, [bp-6]  (mandate fix, part 132: the original reaches f_134c_0025
   with BX = p_off -- its nx loads go to AX/DX only -- while Watcom's nx load
   sequence left BX = nx_hi; the callee chain reads BX on some paths) */
void push0025(void);
#pragma aux push0025 = 0xff 0x76 0xfc 0xff 0x76 0xfa 0x8b 0x46 0xf8 0x8b 0x56 0xf6 \
  0x8b 0x5e 0xfa modify exact [ax bx dx sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
/* mov bx,si ; shl bx,2 ; mov es,[bp+8] ; push ax ; push dx ; push bx ; mov bx,[bp+6] ;
   pop ax ; add bx,ax ; pop ax ; mov es:[bx+0x5a],ax ; pop ax ; mov es:[bx+0x58],ax */
void store_head(void);
#pragma aux store_head = 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0x46 0x08 0x50 0x52 0x53 \
  0x8b 0x5e 0x06 0x58 0x03 0xd8 0x58 0x26 0x89 0x47 0x5a 0x58 0x26 0x89 0x47 0x58 \
  modify exact [ax bx es sp];
void FN x_3247_1cae(u8 FAR *base, u8 FAR *q, volatile int n)
{
  volatile struct { u16 nx_lo, nx_hi, p_lo, p_hi; u8 gap; u8 first; } L;
  rm_save_sidi();
  rm_set_di(0);
  while ((int)(short)rm_get_di() < n) {
    rm_set_si(q[(u16)rm_get_di() * 0x1e]);
    if (*(void FAR * FAR*)(base + rm_get_si() * 4 + 0x58) == 0) { rm_set_di(rm_get_di() + 1); continue; }
    { void FAR *h = *(void FAR * FAR*)(base + rm_get_si() * 4 + 0x58);
      L.p_lo = (u16)(u32)h; L.p_hi = (u16)((u32)h >> 16); }
    L.first = 1;
    for (;;) {
      { void FAR *x = *(void FAR * FAR*)((u8 FAR *)(((u32)L.p_hi << 16) | L.p_lo) + 1);
        L.nx_lo = (u16)(u32)x; L.nx_hi = (u16)((u32)x >> 16); }
      *(void FAR * FAR*)((u8 FAR *)(((u32)L.p_hi << 16) | L.p_lo) + 1) = 0;
      if (L.first) {
        push0025(); f_134c_0025(); drop4(); store_head();
      } else {
        push0025(); f_134c_0025(); drop4();
      }
      L.first = 0;
      L.p_lo = L.nx_lo; L.p_hi = L.nx_hi;
      if (L.p_lo == 0 && L.p_hi == 0) break;
    }
    rm_set_di(rm_get_di() + 1);
  }
  rm_rest_sidi();
}
