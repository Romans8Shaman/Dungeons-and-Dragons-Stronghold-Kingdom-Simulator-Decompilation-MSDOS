/* sks: ret=al near=0 */
/* r16: 1 if map cell (key, y) is the current cell (g_899f, g_899d); keys compared
   after f_1379_0043. */
#include "ghidra.h"
extern int FAR g_899f;
extern int FAR g_899d;
extern int FN f_1379_0043();
u8 FN x_456d_05db(int key, int y)
{
  int k = f_1379_0043(key);
  if (k == f_1379_0043(g_899f) && g_899d == y) return 1;
  return 0;
}
