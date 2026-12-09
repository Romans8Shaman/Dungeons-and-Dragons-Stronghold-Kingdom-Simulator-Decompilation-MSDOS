/* sks: ret=void near=0 args=--budget 50000000 */
/* Manual port (2026-12-08 continuation) of the per-record map icon loop
   at 2d89:113d, twin of x_2d89_0255 against the map window instead of
   the minimap window. For each record si in the array at the far
   pointer g_908e (stride 0x37, count g_9097): rx = rec word[+0],
   ry = rec word[+2] + 1. When rec byte[+0x18] == 0, a first filter
   applies: with t = the frame slot at [bp-0xa] (never written by the
   original -- an uninitialised local read, identical entry stack bytes
   on both sides; the C reads the same slot of its identical frame and
   never writes it), if the byte at 195d:(t*0x95 + 0x26d6) is non-zero
   and g_0438 == 0, the record is skipped unless the word-plane word
   one row above (g_8a0b : g_8a09 + ry*0x128 + rx*2 - 0x128) has bit 3
   set. Then f_2d89_1045(si) must return non-zero, and (rx, ry) must
   lie in the window: rx >= g_9010 (signed), (u16)(g_9010+0x69) >= rx
   (unsigned jae in the original), ry >= g_900e (signed),
   (u16)(g_900e+0x2f) >= ry (unsigned). Screen pos:
   sy = (ry-g_900e)*3+7, di = (rx-g_9010)*2 + 0xc. The icon byte
   (frame byte at [bp-1]) starts as f_2d89_0186(di, sy, 0x440, DGSEG),
   then is overridden: rec[+0x18] != 0 -> 0xef, else rec word[+0x14]
   & 1 -> 0xeb, else rec byte[+0x33] & 1 -> 0xee, else (when not
   already ef/ee/eb) rec byte[+0xd] indexes the 195d table:
   non-zero -> 0xea, zero -> 0xff. Drawn with f_12a6_009d(di, di, sy,
   icon, DG:0x440) and a marker f_12a6_009d(di+1, di+1, sy, 0xec,
   DG:0x440).
   Frame is the original's sub sp,0xa as one array: W(K) = word at
   [bp-K]: 0x02 word whose high byte is the icon, 0x04 ry, 0x06 rx,
   0x08 sy, 0x0a the uninitialised table-index slot (read-only).
   Record fields are read through the ld8/ld16 aux helpers from
   seg/off words (a far-pointer local made Watcom cache the pointer
   in DI:SI, destroying the mirror). SI = record index, DI = screen
   x, via the register mirror. Budget as x_2d89_0255. */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern u8 FAR g_0438;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern int FN f_12a6_009d();
extern int FN f_2d89_0186();
extern int FN f_2d89_1045();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];

#define W(K) F[(0xa-(K))/2]
#define ry W(0x04)
#define rx W(0x06)
#define sy W(0x08)
#define tslot W(0x0a)
#define ICON (((u8*)F)[9])
#define RS ((u16)(g_908e >> 16))
#define RB ((u16)((u16)g_908e + (u16)(rm_get_si() * 0x37)))

void FN x_2d89_113d(void)
{
  volatile u16 F[5];

  rm_save_sidi();
  rm_set_si(0);
  while ((u16)rm_get_si() < g_9097) {
    rx = ld16(RS, RB);
    ry = ld16(RS, RB + 2) + 1;
    if (ld8(RS, RB + 0x18) == 0) {
      if (ld8(0x195d, (u16)(tslot * 0x95) + 0x26d6) != 0 && g_0438 == 0) {
        if (!(ld16(g_8a0b, (u16)(g_8a09 + ry * 0x128 + rx * 2 - 0x128)) & 8))
          goto next;
      }
    }
    if ((u8)f_2d89_1045(rm_get_si()) == 0) goto next;
    if ((s16)rx < (s16)g_9010) goto next;
    if ((u16)(g_9010 + 0x69) < (u16)rx) goto next;
    if ((s16)ry < (s16)g_900e) goto next;
    if ((u16)(g_900e + 0x2f) < (u16)ry) goto next;
    sy = (u16)((ry - g_900e) * 3 + 7);
    rm_set_di((u16)((rx - g_9010) * 2 + 0xc));
    ICON = (u8)f_2d89_0186(rm_get_di(), (s16)sy, 0x440, DGSEG);
    if (ld8(RS, RB + 0x18) != 0) {
      ICON = 0xef;
    } else if (ld16(RS, RB + 0x14) & 1) {
      ICON = 0xeb;
    } else if (ld8(RS, RB + 0x33) & 1) {
      ICON = 0xee;
    } else if (ICON != 0xef && ICON != 0xee && ICON != 0xeb) {
      if (ld8(0x195d, (u16)(ld8(RS, RB + 0xd) * 0x95) + 0x26d6) != 0)
        ICON = 0xea;
      else
        ICON = 0xff;
    }
    f_12a6_009d(rm_get_di(), rm_get_di(), (s16)sy, ICON, MK_DG(0x440));
    f_12a6_009d(rm_get_di() + 1, rm_get_di() + 1, (s16)sy, 0xec, MK_DG(0x440));
next:
    rm_set_si(rm_get_si() + 1);
  }
  rm_rest_sidi();
}
