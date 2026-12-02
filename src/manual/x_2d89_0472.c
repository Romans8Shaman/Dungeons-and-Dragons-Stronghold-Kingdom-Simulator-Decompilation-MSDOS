/* sks: ret=void near=0 args=--plant d4b6d=ff|ff|0,d9097=1-4,d908e=0,d9090=7000,f700000800=0|1|2,f700140001=0|1,d9010=0|c0|101,d900e=0|e0|102,d900c=0|c0|101,d900a=0|e0|102,d8a09=0,d8a0b=7800,f78000ffff=0|8|9 */
/* r16z: draw the unit markers on the minimap. Only with no filter (g_4b6d == 0xff, else
   f_2d89_0255 draws the filtered view). For each of the g_9097 records (0x37 bytes at g_908e):
   x = rec[0], y = rec[2] + 1; skipped unless (rec[0x18] set, or the kind's flag s_095d:26d6 +
   0x95*rec[0xd] clear, or the map cell (far table g_8a09, row 0x128) has bit 8) and the tile lies
   in the view (g_900c..+0x22, g_900a..+0xf). Pixel colour from f_2d89_0186 at (2dx+0xef, 3dy+7),
   overridden 0xef/0xeb/0xee by rec[0x18] / rec[0x14]&1 / rec[0x33]&1, else unless it is already one
   of those 0xff or 0xea by the kind flag; two pixels via f_12a6_009d (second colour 0xec).
   Register mirror: SI = record index, DI = the pixel x. Locals in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_4b6d;
extern volatile u8 FAR * volatile __near g_8a09;
extern volatile int __near g_900a;
extern volatile int __near g_900c;
extern u8 FAR * volatile __near g_908e;
extern volatile u16 __near g_9097;
extern char FAR s_095d[];
extern char __near g_045e[];
extern u8 FN f_2d89_0186();
extern int FN f_12a6_009d();
extern int FN f_2d89_0255();
#define I rm_get_si()
#define R(o) (g_908e + I * 0x37 + (o))
#define KF(k) (*(volatile u8 FAR*)(s_095d + 0x26d6 + (k) * 0x95))
void FN x_2d89_0472(void)
{
  volatile struct { int kind, yy, x, y; u8 pad, c; } L;
  rm_save_sidi();
  if (g_4b6d != 0xff) { f_2d89_0255(); goto out; }
  for (rm_set_si(0); I < g_9097; rm_set_si(I + 1)) {
    L.x = *(volatile int FAR*)R(0);
    L.y = *(volatile int FAR*)R(2) + 1;
    L.kind = *(volatile u8 FAR*)R(0xd);
    if (*(volatile u8 FAR*)R(0x18) == 0 && KF(L.kind) != 0 &&
        (*(volatile u16 FAR*)(g_8a09 + L.y * 0x128 + L.x * 2 - 0x128) & 8) == 0) continue;
    if (L.x < g_900c || g_900c + 0x22 < L.x) continue;
    if (L.y < g_900a || g_900a + 0xf < L.y) continue;
    L.yy = (L.y - g_900a) * 3 + 7;
    rm_set_di((L.x - g_900c) * 2 + 0xef);
    L.c = f_2d89_0186(rm_get_di(), L.yy, (char FAR*)g_045e);
    if (*(volatile u8 FAR*)R(0x18) != 0) L.c = 0xef;
    else if (*(volatile u16 FAR*)R(0x14) & 1) L.c = 0xeb;
    else if (*(volatile u8 FAR*)R(0x33) & 1) L.c = 0xee;
    else if (L.c != 0xef && L.c != 0xee && L.c != 0xeb)
      L.c = KF(*(volatile u8 FAR*)R(0xd)) ? 0xea : 0xff;
    f_12a6_009d(rm_get_di(), rm_get_di(), L.yy, (u16)L.c, (char FAR*)g_045e);
    f_12a6_009d(rm_get_di() + 1, rm_get_di() + 1, L.yy, 0xec, (char FAR*)g_045e);
  }
out:
  rm_rest_sidi();
}
