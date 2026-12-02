/* sks: ret=void near=0 args=--budget 2000000 */
/* r16: for each of the n non-zero bytes at p: set it to val when a random byte
   (f_1337_005c(256)) is <= chance, else clear it. */
#include "ghidra.h"
extern u8 FN f_1337_005c();
void FN x_223c_0879(u8 FAR *p, int n, u8 val, u8 chance)
{
  while (n--) {
    if (*p) {
      if (f_1337_005c(0x100) <= chance) *p = val;
      else *p = 0;
    }
    p++;
  }
}
