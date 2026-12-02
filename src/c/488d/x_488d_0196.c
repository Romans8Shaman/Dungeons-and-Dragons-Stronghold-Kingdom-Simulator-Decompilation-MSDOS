/* sks: ret=al near=0 args= */
/* r16z: a record's (0x37 bytes, far g_908e) effective value: f_12ff_0048(rec) + rec[0x0f] +
   type table bytes s_095d:(type*0x95 + 0x2718) and (+0x271a) + 9, minus f_13ac_0048(rec), clamped
   at 0 (signed byte). The auto C read the type byte and the tables through g_908e's segment. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern char FAR s_095d[];
extern char FN f_12ff_0048();
extern char FN f_13ac_0048();
char FN x_488d_0196(int i)
{
  volatile char v;
  char s;
  s = f_12ff_0048(g_908e + i * 0x37);
  s += g_908e[i * 0x37 + 0xf];
  s += s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x2718)];
  s += s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x271a)] + 9;
  v = s - f_13ac_0048(g_908e + i * 0x37);
  if (v < 0) v = 0;
  return v;
}
