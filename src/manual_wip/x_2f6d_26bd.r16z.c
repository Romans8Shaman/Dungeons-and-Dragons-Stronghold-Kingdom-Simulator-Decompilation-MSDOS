/* sks: ret=ax near=0 args=--plant d9097=0-40 --budget 2000000 */
/* r16z: for every record i < DGROUP 0x9097 of the table at far pointer 0x908e (0x37 bytes
   each) whose far pointer at +0 passes f_136f_0034, up to k = f_2f6d_0894(i) times:
   f_1322_003e(i, b, 0) with b = record byte 0x0c - 2 when its bit 0 is set, else 0; stop early when
   it returns 0 (low byte). Address taken: AX = DGROUP's segment (the loop test), as the original. */
#include "ghidra.h"
extern u8 FN f_136f_0034();
extern int FN f_2f6d_0894();
extern u8 FN f_1322_003e();
#define R(i) (*(u8 FAR* FAR*)MK_DG(0x908e) + (u16)((i) * 0x37))
u16 FN x_2f6d_26bd(void)
{
  volatile u8 b[2];                            /* b[1] at bp-1 */
  u16 i;
  int k;
  for (i = 0; i < *(u16 FAR*)MK_DG(0x9097); i++) {
    if (!f_136f_0034(*(u32 FAR*)R(i))) continue;
    for (k = f_2f6d_0894(i); k; k--) {
      if (R(i)[0x0c] & 1) b[1] = R(i)[0x0c] - 2; else b[1] = 0;
      if (!f_1322_003e(i, (u16)b[1], 0)) break;
    }
  }
  return DGSEG;
}
