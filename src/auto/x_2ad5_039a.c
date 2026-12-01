#include "ghidra.h"
extern u16 FAR g_079e;
extern u16 FAR g_07a0;
extern s8 FAR g_07a7;
extern s8 FAR g_07a8;
extern s8 FAR g_07aa;
extern s8 FAR g_07ad;
extern s8 FAR g_07b4;
extern char FAR g_240d[];
extern s8 FAR g_2a4e;
extern s8 FAR g_7144;
extern char FAR g_7518[];
extern s8 FAR g_8c27;
extern int FN f_12a6_00bb();
extern int FN f_12a6_00d4();
extern int FN f_12a6_00d9();
extern int FN f_12a6_00e3();
extern int FN f_12a6_00ed();
extern int FN f_12ce_0020();
extern int FN f_1337_0048();
extern int FN f_1337_0070();
extern int FN f_1337_007f();
extern int FN f_2ad5_0648();




void FN x_2ad5_039a(byte param_1,int param_2,uint param_3)
{
  char cVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  char *local_a;
  
  if ((g_7144 == '\0') && (param_1 != 0xff)) {
    if ((0x89 < param_1) ||
       (*(int FAR*)((uint)param_1 * 4) == 0 && ((int FAR*)((uint)param_1 * 4))[1] == 0)) {
      f_12ce_0020(0x22);
    }
    if (*(int FAR*)((uint)param_1 * 2 + 0x114) == 0) {
      f_2ad5_0648(CONCAT11((char)((uint)param_1 * 2 >> 8),param_1),param_2);
    }
    else if ((((g_07aa != '\0') && (g_07ad != '\0')) &&
             ((g_07b4 == param_1 ||
              ((param_2 != 1 || (cVar1 = f_12a6_00bb(), cVar1 == '\0')))))) &&
            (((g_8c27 != '1' && ((g_8c27 != '4' && (g_8c27 != '9')))) ||
             ((param_2 != 3 && (param_2 != 4)))))) {
      do {
        if (param_2 != 2) break;
        cVar1 = f_12a6_00bb();
      } while (cVar1 != '\0');
      cVar1 = f_12a6_00bb();
      if (cVar1 != '\0') {
        f_12a6_00e3();
      }
      g_07a8 = 1;
      g_2a4e = 1;
      if (g_079e != 0 || g_07a0 != 0) {
        f_1337_0070(g_079e,g_07a0);
      }
      g_079e = 0;
      iVar3 = 0x1703;
      iVar2 = f_1337_007f(*(undefined2 FAR*)((uint)param_1 * 4),
                                  ((undefined2 FAR*)((uint)param_1 * 4))[1]);
      g_079e = CONCAT22(iVar3,iVar2);
      g_2a4e = 0;
      if (iVar2 != 0 || iVar3 != 0) {
        if (((g_8c27 == '1') || (g_8c27 == '4')) || (g_8c27 == '9')) {
          local_a = (char FAR*)*((uint FAR*)MK_DG(iVar2 + 5));
          if ((char FAR*)g_7518 + 0x18 < local_a) {
            local_a = (char FAR*)g_7518 + 0x18;
          }
        }
        else {
          local_a = (char FAR*)*((undefined2 FAR*)MK_DG(iVar2 + 5));
        }
        pcVar4 = local_a + 0xd;
        iVar2 = f_1337_0048(iVar2,iVar3,pcVar4,
                                    (uint)(((char FAR*)MK_DG(0xfff1)) < local_a) -
                                    (uint)(local_a == ((char FAR*)MK_DG(0xfff2))));
        g_079e = CONCAT22(pcVar4,iVar2);
        g_07a8 = 0;
        *((undefined2 FAR*)MK_DG(iVar2 + 3)) = pcVar4;
        *((int FAR*)MK_DG(iVar2 + 1)) = iVar2 + 0xd;
        uVar5 = (undefined2)((ulong)g_079e >> 0x10);
        iVar2 = (int)g_079e;
        *((undefined2 FAR*)MK_DG(iVar2 + 9)) = (char FAR*)g_240d + 3;
        *((undefined2 FAR*)MK_DG(iVar2 + 7)) = 0x8f92;
        *(undefined2 FAR*)((int)g_079e + 5) = local_a;
        f_12a6_00d4(g_079e + 1,g_07a0);
        f_12a6_00d9(g_079e + 1,g_07a0);
        if ((param_3 < 0x3d) || (0x3f < param_3)) {
          if ((0x3f < param_3) && (param_3 < 0x43)) {
            param_3 = 0x43;
          }
        }
        else {
          param_3 = 0x3c;
        }
        f_12a6_00ed(param_3);
        if (param_2 == 3) {
          g_07a7 = param_1;
        }
        g_07b4 = param_1;
      }
    }
  }
  return;
}

