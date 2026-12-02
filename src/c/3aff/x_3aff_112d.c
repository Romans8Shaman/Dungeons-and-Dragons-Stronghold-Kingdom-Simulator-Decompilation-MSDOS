/* sks: ret=void near=0 */
#include "ghidra.h"
/* clear the two words at obj+0x11 and obj+0x13 */
void FN x_3aff_112d(u8 FAR *obj)
{
  *(u16 FAR*)(obj + 0x13) = 0;
  *(u16 FAR*)(obj + 0x11) = 0;
}
