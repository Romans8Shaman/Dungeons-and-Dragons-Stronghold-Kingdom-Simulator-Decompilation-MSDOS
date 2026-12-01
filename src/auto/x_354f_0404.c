#include "ghidra.h"
extern char FAR g_009a[];
extern u16 FAR g_00e4;
extern u16 FAR g_00e6;
extern u16 FAR g_00e8;
extern char FAR g_240d[];
extern s8 FAR g_8980;
extern int FN f_354f_02fb();




undefined2 FN x_354f_0404(undefined4 param_1,int param_2,int param_3)
{
  char *pcVar1;
  uint uVar2;
  int *piVar3;
  undefined2 uVar4;
  char local_4;
  
  if ((((g_00e8 == 0) && (8 < g_00e4)) && (g_00e4 < 0x19)) &&
     (((char FAR*)g_009a + 0x1b <= g_00e6 &&
      ((g_00e6 < (char FAR*)g_009a + 0x1c | 0xeU) != 0))))
  {
    uVar4 = 0;
  }
  else {
    pcVar1 = (char FAR*)g_240d + 3;
    if ((((g_00e8 == 0) &&
         ((pcVar1 = (char FAR*)g_240d + 3, 0x15 < g_00e4 &&
          (pcVar1 = (char FAR*)g_240d + 3, g_00e4 < 0x26)))) &&
        (pcVar1 = (char FAR*)g_240d + 3, ((char FAR*)MK_DG(0x19)) < g_00e6)) &&
       (pcVar1 = ((char FAR*)MK_DG(param_2 * 0xf + 0x19)), g_00e6 <= pcVar1)) {
      uVar2 = (uint)(g_00e6 + -0x1a) / 0xf;
      pcVar1 = ((char FAR*)MK_DG(uVar2 * 0xf + 0x1a));
      if ((uint)((int)g_00e6 - (int)pcVar1) < 0xf) {
        uVar4 = (undefined2)((ulong)param_1 >> 0x10);
        piVar3 = (int FAR*)((int)param_1 + (uVar2 + param_3) * 4);
        pcVar1 = ((char FAR*)MK_DG(0x0));
        if (*piVar3 != 0 || piVar3[1] != 0) {
          f_354f_02fb((int)param_1,uVar4,uVar2,param_3);
          local_4 = (char)uVar2;
          g_8980 = local_4 + '\x01';
          return CONCAT11(0x24,local_4 + '\x01');
        }
      }
    }
    uVar4 = CONCAT11((char)((uint)pcVar1 >> 8),0xff);
  }
  return uVar4;
}

