#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_90e6;
extern int FN f_3ce8_1b1d();


undefined2 FN x_3ce8_1b51(byte param_1)
{
  char cVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined1 uVar5;
  undefined4 *puVar4;
  byte local_4;
  
  uVar3 = f_3ce8_1b1d();
  uVar5 = (undefined1)((uint)uVar3 >> 8);
  local_4 = param_1;
  do {
    puVar4 = (undefined4 FAR*)CONCAT11(uVar5,local_4);
    if ((((local_4 < g_90e6) &&
         (puVar4 = (undefined4 FAR*)CONCAT11(uVar5,local_4), local_4 != (byte)uVar3)) &&
        (puVar4 = (undefined4 FAR*)CONCAT11(uVar5,local_4), local_4 != param_1)) &&
       (puVar4 = ((undefined4 FAR*)MK_S117a((uint)local_4 << 2)), *((char FAR*)MK_S117a((int)*puVar4 + 0x3d)) != '\0')) {
      uVar2 = *((undefined4 FAR*)MK_S117a((uint)local_4 << 2));
      cVar1 = *((char FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x3f)));
      uVar5 = (undefined1)(((uint)local_4 << 2) >> 8);
      puVar4 = (undefined4 FAR*)CONCAT11(uVar5,cVar1);
      if (cVar1 == *(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3f)) {
        return CONCAT11(uVar5,local_4);
      }
    }
    local_4 = local_4 + 1;
    uVar5 = (undefined1)((uint)puVar4 >> 8);
    if (g_90e6 <= local_4) {
      local_4 = 0;
    }
  } while (local_4 != param_1);
  return CONCAT11(uVar5,0xff);
}

