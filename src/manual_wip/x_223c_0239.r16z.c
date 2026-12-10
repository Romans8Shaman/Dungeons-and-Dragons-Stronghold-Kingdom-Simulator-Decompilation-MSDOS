/* sks: ret=ax near=0 args=--budget 2000000 */
/* r16z: draw a sprite: when flag is 0, f_223c_01b2(p, q); else, when p is not null, for
   each of the p->rows rows (word +7): w = f_12a6_0110(src, q, p->width (word +5)), src += w,
   q += 0x140 (one screen row), where src starts at p + 9. As in the original: src in the 4-byte
   local (offset bp-4, segment bp-2), the row counter in SI saved below it, q advanced in place;
   the argument words are pushed from the frame as the original does (the callees see the same
   AX/DX/BX/ES). */
#include "ghidra.h"
extern u16 FN f_223c_01b2();
extern u16 FN f_12a6_0110();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
/* mov al,[bp+0e]; mov ah,0 */
u16 flag_w(void);
#pragma aux flag_w = 0x8a 0x46 0x0e 0xb4 0x00 value [ax] modify exact [ax];
/* mov ax,[bp+6]; or ax,[bp+8] */
u16 p_nz(void);
#pragma aux p_nz = 0x8b 0x46 0x06 0x0b 0x46 0x08 value [ax] modify exact [ax];
/* push [bp+0c]; push [bp+0a]; push [bp+8]; push [bp+6] */
void push_pq(void);
#pragma aux push_pq = 0xff 0x76 0x0c 0xff 0x76 0x0a 0xff 0x76 0x08 0xff 0x76 0x06 modify exact [sp];
/* mov ax,[bp+8]; mov dx,[bp+6]; add dx,9; mov [bp-2],ax; mov [bp-4],dx */
void init_src(void);
#pragma aux init_src = 0x8b 0x46 0x08 0x8b 0x56 0x06 0x83 0xc2 0x09 0x89 0x46 0xfe 0x89 0x56 0xfc \
    modify exact [ax dx];
/* les bx,[bp+6]; mov si,es:[bx+7] */
void ld_si(void);
#pragma aux ld_si = 0xc4 0x5e 0x06 0x26 0x8b 0x77 0x07 modify exact [bx es];
/* les bx,[bp+6]; push es:[bx+5]; push [bp+0c]; push [bp+0a]; push [bp-2]; push [bp-4] */
void push_row(void);
#pragma aux push_row = 0xc4 0x5e 0x06 0x26 0xff 0x77 0x05 0xff 0x76 0x0c 0xff 0x76 0x0a \
    0xff 0x76 0xfe 0xff 0x76 0xfc modify exact [bx es sp];
/* add [bp-4],ax; add word [bp+0a],140h */
void advance(void);
#pragma aux advance = 0x01 0x46 0xfc 0x81 0x46 0x0a 0x40 0x01 modify exact [];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
/* dec si; returns the new SI so the do-while bottom test is or/test+jne only,
   matching the original's dec/or/jne loop bottom (a top-tested while costs one
   extra jmp per row and overflows the deep instruction cap at ~9920 rows). */
u16 dec_si(void);
#pragma aux dec_si = 0x4e value [si] modify exact [];
u16 si_val(void);
#pragma aux si_val = value [si] modify exact [];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
struct fr { u16 o; u16 s; };          /* o at bp-4, s at bp-2 */
#pragma disable_message(202)
u16 FN x_223c_0239(u8 FAR *p, u8 FAR *q, u8 flag)
{
  volatile struct fr f;
  save_si();
  if (!flag_w()) { push_pq(); f_223c_01b2(); drop8(); goto out; }
  if (!p_nz()) goto out;
  f.s = 0;                            /* (frame use; overwritten next, as the original's stores) */
  init_src();
  ld_si();
  if (si_val()) {
    do {
      push_row(); f_12a6_0110(); drop10();
      advance();
    } while (dec_si());
  }
out:
  rest_si();
  return rd_ax();
}

/* MANDATE RUN (2026-12-09, part 110): default gate fully clean
   (348/0/52); deep 349/1/50, the sole DIFF (trial 136) traced: traces
   identical for 140835 steps, first divergence a single BX value read
   from the stack-aliased region (analysis/deviation/0239/run1/).
   Promoted under CHANGES.md deviation D10 into the FUNCTIONAL count
   only. */
