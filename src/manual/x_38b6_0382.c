/* sks: ret=void near=0 */
/* Manual port (2026-12-08 continuation) of the dispatch at 38b6:0382.
   Args: t = byte [bp+6] (type index), a8 = [bp+8] -> SI, aA = [bp+0xa]
   -> DI, aC = byte [bp+0xc]. A far-pointer table in segment s_117a
   (entry t*4: off, seg) gives the record pointer P; v39 = P word
   [+0x39], v3b = P word [+0x3b], cls = P byte [+0x2f]. Dispatch on cls
   (F20(K) = f_1322_0020(v39, v3b, si, di, K, 1, t)):
   - cls 0: if (f_1337_005c(2) != 0) { F20(5); if (!f_1337_005c(2)) F20(0); }
            else { F20(0); if (!f_1337_005c(2)) F20(5); }   (AL tested only:
            the original zeroes AH after each 005c call)
   - cls 1: F20(1);  cls 2: F20(2);  cls 3: F20(3)   (jump table at 0x5ea)
   - cls 4: F20(0xa);  cls 5: F20(8);  cls 6: F20(0xb)
   - cls 0xff: b3e = P byte [+0x3e]; if the word at
     195d:(b3e*0x95 + 0x2716) does not have bit 0x800 set, F20(b3e)
     (the [bp+0xc] branch in the original calls F20(b3e) identically
     on both sides, so it is written once here).
   Tail (always): b3e = P byte [+0x3e] again; if the word at
   195d:(b3e*0x95 + 0x2714) has bit 0x8000 set,
   f_38b6_0251(v39, v3b, si, di, 1, t, aC).
   Frame is the original's sub sp,0xa as one array: W(K) = word at
   [bp-K]: 0x02 word whose high byte holds b3e, 0x04 v39, 0x06 v3b,
   0x08 record segment, 0x0a record offset. Record fields are read
   through the ld8/ld16 aux helpers so Watcom never caches the
   pointer in SI/DI; SI/DI hold a8/aA via the register mirror. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_117a[];
extern int FN f_1322_0020();
extern int FN f_1337_005c();
extern int FN f_38b6_0251();

void set_bx(u16 v);
#pragma aux set_bx = 0x90 parm [bx] modify exact [];

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];

#define W(K) F[(0xa-(K))/2]
#define b3e (((u8*)F)[9])
#define v39 W(0x04)
#define v3b W(0x06)
#define pseg W(0x08)
#define poff W(0x0a)
#define F20(K) f_1322_0020((s16)v39, (s16)v3b, rm_get_si(), rm_get_di(), (K), 1, (u8)t)

void FN x_38b6_0382(volatile u8 t, volatile u16 a8, volatile u16 aA, volatile u8 aC)
{
  volatile u16 F[5];
  u8 cls;

  rm_save_sidi();
  rm_set_si(a8);
  rm_set_di(aA);
  poff = *(u16 FAR*)(s_117a + (u16)(t * 4));
  pseg = *(u16 FAR*)(s_117a + (u16)(t * 4) + 2);
  v39 = ld16(pseg, poff + 0x39);
  v3b = ld16(pseg, poff + 0x3b);
  cls = ld8(pseg, poff + 0x2f);
  /* Callee-entry BX/DX are part of the observable state in the deep
     test (registers are recorded at every int inside real callees).
     The original leaves: at the dance's first 005c, BX = cls*2 = 0
     and DX = poff (the 005c body preserves BX, so the whole dance
     chain follows once the head matches); at the cls 1/2/3 calls
     BX = cls*2; at cls 4/5/6 and the 0xff call BX = poff; at the
     tail call BX = b3e*0x95 and DX = 0x195d (also at the 0xff
     call). set_bx/rm_set_dx run as the last statements before the
     calls; Watcom's argument pushes use AX/SI/DI, so BX/DX
     survive into the callee. */
  if (cls == 4) {
    set_bx(poff);
    F20(0xa);
  } else if (cls < 4) {
    switch (cls) {
    case 0:
      set_bx(0);
      rm_set_dx(poff);
      if ((u8)f_1337_005c(2) != 0) {
        F20(5);
        if ((u8)f_1337_005c(2) == 0) F20(0);
      } else {
        F20(0);
        if ((u8)f_1337_005c(2) == 0) F20(5);
      }
      break;
    case 1: set_bx(2); F20(1); break;
    case 2: set_bx(4); F20(2); break;
    case 3: set_bx(6); F20(3); break;
    }
  } else if (cls == 5) {
    set_bx(poff);
    F20(8);
  } else if (cls == 6) {
    set_bx(poff);
    F20(0xb);
  } else if (cls == 0xff) {
    b3e = ld8(pseg, poff + 0x3e);
    if (!(ld16(0x195d, (u16)(b3e * 0x95) + 0x2716) & 0x800)) {
      set_bx(poff);
      rm_set_dx(0x195d);
      F20(b3e);
    }
  }
  b3e = ld8(pseg, poff + 0x3e);
  if (ld16(0x195d, (u16)(b3e * 0x95) + 0x2714) & 0x8000) {
    set_bx((u16)(b3e * 0x95));
    rm_set_dx(0x195d);
    f_38b6_0251((s16)v39, (s16)v3b, rm_get_si(), rm_get_di(), 1, (u8)t, (u8)aC);
  }
  rm_rest_sidi();
}
