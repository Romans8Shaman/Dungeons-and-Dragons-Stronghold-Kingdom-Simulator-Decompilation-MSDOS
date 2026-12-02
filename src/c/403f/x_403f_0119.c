/* sks: ret=dxax near=0 */
/* r16: name string (far) for the side of unit k: entry side of the DGROUP:0123 table,
   or DGROUP:55d8 for side >= 7. */
#include "ghidra.h"
extern char FAR s_117a[];
extern char FAR * FAR g_0123[];
char FAR * FN x_403f_0119(u8 k)
{
  u8 side = (((u8 FAR* FAR*)s_117a)[k])[0x2f];
  if (side >= 7) return (char FAR*)MK_DG(0x55d8);
  return g_0123[side];
}
