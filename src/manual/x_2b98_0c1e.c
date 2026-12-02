/* sks: ret=ax near=0 */
/* r14: hand-fixed. D&D-style ability modifier (-3..+3) of unit u's ability a:
   units are a FAR pointer table in segment s_117a. The r7 C read it through DGROUP
   (shown in the demo as a wrong ARMOR CLASS; caught by the bisect and difftest --deep). */
#include "ghidra.h"
extern char FAR s_117a[];

u16 FN x_2b98_0c1e(u8 u, u8 a)
{
  u8 v = ((u8 FAR* FAR*)s_117a)[u][a + 0x29];
  u8 r;
  if (v <= 3) r = 0xfd;
  else if (v <= 5) r = 0xfe;
  else if (v <= 8) r = 0xff;
  else if (v <= 0xc) r = 0;
  else if (v <= 0xf) r = 1;
  else if (v <= 0x11) r = 2;
  else r = 3;
  return r;
}
