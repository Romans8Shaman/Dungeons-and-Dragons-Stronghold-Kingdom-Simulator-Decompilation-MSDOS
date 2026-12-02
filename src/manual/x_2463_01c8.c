/* sks: ret=al near=0 */
/* r16w: save the current directory and go to the game's directory: getcwd(g_8c28, 0x44)
   (f_0000_2568), strcpy(g_8c6c, g_8c28) (f_0000_2d31), f_2463_0132(g_8c6c), strcat(g_8c6c, DS:05b0)
   (f_0000_2cc2), then f_2463_016c(f_2463_00fe(f_2463_009a(g_8976, DS:05bb))); returns its AL. */
#include "ghidra.h"
extern void FAR * FAR g_8976;
extern void FN f_0000_2568();
extern void FN f_0000_2d31();
extern void FN f_0000_2cc2();
extern void FN f_2463_0132();
extern u32 FN f_2463_009a();
extern u32 FN f_2463_00fe();
extern u8 FN f_2463_016c();
u8 FN x_2463_01c8(void)
{
  f_0000_2568(MK_DG(0x8c28), 0x44);
  f_0000_2d31(MK_DG(0x8c6c), MK_DG(0x8c28));
  f_2463_0132(MK_DG(0x8c6c));
  f_0000_2cc2(MK_DG(0x8c6c), MK_DG(0x05b0));
  return f_2463_016c(f_2463_00fe(f_2463_009a(g_8976, MK_DG(0x05bb))));
}
