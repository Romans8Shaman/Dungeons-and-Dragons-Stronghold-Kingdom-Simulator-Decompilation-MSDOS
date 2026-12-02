/* sks: ret=void near=0 args=--plant d9097=1-4,d908e=0,d9090=7000,f700000800=0|1|2,f700140001=0|1,d9010=0|c0|101,d900e=0|e0|102 */
/* r16z: minimap unit dots. With a filter level set (g_4b6d != 0xff) defer to f_2d89_113d.
   Else for each unit i < g_9097 (record g_908e + i*0x37: x +0, y +2 (+1), type +0x0d): skip it
   when it is not selected (+0x18 == 0), its type flag s_095d[type*0x95+0x26d6] is set, g_0438 is
   0 and its map cell (g_8a09 + y*0x128 + x*2 - 0x128) lacks bit 8. Skip when outside the window
   g_9010..+0x69 x g_900e..+0x2f. Dot at (13 + 2*(x-g_9010) - 1, 3*(y-g_900e) + 7): colour from
   f_2d89_0186 (the pixel under it), then 0xef selected / 0xeb (+0x14 bit 0) / 0xee (+0x33 bit 0),
   else unless already ef/ee/eb: 0xea for a flagged type, 0xff otherwise; drawn with
   f_12a6_009d into g_0440, plus an 0xec dot to its lower right. Register mirror: i in SI, dot x
   in DI; locals in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile FAR g_908e;
extern u8 FAR * volatile FAR g_8a09;
extern volatile u8 FAR g_4b6d;
extern volatile u8 FAR g_0438;
extern volatile u16 FAR g_9097;
extern volatile int __near g_900e;
extern volatile int __near g_9010;
extern volatile u8 FAR s_095d[];
extern u8 FAR g_0440[];
extern int FN f_2d89_113d();
extern u8 FN f_2d89_0186();
extern int FN f_12a6_009d();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define E(o) (*(volatile u8 FAR*)(g_908e + rm_get_si() * 0x37 + (o)))
#define EW(o) (*(volatile u16 FAR*)(g_908e + rm_get_si() * 0x37 + (o)))
void FN x_2d89_0e03(void)
{
  volatile struct { u16 type; u16 py; int x; int y; u8 pad; u8 col; } L;
  rm_save_sidi();
  if (g_4b6d != 0xff) {
    f_2d89_113d();
    goto out;
  }
  for (rm_set_si(0); rm_get_si() < g_9097; inc_si()) {
    L.x = EW(0);
    L.y = EW(2) + 1;
    L.type = E(0xd);
    if (E(0x18) == 0 && s_095d[(u16)(L.type * 0x95 + 0x26d6)] != 0 && g_0438 == 0
        && (*(volatile u16 FAR*)(g_8a09 + L.y * 0x128 + L.x * 2 - 0x128) & 8) == 0) continue;
    if (L.x < g_9010) continue;
    if ((u16)(g_9010 + 0x6a - 1) < (u16)L.x) continue;
    if (L.y < g_900e) continue;
    if ((u16)(g_900e + 0x30 - 1) < (u16)L.y) continue;
    L.py = (L.y - g_900e) * 3 + 8 - 1;
    rm_set_di((L.x - g_9010) * 2 + 0xd - 1);
    L.col = f_2d89_0186(rm_get_di(), L.py, (u8 FAR*)g_0440);
    if (E(0x18) != 0) L.col = 0xef;
    else if (EW(0x14) & 1) L.col = 0xeb;
    else if (E(0x33) & 1) L.col = 0xee;
    else if (L.col != 0xef && L.col != 0xee && L.col != 0xeb) {
      if (s_095d[(u16)(E(0xd) * 0x95 + 0x26d6)] != 0) L.col = 0xea;
      else L.col = 0xff;
    }
    f_12a6_009d(rm_get_di(), rm_get_di(), L.py, L.col, (u8 FAR*)g_0440);
    f_12a6_009d(rm_get_di() + 1, rm_get_di() + 1, L.py, 0xec, (u8 FAR*)g_0440);
  }
out:
  rm_rest_sidi();
}
