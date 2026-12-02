/* sks: ret=dxax near=0 */
/* n-th element of a linked list (next pointer at +1); array form (0x15-byte items) if *p == 0.
   r16z: p kept in its argument slot (volatile) and the counter in SI, as in the original:
   the fatal-error callee f_12ce_0020 (and the int 66h it reaches) sees SI = the counter, and the
   array path leaves SI as the caller's. */
#include "ghidra.h"
extern int FN f_12ce_0020();         /* fatal error */
extern u32 FN f_375a_0cf8();
/* p = *(far*)(p + 1) on p's argument slot [bp+6], loading AX = segment, DX = offset as the original
   does (les bx,[bp+6]; mov ax,es:[bx+3]; mov dx,es:[bx+1]; mov [bp+8],ax; mov [bp+6],dx) */
void next_p(void);
#pragma aux next_p = 0xc4 0x5e 0x06 0x26 0x8b 0x47 0x03 0x26 0x8b 0x57 0x01 0x89 0x46 0x08 0x89 0x56 0x06 \
  modify exact [ax bx dx es];
/* p's offset | segment (mov ax,[bp+6]; or ax,[bp+8]): the null test without touching BX */
u16 p_or(void);
#pragma aux p_or = 0x8b 0x46 0x06 0x0b 0x46 0x08 value [ax] modify exact [ax];
u32 FN x_375a_10ac(u8 FAR * volatile p, u8 n)
{
  u16 i;
  if (p_or() == 0) f_12ce_0020(0xb);
  if (*p == 0) return f_375a_0cf8(p + (u16)n * 0x15);
  for (i = 0; n > i; ) {
    if (p_or() == 0) f_12ce_0020(0xb);
    i++;
    next_p();   /* p = *(u8 FAR* FAR*)(p + 1) */
  }
  if (p_or() == 0) f_12ce_0020(0xb);
  return (u32)p;
}
