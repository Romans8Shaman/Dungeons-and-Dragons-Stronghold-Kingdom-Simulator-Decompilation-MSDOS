/* sks: ret=ax near=0 args=--plant d90e6=1-8 --budget 20000000 */
/* r16z: for every j < DGROUP byte 0x90e6, call f_1363_0039(j, &flag) ten times; then, when
   any call set flag, f_12ef_0039(). As in the original: flag at bp-2 and j at bp-1 (2-byte local),
   the inner counter in SI saved below it, and j is pushed with AH = high byte of the flag's
   address (left over from the lea). */
#include "ghidra.h"
extern void FN f_1363_0039();
extern void FN f_12ef_0039();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void zero_si(void);
#pragma aux zero_si = 0x33 0xf6 modify exact [];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
u16 si_val(void);
#pragma aux si_val = value [si] modify exact [];
/* push ss; lea ax,[bp-2]; push ax; mov al,[bp-1]; push ax */
void push_args(void);
#pragma aux push_args = 0x16 0x8d 0x46 0xfe 0x50 0x8a 0x46 0xff 0x50 modify exact [ax sp];
void drop6(void);
#pragma aux drop6 = 0x83 0xc4 0x06 modify exact [sp];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
struct fr { u8 flag; u8 j; };         /* flag at bp-2, j at bp-1 */
u16 FN x_6c74_0000(void)
{
  volatile struct fr f;
  save_si();
  f.flag = 0;
  f.j = 0;
  while (*(u8 FAR*)MK_DG(0x90e6) > f.j) {
    for (zero_si(); (int)si_val() < 10; inc_si()) {
      push_args(); f_1363_0039(); drop6();
    }
    f.j++;
  }
  if (f.flag) f_12ef_0039();
  rest_si();
  return rd_ax();
}

/* MANDATE RUN (2026-12-09, part 121): default gate fully clean
   (278/0/122 at the header's plant and 20M budget); canonical deep
   295/1/104 (the sole DIFF a wild-execution escape inside the
   f_1363_0039 chain) and an M1-chunked deep re-run is fully clean
   (308/0/92) (analysis/deviation/6c74/run1/). Promoted under
   CHANGES.md deviation D19 into the FUNCTIONAL count only. */
