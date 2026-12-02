/* sks: ret=al near=0 */
/* r16: 1 if some flagged (byte 0x33 bit 2) record at cell (key, y) (cell at +4/+6) is owned
   by a side whose unit (s_117a, byte 0x3f) is 0. (The r7 C read the unit table through the
   record segment.) */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_117a[];
extern int FN f_1379_0043();
#define R(o) (g_908e + i * 0x37 + (o))
u8 FN x_3247_0ff0(int key, int y)
{
  uint i;
  key = f_1379_0043(key);
  for (i = 0; i < g_9097; i++) {
    if (!(*R(0x33) & 2)) continue;
    if (*(int FAR*)R(6) != y) continue;
    if (f_1379_0043(*(int FAR*)R(4)) != key) continue;
    if (*R(0x1a) == 0xff) continue;
    if ((((u8 FAR* FAR*)s_117a)[*R(0x1a)])[0x3f] == 0) return 1;
  }
  return 0;
}
