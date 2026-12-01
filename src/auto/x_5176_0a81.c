#include "ghidra.h"
extern u16 FAR g_0002;
extern u16 FAR g_007b;
extern char FAR g_240d[];
extern char FAR g_6158[];
extern char FAR g_618b[];
extern int FN f_0000_08fd();
extern int FN f_0000_2747();
extern int FN f_1356_0043();




void FN x_5176_0a81(void)
{
  undefined2 uVar1;
  undefined2 uVar2;
  sdword sVar3;
  undefined1 local_58 [80];
  long local_8;
  int local_4;
  
  local_4 = *(int FAR*)&g_0002;
  sVar3 = LXLSH((ulong)((local_4 - g_007b) + 1),4);
  local_8 = sVar3 + 0x100;
  uVar2 = (undefined2)((ulong)local_8 >> 0x10);
  if (local_8 < 0x8ed28) {
    uVar1 = f_1356_0043(local_58);
    f_0000_2747((char FAR*)g_6158,
                  DGSEG,(void FAR*)MK_FP((u16)((u32)(local_8)>>16),(u16)(uVar1)));
    f_0000_2747((char FAR*)g_618b,
                  DGSEG);
    f_0000_08fd(0x84);
  }
  return;
}

