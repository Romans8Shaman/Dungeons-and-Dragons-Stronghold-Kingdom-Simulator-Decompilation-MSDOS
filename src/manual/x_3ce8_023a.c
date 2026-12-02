/* sks: ret=dxax near=0 */
/* r12: hand-fixed. Returns a FAR pointer DS:"st"/"nd"/"rd"/"th" (ordinal suffix).
   The r7 C returned only AX, and the difftest compared only AX; callers use DX too
   (found by the DOSBox demo bisect). */
#include "ghidra.h"
u16 sks_get_ds(void);
#pragma aux sks_get_ds = "mov ax,ds" value [ax];

u32 FN x_3ce8_023a(int n)
{
  int r = n % 10;
  u16 off;
  if (r == 1 && n != 0xb) off = 0x4baa;
  else if (r == 2 && n != 0xc) off = 0x4bad;
  else if (r == 3 && n != 0xd) off = 0x4bb0;
  else off = 0x4bb3;
  return (u32)sks_get_ds() << 16 | off;
}
