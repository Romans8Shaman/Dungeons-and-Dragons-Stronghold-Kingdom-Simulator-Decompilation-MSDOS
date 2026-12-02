#include "ghidra.h"
extern u8 FAR g_896f;
extern u8 FAR g_8970;
extern u8 FAR g_8971;
extern u8 FAR g_8980;
extern u16 FAR g_89b9;
extern u16 FAR g_89bb;
extern u16 FAR g_89bd;
extern u16 FAR g_89bf;
extern u16 FAR g_89c1;
extern u16 FAR g_89c3;
extern int FN f_12bb_0039();
extern int FN f_12d3_002a();
extern int FN f_12f8_002a();
extern int FN f_132e_0020();
extern int FN f_59bd_18c6();


void FN x_59bd_199c(void)
{
  f_12bb_0039();
  f_12f8_002a();
  g_8971 = g_8980;
  g_8970 = g_896f;
  f_12d3_002a(g_89b9,g_89bb,0xe249,0xa000);
  f_12d3_002a(g_89bd,g_89bf,0xe249,0xa000);
  f_132e_0020();
  f_12d3_002a(g_89b9,g_89bb,0xe249,0xa000);
  f_12d3_002a(g_89c1,g_89c3,0xe249,0xa000);
  f_59bd_18c6();
  return;
}

