/* sks: ret=void near=0 args=--plant r0=4|10,r1=9000|9400,d9264=9000|8f00,d9262=9800-9c00,d9266=9400-9c00,a90000=10|20|40,a90002=0|1,a90100=1-80,a90102=0|1,a90200=1-80,a90202=0|1,a90400=1-80,a90402=0|1,a94000=10|20|40,a94002=0|1,a94100=1-80,a94102=0|1,a94200=1-80,a94202=0|1,a94400=1-80,a94402=0|1 */
/* r16z: far-heap free(p). Unless f_5236_0000(p) rejects p: s = segment of the normalized
   pointer f_12a6_0025(p) (DX), size = s:[0], owner = s:[2]. owner == 0 (already free): print the
   DGROUP 0x61ec message with p (f_0000_2747) and wait for a key (f_12a6_0057). Else merge with the
   next block when it is below DGROUP 0x9262 and free, and with the previous block (owner field
   holds it) when that is free: s = previous, owner = its +8. Then s:[8] = owner, s:[2] = 0,
   s:[0] = size, and f_5236_01b9(s). Register mirror: s in SI, size in DI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern char __near g_61ec[];
extern volatile u16 __near g_9262;
extern char FN f_5236_0000();
extern u32 FN f_12a6_0025();
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_5236_01b9();
#define HW(sg, o) (*(volatile u16 FAR*)MK_FP((u16)(sg), (o)))
void push_p(void);
#pragma aux push_p = 0xff 0x76 0x08 0xff 0x76 0x06 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x04 modify exact [sp];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
#define SI rm_get_si()
#define DI rm_get_di()
void FN x_5236_0600(void FAR * volatile p)
{
  volatile struct { u16 own; } L;
  rm_save_sidi();
  push_p();
  if (f_5236_0000()) { drop2(); goto out; }
  drop2();
  push_p();
  { u32 q = f_12a6_0025(); drop2(); rm_set_si((u16)(q >> 16)); }
  rm_set_di(HW(SI, 0));
  L.own = HW(SI, 2);
  if (L.own == 0) {
    f_0000_2747((char FAR*)g_61ec, p);
    f_12a6_0057();
    goto out;
  }
  if ((u16)(SI + DI) < g_9262 && HW(SI + DI, 2) == 0) rm_set_di(DI + HW(SI + DI, 0));
  if (L.own != SI && HW(L.own, 2) == 0) {
    rm_set_di(DI + HW(L.own, 0));
    rm_set_si(L.own);
    L.own = HW(SI, 8);
  }
  HW(SI, 8) = L.own;
  HW(SI, 2) = 0;
  HW(SI, 0) = DI;
  push_si();
  f_5236_01b9();
  drop1();
out:
  rm_rest_sidi();
}
/* PARKED r16z (21:05 ET): default 400/0/0, first deep run 387/10/3 (DX left over at the f_12a6_0057 key wait in the "already free" path). Round rule: park on the first deep failure. */
