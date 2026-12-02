/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs */
/* r16z: overlay manager helper (register convention): header paragraphs of the overlay
   header at ES:0, (ES:[8] + 0x11) >> 4, in AX; CL = 4 and CF as the original's shr leaves them.
   Tested with --cmp-dxcf --cmp-regs (DX, CF, BX, CX, ES compared). */
#include "ghidra.h"
u16 rd_es8(void);     /* mov ax,es:[8] */
#pragma aux rd_es8 = 0x26 0xa1 0x08 0x00 value [ax] modify exact [ax];
u16 shr4(u16 v);      /* mov cl,4; shr ax,cl */
#pragma aux shr4 = 0xb1 0x04 0xd3 0xe8 parm [ax] value [ax] modify exact [ax cx];
#pragma aux x_0403_079e "_*" value [ax] modify [ax cx];
u16 __near x_0403_079e(void)
{
  return shr4(rd_es8() + 0x11);
}
