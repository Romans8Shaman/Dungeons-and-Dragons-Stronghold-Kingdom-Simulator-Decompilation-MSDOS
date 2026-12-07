/* sks: ret=void near=0 */
/* r16z: (re)create the puppetmaker(?) panel for slot byte g_8980: clear g_896c/g_897b,
   set g_015f = 1; position (g_897e, g_897c) = (3, 0xb0) if g_8980 == 0, (0xe7, g_8980*0xe +
   0x2b) if g_8980 < 0x7f or byte DS:5ce4 is clear, else ((g_8980-0xfc)*0x44 + 10, 0xb0).
   Free the old far pointer at 0434 (f_1337_0070) if non-null, grab the box (g_897e, g_897c)-
   (g_897e+0xd, g_897c+9) of page a000 (f_12d3_0020) into 0434, blit the far image at 8b75 to
   a000:(g_897e + g_897c*0x140) (f_12d3_002a); if g_00e8 == 0, f_12f8_002f(0, 1,
   f_12bb_002a(g_897e)). Ghidra's in_DX is the grab's DX return word, stored to 0436.
   Register mirror: DX = the blit destination offset at the f_12d3_002a call (the original
   computes it in DX and pushes DX; the callee keeps it live past an int 16h). */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR g_896c;
extern volatile u8 FAR g_897b;
extern volatile u8 FAR g_015f;
extern volatile u8 FAR g_8980;
extern volatile u8 FAR g_5ce4;
extern volatile u16 FAR g_897c;
extern volatile u16 FAR g_897e;
extern volatile u32 FAR g_0434;
extern volatile u16 FAR g_8b75;
extern volatile u16 FAR g_8b77;
extern volatile u16 FAR g_00e8;
extern int FN f_1337_0070();
extern u32 FN f_12d3_0020();
extern int FN f_12d3_002a();
extern int FN f_12bb_002a();
extern int FN f_12f8_002f();
void FN x_4f37_0aef(void)
{
  g_896c = 0;
  g_897b = 0;
  g_015f = 1;
  if (g_8980 == 0) {
    g_897e = 3;
    g_897c = 0xb0;
  } else if ((g_8980 < 0x7f) || (g_5ce4 == 0)) {
    g_897e = 0xe7;
    g_897c = (u16)((u16)g_8980 * 0xe + 0x2b);
  } else {
    g_897e = (u16)(((int)g_8980 - 0xfc) * 0x44 + 10);
    g_897c = 0xb0;
  }
  if (g_0434 != 0) f_1337_0070((void FAR*)g_0434);
  g_0434 = f_12d3_0020(0, 0xa000, g_897e, g_897c, (u16)(g_897e + 0xd), (u16)(g_897c + 9));
  f_12d3_002a((rm_set_dx((u16)(g_897e + (u16)(g_897c * 0x140))), g_8b75), g_8b77,
              (u16)(g_897e + (u16)(g_897c * 0x140)), 0xa000);
  if (g_00e8 == 0) {
    f_12f8_002f(0, 1, f_12bb_002a(g_897e));
  }
}
