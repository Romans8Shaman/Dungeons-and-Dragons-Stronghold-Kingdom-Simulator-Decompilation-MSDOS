/* sks: ret=dxax near=0 */
/* r16: returns a far pointer into DGROUP (DX:AX = DS:0x6e74 when k == 1, else DS:0x6e75). */
#include "ghidra.h"
char FAR * FN x_59bd_0000(int k)
{
  return (char FAR*)MK_DG(k == 1 ? 0x6e74 : 0x6e75);
}
