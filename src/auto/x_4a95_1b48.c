#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


void FN x_4a95_1b48(int param_1)
{
  int *piVar1;
  byte *pbVar2;
  
  if ((((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x3f) != '\0') &&
       (*(int FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5e) != 0)) &&
      (piVar1 = (int FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5e), *piVar1 = *piVar1 + -1,
      (*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5d) & 1) != 0)) &&
     (*(int FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5e) == 0)) {
    *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5e) = 10;
    pbVar2 = (byte FAR*)((int)*((undefined4 FAR*)MK_S117a(param_1 * 4)) + 0x5d);
    *pbVar2 = *pbVar2 & 0xfe;
  }
  return;
}

