/* sks: ret=void near=0 args=--plant d9097=0-c8 */
/* r16z: make sure side has `want` objects at map cell (pos, row): count the objects of the
   side (record g_908e + i*0x37, +0x1a) already there, by current (+0, +2) or target (+8, +0x0a)
   position (same cell = equal f_1379_0043), marking them (+0x33 |= 8) when mark. While fewer than
   want, take another one with f_4a95_028d(&i, mark, side, pos, row) and send it there (+0x30 = 0,
   target = (pos, row), mark).
   Test header: --plant keeps the object count g_9097 in a real range (0..200) so the scan loop
   ends inside the budget on both sides (random counts up to 65535 ran out of budget). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern u16 FN f_1379_0043();
extern u8 FN f_4a95_028d();
#define OB(id) (g_908e + (id) * 0x37)
void FN x_4a95_038d(u8 side, u8 want, u16 pos, u16 row, u8 mark)
{
  u16 i;
  int n;
  u16 t;
  if (want == 0) return;
  n = 0;
  for (i = 0; i < g_9097; i++) {
    if (OB(i)[0x1a] != side) continue;
    t = f_1379_0043(*(u16 FAR*)OB(i));
    if (t == f_1379_0043(pos) && *(u16 FAR*)(OB(i) + 2) == row) goto hit;
    t = f_1379_0043(*(u16 FAR*)(OB(i) + 8));
    if (t == f_1379_0043(pos) && *(u16 FAR*)(OB(i) + 0xa) == row) goto hit;
    continue;
  hit:
    n++;
    if (mark != 0) OB(i)[0x33] |= 8;
  }
  while ((int)want > n && f_4a95_028d((u16 FAR*)&i, mark, side, pos, row) != 0) {
    OB(i)[0x30] = 0;
    *(u16 FAR*)(OB(i) + 8) = pos;
    *(u16 FAR*)(OB(i) + 0xa) = row;
    if (mark != 0) OB(i)[0x33] |= 8;
    n++;
  }
}
