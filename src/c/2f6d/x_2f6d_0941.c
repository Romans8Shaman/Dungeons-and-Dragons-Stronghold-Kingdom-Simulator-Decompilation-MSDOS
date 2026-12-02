/* sks: ret=void near=0 */
/* r16q: recount the units of side `side` standing at location (loc, sub) and store the
   count per side slot (g_90de[0..4]) in the matching s_07f8 record (stride 0x13, bytes +0xe..);
   when it changes and the location is the current one (g_899f/g_899d), mark flags[slot] = 1 or,
   with no flags array, call f_13d5_002f(slot). Hand-read rewrite: the r7 C wrote the count byte
   through DGROUP instead of segment s_07f8. */
#include "ghidra.h"
extern char FAR s_07f8[];
extern volatile u16 FAR g_0881;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern volatile u8 FAR g_90de[];
extern int FN f_1379_0043();
extern int FN f_13d5_002f();
#define REC(i) ((u8 FAR*)s_07f8 + (u16)((i) * 0x13))
void FN x_2f6d_0941(u16 loc, int sub, u8 side, u8 FAR *flags)
{
  int key, cnt;
  u8 k;
  uint i, j;
  if (side == 0xff) return;
  key = f_1379_0043(loc);
  for (k = 0; k <= 4; k++) {
    if (g_90de[k] != side) continue;
    for (i = 0; i < g_0881; i++) {
      if (f_1379_0043(*(u16 FAR*)REC(i)) == key && *(int FAR*)(REC(i) + 2) == sub) break;
    }
    if (i >= g_0881) return;
    cnt = 0;
    for (j = 0; j < g_9097; j++) {
      if (f_1379_0043(*(u16 FAR*)(g_908e + j * 0x37 + 8)) != key) continue;
      if (*(int FAR*)(g_908e + j * 0x37 + 10) != sub) continue;
      if (g_908e[j * 0x37 + 0x1a] == side) cnt++;
    }
    if (*(u8 FAR*)((u8 FAR*)s_07f8 + (u16)(i * 0x13 + k) + 0xe) == cnt) continue;
    *(u8 FAR*)((u8 FAR*)s_07f8 + (u16)(i * 0x13 + k) + 0xe) = (u8)cnt;
    if (f_1379_0043(g_899f) != key) continue;
    if (g_899d != sub) continue;
    if (flags != 0) flags[k] = 1;
    else f_13d5_002f(k);
  }
}
