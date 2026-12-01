#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a09;




undefined2 FN x_2786_0080(int param_1,int param_2)
{
  char *pcVar1;
  undefined2 uVar2;
  
  pcVar1 = (char FAR*)g_240d + 3;
  if ((((param_1 + g_899f < 0x94) &&
       (pcVar1 = (char FAR*)g_240d + 3,
       SCARRY2(param_1,g_899f) == param_1 + g_899f < 0)) &&
      (pcVar1 = (char FAR*)(g_899d - param_2), (int)pcVar1 < 0x3c)) &&
     (pcVar1 = (char FAR*)(g_899d - param_2), param_2 <= g_899d)) {
    uVar2 = CONCAT11(0x24,*(undefined1 FAR*)
                           ((int)g_8a09 + (g_899d - param_2) * 0x128 +
                           (param_1 + g_899f) * 2));
  }
  else {
    uVar2 = CONCAT11((char)((uint)pcVar1 >> 8),3);
  }
  return uVar2;
}

