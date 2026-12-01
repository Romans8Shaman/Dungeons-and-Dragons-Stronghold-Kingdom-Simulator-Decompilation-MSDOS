#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))


void FN x_3247_0b55(uint param_1)
{
  uint uVar1;
  
  if (param_1 >> 1 < 0x69) {
    for (uVar1 = 0; uVar1 < 10; uVar1 = uVar1 + 1) {
      *((undefined1 FAR*)MK_S0726(uVar1 * 0x69 + (param_1 >> 1) + 0x8fa)) = 0xff;
    }
  }
  return;
}

