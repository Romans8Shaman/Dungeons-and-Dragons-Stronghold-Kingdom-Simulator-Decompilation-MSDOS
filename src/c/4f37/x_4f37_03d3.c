/* sks: ret=al near=0 */
/* r16w: toggle handler. If f_1322_0057() is true and g_899c is 0: show message DS:5d05 on the
   screen (f_12c4_005c(msg, 0xa000)) and clear g_0439; AL is then the low byte of the DGROUP segment
   (the original's last "mov ax, seg"). Otherwise flip g_0439, show DS:5d2f (on) or DS:5d82 (off),
   and return f_4f37_007e()'s AL. The g2c C passed the message bytes instead of their address. */
#include "ghidra.h"
extern u8 FAR g_0439;
extern u8 FAR g_899c;
extern u8 FN f_1322_0057();
extern void FN f_12c4_005c();
extern u8 FN f_4f37_007e();
u8 FN x_4f37_03d3(void)
{
  if (f_1322_0057() && g_899c == 0) {
    f_12c4_005c(MK_DG(0x5d05), 0xa000);
    g_0439 = 0;
    return (u8)DGSEG;
  }
  g_0439 = (g_0439 == 0);
  f_12c4_005c(MK_DG(g_0439 ? 0x5d2f : 0x5d82), 0xa000);
  return f_4f37_007e();
}
