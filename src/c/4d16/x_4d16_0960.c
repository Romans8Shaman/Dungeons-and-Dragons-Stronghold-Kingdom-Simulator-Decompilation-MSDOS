/* sks: ret=al near=0 */
/* r16z: pick a random matching entry for unit p: with k = p[0x0c] (0xff = none -> 0), the
   15 entries i of the table at s_122b (0x21 bytes each) for which f_4d16_052d(p, &entry, k) holds
   are collected as i+1 in a 15-byte list (cleared with f_0000_2666 first); returns 0 when none,
   else list[f_1337_005c(count)]. Frame as the original's: list at bp-0x12, i at bp-2, count at
   bp-1; p's byte read through [bp+6] so no SI/DI is saved. */
#include "ghidra.h"
extern char FAR s_122b[];
extern void FN f_0000_2666();
extern u8 FN f_4d16_052d();
extern u8 FN f_1337_005c();
/* les bx,[bp+6]; mov al,es:[bx+0x0c] */
u8 pk(void);
#pragma aux pk = 0xc4 0x5e 0x06 0x26 0x8a 0x47 0x0c value [al] modify exact [ax bx es];
/* list[k] through BX only (list at bp-0x12): mov bx,ax; add bx,bp; mov al,ss:[bx-0x12] */
u8 lrd(u16 k);
#pragma aux lrd = 0x8b 0xd8 0x03 0xdd 0x36 0x8a 0x47 0xee parm [ax] value [al] modify exact [ax bx];
/* mov bx,ax; add bx,bp; mov ss:[bx-0x12],dl */
void lwr(u16 k, u8 v);
#pragma aux lwr = 0x8b 0xd8 0x03 0xdd 0x36 0x88 0x57 0xee parm [ax] [dl] modify exact [bx];
struct fr09 { u8 list[0x10]; u8 i; u8 cnt; };
u8 FN x_4d16_0960(u8 FAR *p)
{
  volatile struct fr09 f;
  if (pk() == 0xff) return 0;
  f_0000_2666((void FAR*)f.list, 0, 0x0f);
  f.cnt = 0;
  for (f.i = 0; f.i < 0x0f; f.i++) {
    if (f_4d16_052d(p, (void FAR*)(s_122b + (u16)(f.i * 0x21)), (u16)pk()))
      { lwr((u16)f.cnt, f.i + 1); f.cnt++; }
  }
  if (f.cnt == 0) return 0;
  return lrd((u8)f_1337_005c((u16)f.cnt));
}
