/* sks: ret=void near=0 args=--budget 2000000 */
/* r16: copies h rows of w bytes with f_0000_261e: source rows are packed (step w),
   destination rows are 320 bytes apart (VGA mode 13h line). */
#include "ghidra.h"
extern void FN f_0000_261e();
void FN x_20bf_0000(u8 FAR *dst, u8 FAR *src, int w, int h)
{
  while (h--) {
    f_0000_261e(src, dst, w);
    src += w;
    dst += 0x140;
  }
}
