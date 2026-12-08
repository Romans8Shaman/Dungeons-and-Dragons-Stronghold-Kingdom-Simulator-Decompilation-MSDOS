/* sks: ret=dxax near=0 */
/* r16w: yes/no/escape input poll. k = f_12a6_0020(): bit 0 -> 1, bit 1 -> 2. Else if a key is
   waiting (f_12a6_0061), read it (f_1ed2_0adf): Esc (0x011b) -> 2, Enter (0x1c0d) -> 1. Otherwise
   f_12f8_003e() and 0. The address is taken, so AH/DX are reproduced: they are the last callee's
   (for the key results, AH is the key word's high byte).
   2026-12-07 continuation: the draft was default-clean (400/0/0) but deep 326/11/63 --
   the original pushes SI (frame sub sp,2 / push si) and the draft saved nothing, so BP/SP
   inside the callees were off by 2. rm_save_si/rm_rest_si reproduce the save exactly;
   the rest of the code (key kept in BX) is unchanged. (Adding rm_set_si for the key
   made Watcom move r into SI:DI and push DI as well -- worse; and an added volatile
   frame word overshot the frame by 2.) */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FN f_12a6_0020();
extern u32 FN f_12a6_0061();
extern u32 FN f_1ed2_0adf();
extern u32 FN f_12f8_003e();
u32 FN x_1ed2_1d7c(void)
{
  u32 r;
  rm_save_si();
  r = f_12a6_0020();
  if ((u8)r & 1) { rm_rest_si(); return (r & 0xffffff00UL) | 1; }
  if ((u8)r & 2) { rm_rest_si(); return (r & 0xffffff00UL) | 2; }
  r = f_12a6_0061();
  if ((u8)r) {
    r = f_1ed2_0adf();
    if ((u16)r == 0x11b) { rm_rest_si(); return (r & 0xffffff00UL) | 2; }
    if ((u16)r == 0x1c0d) { rm_rest_si(); return (r & 0xffffff00UL) | 1; }
  }
  r = f_12f8_003e();
  rm_rest_si();
  return r & 0xffffff00UL;
}
