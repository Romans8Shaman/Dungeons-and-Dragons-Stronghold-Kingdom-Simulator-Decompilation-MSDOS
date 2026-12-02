/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u32 FN f_1337_004d();
extern u16 FN f_1337_0066();
extern u8 FN f_39f8_01da();
extern u16 FN f_0000_2225();

u16 FN x_39f8_081e(u8 slot)
{
  u16 h; u8 r;
  h = f_1337_0066(f_1337_004d(MK_DG(0x47a9), MK_DG(0x8c6c), (u16)slot));
  r = f_39f8_01da(h);
  return (f_0000_2225(h) & 0xff00) | r;
}
