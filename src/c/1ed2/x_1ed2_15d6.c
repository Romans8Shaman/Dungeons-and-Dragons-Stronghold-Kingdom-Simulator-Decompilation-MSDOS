/* sks: ret=dxax near=0 */
/* r16z: "busy" check: 1 when DGROUP 0x438 is set, or 0x90e5 is 0, or 0x90e5 is 1 with 0x90e4 set,
   or any of the 3 map cells at (row 0x899d, column 0x899f + 0..2) of the map (far pointer 0x8a09, rows
   of 0x128 bytes, word cells at -4) has bit 3; else 0. Address taken, so DX:AX is reproduced:
   AH = high byte of DGROUP's segment or 0 (the early exits), or of the last cell index*2 (loop);
   DX = the caller's DX on the early exits, DGROUP's segment after the loop. */
#include "ghidra.h"
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
#define B(o) (*(u8 FAR*)MK_DG(o))
#define W(o) (*(u16 FAR*)MK_DG(o))
u32 FN x_1ed2_15d6(void)
{
  u32 d = (u32)get_dx() << 16;
  int i;
  if (B(0x438)) return d | (DGSEG & 0xff00) | 1;
  if (B(0x90e5) == 0) return d | 1;
  if (B(0x90e5) == 1 && B(0x90e4)) return d | (DGSEG & 0xff00) | 1;
  for (i = 0; i < 3; i++) {
    u16 a = (u16)(W(0x899f) + i) * 2;
    u8 FAR *row = *(u8 FAR* FAR*)MK_DG(0x8a09) + (u16)(W(0x899d) * 0x128);
    if (*(u16 FAR*)(row + a - 4) & 8) return ((u32)DGSEG << 16) | (a & 0xff00) | 1;
    if (i == 2) return ((u32)DGSEG << 16) | (a & 0xff00);
  }
  return 0;
}
