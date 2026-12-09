/* sks: ret=void near=0 args=--budget 20000000 */
/* Manual port (2026-12-08 continuation) of the map spread pass at
   2463:0693. Nested loop over the tile planes (DI = row 0..0x3a,
   SI = col 0..0x92): byte plane at g_8a07:g_8a05 + row*0x94 + col,
   word plane at g_8a0b:g_8a09 + row*0x128 + col*2. Per cell:
   - if the word has bit 2 set: when the byte cells (row+1, col),
     (row, col+1) and (row, col) are all zero, set word bit 0; then,
     when (row+1, col), (row, col+1) and (row+1, col+1) are all zero,
     set word bit 1.
   - else: when (row, col), (row+1, col+1) and (row+1, col) are all
     zero, set word bit 0; then, when (row, col), (row+1, col+1)
     and (row, col+1) are all zero, set word bit 1.
   No calls, no frame locals in the original; SI/DI are its loop
   counters (register mirror). The original recomputes both plane
   pointers from the globals for every access; the C does the same
   through the ld8/ld16/orm16 aux helpers. The screen had this
   at noOK: ~8700 cells of imul-heavy accesses overrun the default
   150k budget on every trial, hence the raise (identical on both
   sides, logged in analysis/runs/budget_raises.log). */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];
void orm16(u16 seg, u16 off, u16 val);
#pragma aux orm16 = "mov es,ax" "mov bx,dx" "or word ptr es:[bx],cx" parm [ax] [dx] [cx] modify exact [es bx];

#define BP8(off) ld8(g_8a07, (u16)(g_8a05 + rm_get_di() * 0x94 + (off)))
#define WP16 ld16(g_8a0b, (u16)(g_8a09 + rm_get_di() * 0x128 + rm_get_si() * 2))
#define WORM(v) orm16(g_8a0b, (u16)(g_8a09 + rm_get_di() * 0x128 + rm_get_si() * 2), (v))

void FN x_2463_0693(void)
{
  rm_save_sidi();
  rm_set_di(0);
  while (rm_get_di() < 0x3b) {
    rm_set_si(0);
    while (rm_get_si() < 0x93) {
      if (WP16 & 4) {
        if (BP8(rm_get_si() + 0x94) == 0 && BP8(rm_get_si() + 1) == 0 && BP8(rm_get_si()) == 0)
          WORM(1);
        if (BP8(rm_get_si() + 0x94) == 0 && BP8(rm_get_si() + 1) == 0 && BP8(rm_get_si() + 0x95) == 0)
          WORM(2);
      } else {
        if (BP8(rm_get_si()) == 0 && BP8(rm_get_si() + 0x95) == 0 && BP8(rm_get_si() + 0x94) == 0)
          WORM(1);
        if (BP8(rm_get_si()) == 0 && BP8(rm_get_si() + 0x95) == 0 && BP8(rm_get_si() + 1) == 0)
          WORM(2);
      }
      rm_set_si(rm_get_si() + 1);
    }
    rm_set_di(rm_get_di() + 1);
  }
  rm_rest_sidi();
}
