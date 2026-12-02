/* sks: ret=dxax near=0 */
/* r16: returns a far pointer into DGROUP (DX:AX = DS:0x6e83 when k == 1, else DS:0x6e7f). */
#include "ghidra.h"
char FAR * FN x_59bd_04a9(int k)
{
  return (char FAR*)MK_DG(k == 1 ? 0x6e83 : 0x6e7f);
}
