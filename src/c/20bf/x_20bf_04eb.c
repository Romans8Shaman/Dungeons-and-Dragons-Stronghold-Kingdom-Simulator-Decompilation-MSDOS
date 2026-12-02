/* sks: ret=ax near=0 */
#include "ghidra.h"
/* glyph width lookup: 0 for control chars, else font[c+0xa1]. Callers use AL only. */
u8 FN x_20bf_04eb(u8 FAR *font, u8 c)
{
  if (c < 0x20) return 0;
  return font[c + 0xa1];
}
