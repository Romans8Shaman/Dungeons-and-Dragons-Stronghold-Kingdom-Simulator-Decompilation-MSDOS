/* sks: ret=ax near=0 */
/* r16o: count records (0x37 bytes, far g_908e) at cell (key, y). *flag = 1 if any record
   with flag 2 (byte 0x33) has its second position (+4,+6) at the cell. Returns 0xff as soon as
   a record at the cell belongs to a different side than `side` (table s_095d:26d6, stride 0x95,
   indexed by byte 0x0d). The r7 C read byte 0x0d through DS and the table through g_908e's
   segment (found by hand-reading; the tests had not caught it). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_095d[];
extern int FN f_1379_0043();
int FN x_4a95_11cb(int key, int y, char side, u8 FAR *flag)
{
  int k, n = 0;
  uint i;
  k = f_1379_0043(key);
  *flag = 0;
  for (i = 0; i < g_9097; i++) {
    if ((g_908e[i * 0x37 + 0x33] & 2) &&
        f_1379_0043(*(int FAR*)(g_908e + i * 0x37 + 4)) == k &&
        *(int FAR*)(g_908e + i * 0x37 + 6) == y)
      *flag = 1;
    if (f_1379_0043(*(int FAR*)(g_908e + i * 0x37)) == k &&
        *(int FAR*)(g_908e + i * 0x37 + 2) == y) {
      if (s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6)] != side) return 0xff;
      n++;
    }
  }
  return n;
}
