/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR g_90de[];
extern char FAR s_117a[];

void FAR * FN x_59bd_0422(u8 c, int which)
{
  u8 m;
  if (g_90de[c] == 0xff) return MK_DG(0x6e74);
  m = ((u8 FAR* FAR*)s_117a)[g_90de[c]][0x2f];
  if (which == 1) return ((void FAR* FAR*)MK_DG(0x123))[m];
  return ((void FAR* FAR*)MK_DG(0x107))[m];
}
