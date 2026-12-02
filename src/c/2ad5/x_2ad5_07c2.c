/* sks: ret=void near=0 */
#include "ghidra.h"
/* store hex digit c (as a value) at obj[0x108] unless it is '0' or the slot is 0xff */
void FN x_2ad5_07c2(u8 FAR *obj, char c)
{
  if (c == '0') return;
  if (obj[0x108] == 0xff) return;
  if (*((u8 FAR*)MK_DG(0x8519 + (int)c)) & 2) obj[0x108] = c - 0x30;
  else obj[0x108] = c - 0x37;
  obj[0x109] = 0;
}
