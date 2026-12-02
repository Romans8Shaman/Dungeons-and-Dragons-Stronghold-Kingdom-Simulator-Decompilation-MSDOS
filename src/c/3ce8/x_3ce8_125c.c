/* sks: ret=ax near=0 */
#include "ghidra.h"
u16 FN x_3ce8_125c(u8 c)
{
  switch (c) {
  case 0: case 1: case 2: case 3: return c;
  case 4: return 0xa;
  case 5: return 8;
  case 6: return 0xb;
  }
  return 0;
}
