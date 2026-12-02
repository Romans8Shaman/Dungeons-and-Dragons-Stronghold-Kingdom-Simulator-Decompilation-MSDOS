/* sks: ret=dxax near=0 */
/* r16z: copy the 3x3 block of dwords starting at row a to row b in the two s_095d tables at
   0x4dd0 and 0x4230 (rows of 0x0c bytes = 3 dwords; cell (a+i, j)). Address taken: DX:AX is the
   last dword copied, as the original leaves it. */
#include "ghidra.h"
extern char FAR s_095d[];
#define D(o) (*(u32 FAR*)(s_095d + (u16)(o)))
u32 FN x_3aff_0276(int a, int b)
{
  int i, j;
  u32 v = 0;
  for (i = 0; i < 3; i++)
    for (j = 0; j < 3; j++) {
      D((b + i) * 0x0c + j * 4 + 0x4dd0) = D((a + i) * 0x0c + j * 4 + 0x4dd0);
      v = D((a + i) * 0x0c + j * 4 + 0x4230);
      D((b + i) * 0x0c + j * 4 + 0x4230) = v;
    }
  return v;
}
