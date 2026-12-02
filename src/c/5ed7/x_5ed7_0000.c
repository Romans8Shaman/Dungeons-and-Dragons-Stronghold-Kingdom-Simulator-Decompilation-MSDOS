/* sks: ret=dxax near=0 */
/* r16z: allocate a 0x15-byte node from the pool: p = the pool cursor (far pointer DGROUP
   0x90b8) while the count 0x90b6 is below 0xd93, else the fatal error f_12ce_0020(0x24) (p is then
   left uninitialised, as in the original: the frame matches, p at bp-4). Then count++, cursor =
   f_12a6_0025(cursor + 0x15) (offset-only add, then normalised), and p's dwords at 0x11, 9 and 0x0d
   are cleared. Returns p. */
#include "ghidra.h"
extern void FN f_12ce_0020();
extern u32 FN f_12a6_0025();
#define W(o) (*(u16 FAR*)MK_DG(o))
u8 FAR * FN x_5ed7_0000(void)
{
  u8 FAR * volatile p;
  if (W(0x90b6) < 0xd93) p = *(u8 FAR* FAR*)MK_DG(0x90b8);
  else f_12ce_0020(0x24);
  W(0x90b6)++;
  *(u32 FAR*)MK_DG(0x90b8) = f_12a6_0025(W(0x90b8) + 0x15, W(0x90ba));
  *(u32 FAR*)(p + 0x11) = 0;
  *(u32 FAR*)(p + 0x09) = 0;
  *(u32 FAR*)(p + 0x0d) = 0;
  return p;
}
