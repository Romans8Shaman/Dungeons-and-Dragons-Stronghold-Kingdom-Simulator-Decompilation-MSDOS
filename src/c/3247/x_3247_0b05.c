/* sks: ret=void near=0 */
/* r15: the r7 C hard-coded the flat-image segment 0x1726; in the real EXE it is the relocated segment of s_0726 (found by the DOSBox village-screen bisect). */
#include "ghidra.h"
extern char FAR s_0726[];
#define SEGOF(s) ((u16)((u32)(void FAR*)(s) >> 16))
extern s8 FAR g_07eb;
extern s8 FAR g_8ffe;
extern s8 FAR g_9096;
extern int FN f_0000_2642();


void FN x_3247_0b05(void)
{
  if (g_9096 == '\0') {
    g_8ffe = 0;
    f_0000_2642(0x8fa,SEGOF(s_0726),0x41a,0);
    f_0000_2642(0x4e0,SEGOF(s_0726),0x41a,0);
  }
  g_07eb = 1;
  return;
}

