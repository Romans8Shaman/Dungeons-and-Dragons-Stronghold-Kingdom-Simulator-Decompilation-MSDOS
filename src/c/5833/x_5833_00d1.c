/* sks: ret=dxax near=0 */
/* r16: returns a far pointer into DGROUP (DX:AX): DS:6b34 when the current unit
   (f_1356_0034, 0xff = none) has its +0x34 flag set, else DS:6b2f. */
#include "ghidra.h"
extern char FAR s_117a[];
extern int FN f_1356_0034();
char FAR * FN x_5833_00d1(void)
{
  u8 k = (u8)f_1356_0034();
  if (k == 0xff || (((char FAR* FAR*)s_117a)[k])[0x34] == 0) return (char FAR*)MK_DG(0x6b2f);
  return (char FAR*)MK_DG(0x6b34);
}
