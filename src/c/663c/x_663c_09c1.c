/* sks: ret=dxax near=0 */
/* r15: hand-fixed (deep-suspect): 32-bit value at +0x56 of unit n (far pointer table s_117a)
   plus f_663c_0904(n). The original pushes n with AH = high byte of the word at +0x58. */
#include "ghidra.h"
extern char FAR s_117a[];
extern s32 FN f_663c_0904();

s32 FN x_663c_09c1(u8 n)
{
  u8 FAR *u = ((u8 FAR* FAR*)s_117a)[n];
  s32 v = *(s32 FAR*)(u + 0x56);
  return v + f_663c_0904((u16)(u[0x59] << 8) | n);
}
