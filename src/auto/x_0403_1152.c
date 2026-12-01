#include "ghidra.h"
extern char FAR g_002f[];
extern char FAR g_2270[];
extern char FAR g_240d[];


void FN x_0403_1152(void)
{
  undefined2 uVar1;
  
  uVar1 = entry;
  if (((char FAR*)g_002f)[0x13] != '\0') {
    if (*(int FAR*)((char FAR*)g_002f + 0x18) == 0) {
      if (pcRam00000066 == (char FAR*)g_2270 + 2) {
        uRam00000064 = (*(u8 FAR*)MK_FP(0x1272,0x002f));
        pcRam00000066 = (*(u8 FAR*)MK_FP(0x1272,0x0031));
        ((char FAR*)g_002f)[0x13] = '\0';
      }
    }
    else {
      (**(code **)((char FAR*)g_002f + 0x14))
                (0x1000,DGSEG);
      (**(code **)((char FAR*)g_002f + 0x14))(0x1000);
    }
  }
  return;
}

