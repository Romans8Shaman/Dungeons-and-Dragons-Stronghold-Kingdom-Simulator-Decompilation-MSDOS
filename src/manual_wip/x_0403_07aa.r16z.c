/* sks: ret=void near=1 args=--cmp-dxcf --cmp-regs */
/* x_0403_07aa true-C rewrite attempt - PARKED
   (PROGRESS part 75). The draft below compiles to
   44 bytes against a 24-byte resident slot
   (patch_resident.py requires the replacement to fit the
   original size), and its codegen also parks the first
   term in BX rather than AX. No C form can fit: the two
   ES reads alone are 9 primitive bytes, and the CL-form
   shifts need a frame slot for the count (the immediate
   shift form fails the CX comparison, part 74). The
   hybrid stays official. Original draft header follows.
   x_0403_07aa true-C rewrite attempt: overlay header
   paragraphs = ((ES:[8] + 0x11) >> 4) + ((ES:[0xa] + 0xf)
   >> 4), returned in DX; AX keeps the first term, CL = 4,
   CF is that of the final add, BX must survive. Only the
   two ES reads are asm primitives (Watcom C cannot address
   through ES); adds and shifts are plain C, the shift count
   a volatile u8 local so Watcom emits the mov cl,[slot] /
   shr r,cl form. */
#include "ghidra.h"
u16 rd_es8(void);     /* mov ax,es:[8] */
#pragma aux rd_es8 = 0x26 0xa1 0x08 0x00 value [ax] modify exact [ax];
u16 rd_esa(void);     /* mov dx,es:[0ah] */
#pragma aux rd_esa = 0x26 0x8b 0x16 0x0a 0x00 value [dx] modify exact [dx];
#pragma aux x_0403_07aa "_*" value [dx] modify [ax cx dx];
u16 __near x_0403_07aa(void)
{
  volatile u8 n = 4;
  u16 a = (u16)((rd_es8() + 0x11) >> n);
  u16 d = (u16)((rd_esa() + 0xf) >> n);
  return (u16)(d + a);
}
