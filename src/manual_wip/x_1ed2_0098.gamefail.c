/* sks: ret=void near=0 */
/* r16z: set slot g_8980's bar value to a and redraw it. Only for g_8980 < 5. If b == 0xa000
   call f_1ed2_0573 first. m = f_1315_0048(g_8980); m = 0 if f_136f_0061(g_899f, g_899d) < 0.
   a is clamped to 0..m and stored at g_9082[g_8980]. n = (u8)f_1315_003e(g_8980): if n,
   f_12a6_00f2(0xea, 0x6d, n + 0xe9, 0x6f, g_89a7, b); if n <= 0x4f, f_12a6_00f2(n + 0xea, 0x6d,
   0x139, 0x6f, g_89a8, b). Finally f_1ed2_0000(g_8980, b). b lives in SI, n in DI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_8980;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern volatile u8 FAR g_89a7;
extern volatile u8 FAR g_89a8;
extern volatile u8 FAR g_9082[];
extern u16 FN f_1315_0048();
extern u8 FN f_1315_003e();
extern int FN f_136f_0061();
extern int FN f_12a6_00f2();
extern int FN f_1ed2_0573();
extern int FN f_1ed2_0000();
void FN x_1ed2_0098(volatile int a, volatile u16 b)
{
  volatile u16 m;
  rm_save_sidi();
  rm_set_si(b);
  if (g_8980 < 5) {
    if (b == 0xa000) f_1ed2_0573();
    m = f_1315_0048(g_8980);
    if (f_136f_0061(g_899f, g_899d) < 0) m = 0;
    if (a < 0) a = 0;
    else if ((u16)a > m) a = m;
    g_9082[g_8980] = (u8)a;
    rm_set_di(f_1315_003e(g_8980) & 0xff);
    if (rm_get_di() != 0)
      f_12a6_00f2(0xea, 0x6d, rm_get_di() + 0xe9, 0x6f, (u16)g_89a7, b);
    if ((int)rm_get_di() <= 0x4f)
      f_12a6_00f2(rm_get_di() + 0xea, 0x6d, 0x139, 0x6f, (u16)g_89a8, b);
    f_1ed2_0000((u16)g_8980, b);
  }
  rm_rest_sidi();
}
