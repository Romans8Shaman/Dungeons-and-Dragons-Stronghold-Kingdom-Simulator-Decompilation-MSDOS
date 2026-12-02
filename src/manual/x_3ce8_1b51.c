/* sks: ret=al near=0 */
/* r16: next active unit (byte 0x3d) after k, cyclically, on the same side (byte 0x3f) as k,
   skipping k itself and the unit returned by f_3ce8_1b1d; 0xff if none. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR g_90e6;
extern u8 FN f_3ce8_1b1d();
#define U(n) (((u8 FAR* FAR*)s_117a)[n])
u8 FN x_3ce8_1b51(u8 k)
{
  u8 me = f_3ce8_1b1d();
  u8 i = k;
  do {
    if (i < g_90e6 && i != me && i != k && U(i)[0x3d] && U(i)[0x3f] == U(k)[0x3f]) return i;
    i++;
    if (i >= g_90e6) i = 0;
  } while (i != k);
  return 0xff;
}
