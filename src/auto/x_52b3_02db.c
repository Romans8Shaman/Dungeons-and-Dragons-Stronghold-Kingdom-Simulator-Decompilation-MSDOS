#include "ghidra.h"
extern int FN f_0000_2d31();
extern int FN f_0000_2d9b();


undefined1 * FN x_52b3_02db(char param_1,undefined1 *param_2,undefined4 param_3)
{
  bool bVar1;
  uint uVar2;
  uint uVar3;
  char local_3;
  
  local_3 = '\0';
  bVar1 = false;
  uVar3 = 0;
  while( true ) {
    uVar2 = f_0000_2d9b((int)param_3,(*(u16 FAR*)((u8 FAR*)&param_3 + 2)));
    if (uVar2 <= uVar3) break;
    if (*((char FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)((int)param_3 + uVar3))) == ',') {
      local_3 = local_3 + '\x01';
      if (bVar1) break;
    }
    else if (local_3 == param_1) {
      *param_2 = *((undefined1 FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)((int)param_3 + uVar3)));
      param_2 = (undefined1 FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(undefined1 FAR*)param_2 + 1);
      bVar1 = true;
    }
    uVar3 = uVar3 + 1;
  }
  if (bVar1) {
    *param_2 = 0;
  }
  else {
    f_0000_2d31((undefined1 FAR*)param_2,(*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(int)param_3,(*(u16 FAR*)((u8 FAR*)&param_3 + 2)));
  }
  return (undefined1 FAR*)param_2;
}

