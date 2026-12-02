/* sks: ret=ax near=0 args= */
/* r16z: hit test: first of g_8ffe entries (0x34 bytes in s_0726) whose sprite box contains
   (x, y), else -1. Entry: far table at +0x13 indexed by the frame byte +0x12 gives the sprite (far;
   half width +0x17, height +0x0d); centre x +0x26, foot y +0x28. Box: x in [cx-w-12, cx+w-12],
   y in [fy-h-7, fy-7]. The auto C lost the far pointers. */
#include "ghidra.h"
extern char FAR s_0726[];
extern u8 FAR g_8ffe;
int FN x_03aa_005b(int x, int y)
{
  int i;
  for (i = 0; i < (int)g_8ffe; i++) {
    u8 FAR * FAR *tbl = *(u8 FAR * FAR * FAR *)(s_0726 + i * 0x34 + 0x13);
    u8 FAR *sp = tbl[(u8)s_0726[i * 0x34 + 0x12]];
    int cx = *(int FAR*)(s_0726 + i * 0x34 + 0x26);
    int fy = *(int FAR*)(s_0726 + i * 0x34 + 0x28);
    int w = *(int FAR*)(sp + 0x17);
    if (x < cx - w - 12) continue;
    if (x > cx + w - 12) continue;
    if (y < fy - *(int FAR*)(sp + 0xd) - 7) continue;
    if (y > fy - 7) continue;
    return i;
  }
  return -1;
}
