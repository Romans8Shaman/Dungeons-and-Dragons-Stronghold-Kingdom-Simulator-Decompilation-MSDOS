/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs */
/* r16z: overlay manager helper (register convention): free paragraphs below the overlay
   area. If the overlay header segment at [12ch] is set, ES = it and the result is ES:[10h] - [120h]
   with CF clear when that does not borrow; otherwise (no header, or a borrow) the result is
   [126h] - [120h] with CF set. A caller keeps the flags (pushf), so CF is part of the result;
   tested with --cmp-dxcf --cmp-regs (DX, CF, BX, CX, ES compared). */
#include "ghidra.h"
extern u16 __near g_0120, g_0126, g_012c;
void set_es(u16 s);
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
u16 rd_es10(void);    /* mov ax,es:[10h] */
#pragma aux rd_es10 = 0x26 0xa1 0x10 0x00 value [ax] modify exact [ax];
u16 sub_cf(u16 a);   /* sub ax,[120h] (DS:0120h = g_0120): the result and CF of the original's subtraction */
#pragma aux sub_cf = 0x2b 0x06 0x20 0x01 parm [ax] value [ax] modify exact [ax];
u16 stc_ax(u16 a);          /* stc */
#pragma aux stc_ax = 0xf9 parm [ax] value [ax] modify exact [];
#pragma aux x_0403_0782 "_*" value [ax] modify [ax es];
u16 __near x_0403_0782(void)
{
  u16 s = g_012c;
  if (s != 0) {
    u16 v;
    set_es(s);
    v = rd_es10();
    if (v >= g_0120) return sub_cf(v);   /* no borrow: CF = 0 */
  }
  return stc_ax(g_0126 - g_0120);
}
