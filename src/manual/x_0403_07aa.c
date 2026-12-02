/* sks: ret=void near=1 args=--cmp-dxcf --cmp-regs */
/* r16z: overlay manager helper (register convention): for the overlay header at ES:0,
   paragraphs = ((ES:[8] + 0x11) >> 4) + ((ES:[0xa] + 0xf) >> 4), returned in DX (callers compare
   it with BX, which must survive); AX keeps the first term, CL = 4, and CF is that of the final
   add, as in the original. Tested with --cmp-dxcf --cmp-regs (DX, CF, BX, CX, ES compared). */
#include "ghidra.h"
u16 rd_es8(void);     /* mov ax,es:[8] */
#pragma aux rd_es8 = 0x26 0xa1 0x08 0x00 value [ax] modify exact [ax];
u16 rd_esa(void);     /* mov dx,es:[0ah] */
#pragma aux rd_esa = 0x26 0x8b 0x16 0x0a 0x00 value [dx] modify exact [dx];
u16 shr4(u16 v);      /* mov cl,4; shr ax,cl */
#pragma aux shr4 = 0xb1 0x04 0xd3 0xe8 parm [ax] value [ax] modify exact [ax cx];
u16 shr4d(u16 v);     /* shr dx,cl (CL already 4) */
#pragma aux shr4d = 0xd3 0xea parm [dx] value [dx] modify exact [dx];
u16 add_dx_ax(u16 a, u16 d);   /* add dx,ax: the result and CF as the original's last instruction */
#pragma aux add_dx_ax = 0x03 0xd0 parm [ax] [dx] value [dx] modify exact [dx];
#pragma aux x_0403_07aa "_*" value [dx] modify [ax cx dx];
u16 __near x_0403_07aa(void)
{
  u16 a = shr4(rd_es8() + 0x11);
  u16 d = shr4d(rd_esa() + 0xf);
  return add_dx_ax(a, d);
}
