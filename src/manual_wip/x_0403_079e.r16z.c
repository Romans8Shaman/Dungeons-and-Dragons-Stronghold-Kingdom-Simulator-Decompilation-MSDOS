/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs */
/* x_0403_079e true-C rewrite attempt - PARKED (PROGRESS
   part 74). This draft passes both difftests (fixcheck f122)
   but compiles to 24 bytes; x_0403_079e is a RESIDENT
   function and patch_resident.py requires the replacement to
   fit the original 12-byte slot ("C 24 > original 12 or entry
   not first", same rule that keeps x_0403_0782 difftest-only).
   The only C form small enough uses Watcom's shr ax,4
   immediate form, which leaves CX = 0 where the original
   leaves CL = 4 - and CX is part of this function's verified
   contract (--cmp-dxcf --cmp-regs, planted CX compared).
   Lowering the register comparison is not an option, so the
   rewrite is parked and the hybrid stays official.
   Draft as attempted: only the ES:[8] read is an asm
   primitive (Watcom C cannot address through ES - a
   __based(__segname("ES")) pointer emits a link-time fixup
   the harness linker rejects); the add and shift are plain
   C, the shift count a volatile u8 local so Watcom emits
   mov cl,[slot] / shr ax,cl, leaving CH untouched and CF as
   the original's shr does. */
#include "ghidra.h"
u16 rd_es8(void);     /* mov ax,es:[8] */
#pragma aux rd_es8 = 0x26 0xa1 0x08 0x00 value [ax] modify exact [ax];
#pragma aux x_0403_079e "_*" value [ax] modify [ax cx];
u16 __near x_0403_079e(void)
{
  volatile u8 n = 4;
  return (u16)((rd_es8() + 0x11) >> n);
}
