#include "ghidra.h"
extern char FAR g_1c05[];
extern char FAR g_2339[];
extern char FAR g_2365[];
extern char FAR g_46dc[];
extern char FAR g_4734[];
extern u16 FAR g_4800;
extern char FAR g_4829[];
extern char FAR g_48f9[];
extern char FAR g_4cf8[];
extern char FAR g_4d2f[];
extern char FAR g_4ee9[];
extern char FAR g_4f1d[];
extern char FAR g_4fd5[];
extern char FAR g_502a[];
extern char FAR g_5100[];
extern char FAR g_5127[];
extern int FN f_12a6_0061();
extern int FN f_12bb_007a();
extern int FN f_130c_004d();


undefined2 FN x_5520_03bd(int *param_1,int *param_2,undefined1 *param_3)
{
  char cVar1;
  char *pcVar2;
  
  f_130c_004d();
  cVar1 = f_12a6_0061();
  if (cVar1 == '\0') {
    return 0;
  }
  pcVar2 = (char FAR*)f_12bb_007a();
  while (cVar1 = f_12a6_0061(), cVar1 != '\0') {
    pcVar2 = (char FAR*)f_12bb_007a();
  }
  if (pcVar2 == (char FAR*)g_48f9 + 7) {
LAB_6520_059d:
    if (*param_2 < 0x20) {
      *param_2 = (*param_2 - 7U) % 3 + 7;
      return 0;
    }
    *param_2 = *param_2 + -0x18;
    return 0;
  }
  if ((char FAR*)g_48f9 + 7 < pcVar2) {
    if (pcVar2 == (char FAR*)g_4ee9 + 0x17) {
LAB_6520_0633:
      if (*param_1 + 0x20 < 0xde) {
        *param_1 = *param_1 + 0x20;
        return 0;
      }
      *param_1 = 0xde - (0xdeU - *param_1 & 7);
      return 0;
    }
    if (pcVar2 <= (char FAR*)g_4ee9 + 0x17) {
      if (pcVar2 != ((char FAR*)MK_DG(0x4b34))) {
        if (((char FAR*)MK_DG(0x4b34)) < pcVar2) {
          if ((pcVar2 != (char FAR*)g_4cf8 + 8) &&
             (pcVar2 != (char FAR*)g_4d2f + 7)) {
            return 1;
          }
          if (*param_1 + 8 < 0xde) {
            *param_1 = *param_1 + 8;
            return 0;
          }
          *param_1 = 0xde - (0xdeU - *param_1 & 7);
          return 0;
        }
        if (pcVar2 == ((char FAR*)MK_DG(0x4939))) goto LAB_6520_059d;
        if (pcVar2 != ((char FAR*)MK_DG(0x4b00))) {
          return 1;
        }
      }
      if (*param_1 < 0x15) {
        *param_1 = (*param_1 - 0xcU & 7) + 0xc;
        return 0;
      }
      *param_1 = *param_1 + -8;
      return 0;
    }
    if (pcVar2 != (char FAR*)g_502a + 8) {
      if ((char FAR*)g_502a + 8 < pcVar2) {
        if ((pcVar2 != (char FAR*)g_5100) &&
           (pcVar2 != (char FAR*)g_5127 + 0xc)) {
          return 1;
        }
        if (*param_2 + 0x18 < 0x96) {
          *param_2 = *param_2 + 0x18;
          return 0;
        }
        *param_2 = 0x96 - (0x96U - *param_2) % 3;
        return 0;
      }
      if (pcVar2 == (char FAR*)g_4f1d + 0x14) goto LAB_6520_0633;
      if (pcVar2 != (char FAR*)g_4fd5 + 0x2b) {
        return 1;
      }
    }
    if (*param_2 + 3 < 0x96) {
      *param_2 = *param_2 + 3;
      return 0;
    }
    *param_2 = 0x96 - (0x96U - *param_2) % 3;
    return 0;
  }
  if (pcVar2 == (char FAR*)g_2339 + 0xf) {
LAB_6520_066e:
    *param_3 = 4;
  }
  else {
    if (pcVar2 <= (char FAR*)g_2339 + 0xf) {
      if (pcVar2 != ((char FAR*)MK_DG(0x1655))) {
        if (pcVar2 < ((char FAR*)MK_DG(0x1656))) {
          if ((pcVar2 == ((char FAR*)MK_DG(0x1352))) || (pcVar2 == ((char FAR*)MK_DG(0x1372)))) {
            *param_3 = 3;
            return 0;
          }
          return 1;
        }
        if (pcVar2 != ((char FAR*)MK_DG(0x1675))) {
          if (pcVar2 == (char FAR*)g_1c05 + 8) {
            *param_3 = 1;
            return 0;
          }
          return 1;
        }
      }
      *param_3 = 2;
      return 0;
    }
    if (pcVar2 != (char FAR*)g_4734 + 3) {
      if ((char FAR*)g_4734 + 3 < pcVar2) {
        if ((pcVar2 != (char FAR*)&g_4800) &&
           (pcVar2 != (char FAR*)g_4829 + 0xf)) {
          return 1;
        }
        if (*param_2 < 0xb) {
          *param_2 = (*param_2 - 7U) % 3 + 7;
          return 0;
        }
        *param_2 = *param_2 + -3;
        return 0;
      }
      if (pcVar2 == (char FAR*)g_2365 + 3) goto LAB_6520_066e;
      if (pcVar2 != (char FAR*)g_46dc + 0x24) {
        return 1;
      }
    }
    if (*param_1 < 0x2d) {
      *param_1 = (*param_1 - 0xcU & 7) + 0xc;
    }
    else {
      *param_1 = *param_1 + -0x20;
    }
  }
  return 0;
}

