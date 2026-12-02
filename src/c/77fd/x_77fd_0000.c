/* sks: ret=void near=0 */
/* r16s: g2c output, hand-read against the disassembly (line-wrap loop: g_042e row += 0xb while the text is longer than what fits). Was untestable before the r16s harness fix. */
#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_0000_2d9b();
extern int FN f_12c4_002f();


void FN x_77fd_0000(int param_1,undefined2 param_2)
{
  uint uVar1;
  uint uVar2;
  
  g_042e = 0xc;
  while( true ) {
    g_042c = 0x13;
    if (199 < g_042e + 9U) {
      g_042c = 0x13;
      return;
    }
    uVar1 = f_12c4_002f(param_1,param_2,g_8a25,g_8a27,0xd7,0xed);
    uVar2 = f_0000_2d9b(param_1,param_2);
    if (uVar2 <= uVar1) break;
    param_1 = param_1 + uVar1;
    g_042e = g_042e + 0xb;
  }
  return;
}

