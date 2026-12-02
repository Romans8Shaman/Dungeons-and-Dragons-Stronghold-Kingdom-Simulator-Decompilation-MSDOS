/* sks: ret=void near=0 */
/* r10: hand-fixed. The r7 g2c C read the list through DGROUP; the real code walks a
   linked list of FAR pointers (head at g_47fa, next pointer at +9). */
#include "ghidra.h"
extern u8 FAR * FAR g_47fa;
extern u16 FAR g_9266;
extern int FN f_12f8_0039();
extern int FN f_375a_0718();
extern int FN f_375a_1133();

void FN x_375a_1254(void)
{
  u8 FAR *p;
  u16 v;
  f_12f8_0039(1);
  p = g_47fa;
  while (p != 0) {
    if (*(u16 FAR*)(p + 0x11) != 0 || *(u16 FAR*)(p + 0x13) != 0) {
      f_375a_0718(*(u16 FAR*)(p + 0x11), *(u16 FAR*)(p + 0x13));
      v = *(u16 FAR*)(p + 0x13);
      *(u16 FAR*)(p + 0x13) = 0;
      *(u16 FAR*)(p + 0x11) = 0;
      if (g_9266 == v) f_375a_1133();
    }
    p = *(u8 FAR* FAR*)(p + 9);
  }
}
