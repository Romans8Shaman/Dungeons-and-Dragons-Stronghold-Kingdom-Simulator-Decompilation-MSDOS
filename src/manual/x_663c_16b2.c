/* sks: ret=al near=0 */
/* r16p: AL = 0 if record `i` (0x37 bytes, far g_908e) has no owner (byte 0x1a == 0xff);
   otherwise looks up the owner's far object in s_117a[owner] and rolls f_1337_005c: kind 4 ->
   roll(5) < 4, kind 5 -> roll(3) == 0, else roll(4) < 2. The r7 C read the owner byte through DS
   and the pointer table through g_908e's segment (found by hand-reading). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern char FAR s_117a[];
extern u8 FN f_1337_005c();
u8 FN x_663c_16b2(int i)
{
  u8 FAR *p;
  if (g_908e[i * 0x37 + 0x1a] == 0xff) return 0;
  p = ((u8 FAR* FAR*)s_117a)[g_908e[i * 0x37 + 0x1a]];
  switch (p[0x2f]) {
  case 4: return f_1337_005c(5) < 4;
  case 5: return f_1337_005c(3) < 1;
  default: return f_1337_005c(4) < 2;
  }
}
