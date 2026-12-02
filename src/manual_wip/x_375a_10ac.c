/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern int FN f_12ce_0020();         /* fatal error */
extern u32 FN f_375a_0cf8();

/* n-th element of a linked list (next pointer at +1); array form (0x15-byte items) if *p == 0 */
u32 FN x_375a_10ac(u8 FAR *p, u8 n)
{
  u16 i;
  if ((u32)p == 0) f_12ce_0020(0xb);
  if (*p == 0) return f_375a_0cf8(p + (u16)n * 0x15);
  for (i = 0; n > i; ) {
    if ((u32)p == 0) f_12ce_0020(0xb);
    i++;
    p = *(u8 FAR* FAR*)(p + 1);
  }
  if ((u32)p == 0) f_12ce_0020(0xb);
  return (u32)p;
}
