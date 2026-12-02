/* sks: ret=al near=0 */
/* r16w: remove record i (0x12 bytes) from the s_11f2 array of g_91df records: move the
   records after it down (f_0000_26d7 = RTL memmove), decrement g_91df, then f_456d_0000();
   returns its AL. */
#include "ghidra.h"
extern char FAR s_11f2[];
extern u16 FAR g_91df;
extern void FN f_0000_26d7();
extern u8 FN f_456d_0000();
u8 FN x_456d_1803(int i)
{
  if ((u16)(i + 1) < g_91df)
    f_0000_26d7((void FAR*)(s_11f2 + (u16)(i * 0x12)), (void FAR*)(s_11f2 + (u16)(i * 0x12 + 0x12)),
                (u16)((g_91df - i - 1) * 0x12));
  g_91df--;
  return f_456d_0000();
}
