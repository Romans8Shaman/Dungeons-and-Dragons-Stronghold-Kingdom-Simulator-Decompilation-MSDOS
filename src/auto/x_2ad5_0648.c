#include "ghidra.h"
extern char FAR s_0703[];
#define MK_S0703(x) ((void FAR*)(s_0703 + (u16)(x)))
extern u16 FAR g_07a2;
extern u16 FAR g_07a4;
extern u8 FAR g_07a9;
extern u8 FAR g_07ab;
extern u8 FAR g_07ac;
extern u8 FAR g_07b5;
extern char FAR g_240d[];
extern u8 FAR g_2a4e;
extern int FN f_0000_2747();
extern int FN f_12a6_00a7();
extern int FN f_12a6_00ac();
extern int FN f_12a6_00b1();
extern int FN f_12a6_00c5();
extern int FN f_12a6_00de();
extern int FN f_1337_0070();
extern int FN f_1337_007f();




void FN x_2ad5_0648(byte param_1,int param_2)
{
  char cVar1;
  int iVar2;
  int iVar3;
  
  if (((g_07ac != '\0') && (g_07ab != '\0')) &&
     ((g_07b5 == param_1 || ((param_2 != 1 || (iVar2 = f_12a6_00b1(), iVar2 != 1)))))
     ) {
    do {
      if (param_2 != 2) break;
      iVar2 = f_12a6_00b1();
    } while (iVar2 == 1);
    f_12a6_00de();
    g_2a4e = 1;
    g_07a9 = 1;
    if (g_07a2 != 0 || g_07a4 != 0) {
      f_1337_0070(g_07a2,g_07a4);
    }
    g_07a2 = 0;
    iVar3 = 0x1703;
    iVar2 = f_1337_007f(*((undefined2 FAR*)MK_S0703((uint)param_1 * 4)),
                                (((undefined2 FAR*)MK_S0703((uint)param_1 * 4)))[1]);
    g_07a2 = CONCAT22(iVar3,iVar2);
    g_2a4e = 0;
    if (iVar2 != 0 || iVar3 != 0) {
      g_07a9 = 0;
      cVar1 = f_12a6_00a7(iVar2 + 0xd,iVar3,*((undefined2 FAR*)MK_S0703(iVar2 + 5)),0);
      if (cVar1 == '\0') {
        f_0000_2747(0x7d6,DGSEG);
      }
      else {
        f_12a6_00ac(100,0);
        f_12a6_00c5(0);
      }
      g_07b5 = param_1;
    }
  }
  return;
}

