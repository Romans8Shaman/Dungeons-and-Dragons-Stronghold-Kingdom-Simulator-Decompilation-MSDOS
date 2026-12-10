/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs */
/* Mandate run (2026-12-09): hand port of x_0403_01b2 (overlay manager
   thunk). The original is exactly: push ds; lea di,[0x8c]; push ds;
   pop es; call 0260; pop ds; ret. The callee x_0403_0260 (a skip:
   artifact:unaff_BP) reads a far pointer from the caller's frame at
   [bp+6], copies a NUL-terminated name (max 12 bytes) to DGROUP:0x8c,
   then opens it with DOS int 21h AH=0x3d; the result (AX handle and
   CF) is this function's result. The auto C called n_0260(DGSEG) as a
   __cdecl function, which never set DI/ES and so diverged on every
   trial. prep/rest reproduce the original's exact stack/register
   setup around a bare near call; BP is never touched, so the callee
   sees the same [bp+6] on both sides. */
#include "ghidra.h"
extern int __near __cdecl n_0260();
void prep(void);   /* push ds; lea di,[0x8c]; push ds; pop es */
#pragma aux prep = 0x1e 0x8d 0x3e 0x8c 0x00 0x1e 0x07 modify exact [di es sp];
void rest(void);   /* pop ds */
#pragma aux rest = 0x1f modify exact [sp];
#pragma aux x_0403_01b2 "_*" value [ax] modify [ax bx cx dx si di es];
int __near x_0403_01b2(void)
{
  int r;
  prep();
  r = n_0260();
  rest();
  return r;
}
