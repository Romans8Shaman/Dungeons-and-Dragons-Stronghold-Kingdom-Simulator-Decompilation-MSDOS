#include "ghidra.h"


void FN x_3247_0b55(uint param_1)
{
  uint uVar1;
  
  if (param_1 >> 1 < 0x69) {
    for (uVar1 = 0; uVar1 < 10; uVar1 = uVar1 + 1) {
      *((undefined1 FAR*)MK_DG(uVar1 * 0x69 + (param_1 >> 1) + 0x8fa)) = 0xff;
    }
  }
  return;
}

