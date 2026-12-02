/* sks: ret=dxax near=0 */
/* r16w: change directory to path p (f_0000_0865 = RTL chdir); on success, if p starts with a
   drive letter "X:", also select that drive (f_0000_09a2 = setdisk, toupper(X) - 'A'; toupper =
   f_0000_0e30). The address is taken: DX:AX is the last callee's result, as in the original. */
#include "ghidra.h"
extern u32 FN f_0000_0865();
extern u32 FN f_0000_0e30();
extern u32 FN f_0000_09a2();
u32 FN x_2463_016c(char FAR *p)
{
  u32 r = f_0000_0865(p);
  s8 c;
  if ((u16)r != 0) return r;
  r = f_0000_0e30((int)p[0]);
  c = (s8)r;
  if (p[1] != ':' || c < 0x41 || c > 0x5a) return r;
  return f_0000_09a2((int)(u16)f_0000_0e30((int)c) - 0x41);
}
