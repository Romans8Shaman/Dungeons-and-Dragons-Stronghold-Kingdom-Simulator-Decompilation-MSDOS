/* sks: ret=void near=0 */
/* r16: copies the three longs of entry a to entry b in both 12-byte tables of s_095d
   (at 0x4dd0 and 0x4230). */
#include "ghidra.h"
extern char FAR s_095d[];
void FN x_3aff_032c(int a, int b)
{
  int k;
  for (k = 0; k < 3; k++) {
    *(u32 FAR*)(s_095d + b * 0xc + k * 4 + 0x4dd0) = *(u32 FAR*)(s_095d + a * 0xc + k * 4 + 0x4dd0);
    *(u32 FAR*)(s_095d + b * 0xc + k * 4 + 0x4230) = *(u32 FAR*)(s_095d + a * 0xc + k * 4 + 0x4230);
  }
}
