#include "ghidra.h"
extern char FAR g_3f5e[];
extern u16 FAR g_9014;


undefined2 FN x_2f6d_21ef(byte param_1)
{
  uint uVar1;
  sdword sVar2;
  ulong b;
  uint local_4;
  
  g_9014 = func_0x0004fb21((char FAR*)g_3f5e + 0xf);
  if (g_9014 == 0) {
    local_4 = 0;
  }
  else {
    b = (ulong)g_9014;
    sVar2 = LXMUL(0x50,(ulong)*((byte FAR*)MK_DG(param_1 + 0x9082)));
    sVar2 = LDIV(sVar2,b);
    local_4 = (uint)sVar2;
  }
  uVar1 = local_4;
  if (0x50 < local_4) {
    local_4 = 0x50;
  }
  return CONCAT11((char)(uVar1 >> 8),(undefined1)local_4);
}

