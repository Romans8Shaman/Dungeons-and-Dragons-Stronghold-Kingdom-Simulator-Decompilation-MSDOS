/* sks: ret=void near=0 */
/* r16z: remove unit k from the unit list s_0726 (0x34-byte records, count g_8ffe):
   f_12ff_00bb(k + 1); other units' leader index (+0x0c) above k drops by one, == k becomes 0xff;
   note whether another unit shares k's object (+0x1b); close the gap (memmove) and --g_8ffe.
   If flag, no other unit shares the object, and the object's stats (+0x17) are at row g_899d with
   column >= g_899f - 2 (the test is in the original twice): target (+8, +0x0a) = previous position
   (+4, +6) and f_1315_0057(stats, stats +0x0c). */
#include "ghidra.h"
extern char FAR s_0726[];
extern volatile u8 FAR g_8ffe;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern int FN f_12ff_00bb();
extern int FN f_0000_26d7();
extern int FN f_1315_0057();
#define UNIT(i) ((u8 FAR*)s_0726 + (i) * 0x34)
void FN x_59bd_0256(int k, int flag)
{
  volatile u16 id;
  u8 FAR * volatile st;
  volatile u8 shared;
  int i;
  st = *(u8 FAR* FAR*)(UNIT(k) + 0x17);
  id = *(u16 FAR*)(UNIT(k) + 0x1b);
  f_12ff_00bb(k + 1);
  shared = 0;
  for (i = 0; i < (int)g_8ffe; i++) {
    if (i != k && *(u16 FAR*)(UNIT(i) + 0x1b) == id) shared = 1;
    if (UNIT(i)[0xc] != 0xff) {
      if ((int)UNIT(i)[0xc] > k) UNIT(i)[0xc]--;
      else if ((int)UNIT(i)[0xc] == k) UNIT(i)[0xc] = 0xff;
    }
  }
  if ((int)g_8ffe > k + 1)
    f_0000_26d7(UNIT(k), UNIT(k) + 0x34, ((int)g_8ffe - k - 1) * 0x34);
  g_8ffe--;
  if (flag != 0 && shared == 0 && *(u16 FAR*)(st + 2) == g_899d
      && (u16)(g_899f - 2) <= *(u16 FAR*)st && (u16)(g_899f - 2) <= *(u16 FAR*)st) {
    *(u16 FAR*)(st + 8) = *(u16 FAR*)(st + 4);
    *(u16 FAR*)(st + 0xa) = *(u16 FAR*)(st + 6);
    f_1315_0057(st, st[0xc]);
  }
}
