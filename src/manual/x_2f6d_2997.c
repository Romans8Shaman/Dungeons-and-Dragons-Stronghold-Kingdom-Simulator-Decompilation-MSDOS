/* sks: ret=void near=0 */
#include "ghidra.h"
extern s8 FAR g_9016;
extern u16 FAR g_92c8;
extern int FN f_12d3_002a();
extern int FN f_130c_0039();

/* Borland keeps the table index in SI (saved in the prologue). Some callees can
   unwind straight past this frame, so the index left in SI is observable: copy it there. */
void keep_in_si(uint v);
#pragma aux keep_in_si = 0x89 0xc6 parm [ax] modify exact [si];

/* Picks a palette entry from the 0x9033 table by g_92c8 and passes it to f_12d3_002a. */
void FN x_2f6d_2997(void)
{
  uint i;

  g_9016 = 1;
  if (g_92c8 < 0xf) i = g_92c8;
  else i = g_92c8 - 0xf;
  if (0xe < i) i = 0xe;
  i = (uint)(i * 0xc) / 0xf;
  keep_in_si(i);
  f_12d3_002a(*((undefined2 FAR*)MK_DG(i * 4 - 0x6fcd)),*((undefined2 FAR*)MK_DG(i * 4 - 0x6fcb)),0xc510,0xa000);
  f_130c_0039();
}
