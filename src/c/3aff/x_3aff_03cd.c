/* sks: ret=void near=0 args= */
/* r16z: reset two 12-byte animation entries i (tables at s_095d:0x4dd0 and 0x4230):
   long +0 = long +4 and long +8 = long +4. The auto C took the tables as DS offsets. */
#include "ghidra.h"
extern char FAR s_095d[];
void FN x_3aff_03cd(int i)
{
  *(long FAR*)(s_095d + i * 0xc + 0x4dd0) = *(long FAR*)(s_095d + i * 0xc + 0x4dd4);
  *(long FAR*)(s_095d + i * 0xc + 0x4dd8) = *(long FAR*)(s_095d + i * 0xc + 0x4dd4);
  *(long FAR*)(s_095d + i * 0xc + 0x4230) = *(long FAR*)(s_095d + i * 0xc + 0x4234);
  *(long FAR*)(s_095d + i * 0xc + 0x4238) = *(long FAR*)(s_095d + i * 0xc + 0x4234);
}
