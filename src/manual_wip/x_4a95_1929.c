/* sks: ret=void near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern char FAR g_216e[];
extern u16 FAR g_8ff7;
extern u8 FAR g_91e6;
extern int FN f_12c4_0039();
extern int FN f_12f8_0020();
extern int FN f_1322_0025();
extern int FN f_1337_005c();
extern int FN f_1337_007a();
extern int FN f_4a95_18cc();


void FN x_4a95_1929(byte param_1)
{
  byte *pbVar1;
  undefined4 uVar2;
  char cVar3;
  undefined2 uVar4;
  char NP *pcVar5;
  undefined1 local_56 [81];
  byte local_5;
  int local_4;
  
  uVar2 = *(undefined4 FAR*)((uint)param_1 << 2);
  local_4 = f_4a95_18cc(CONCAT11((char)(((uint)param_1 << 2) >> 8),
                                   *((undefined1 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x3e)))));
  if ((((((local_4 < (int)(uint)g_91e6) &&
         (*(int FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x5e) == 0)) &&
        (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x40) != '\0')) &&
       (((*(byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x5d) & 1) == 0 &&
        (9 < *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x45))))) &&
      ((*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x49) != -1 &&
       ((local_5 = *(byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x49),
        *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_5 << 2) + 0x45) < 0x50 ||
        (cVar3 = f_1337_005c(0x28), cVar3 == '\0')))))) &&
     (8 < *(byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x2a))) {
    if (*(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_5 << 2) + 0x45) < 0x28) {
      if (*(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_5 << 2) + 0x45) < 0x14) {
        return;
      }
      cVar3 = f_1337_005c(0x78);
    }
    else {
      cVar3 = f_1337_005c(0x50);
    }
    if (cVar3 == '\0') {
      f_12f8_0020(0x52,0);
      *(undefined2 FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x5e) = 0x19;
      pcVar5 = (char FAR*)g_216e + 0xc;
      f_1322_0025(*(undefined2 FAR*)((uint)param_1 * 4),((undefined2 FAR*)((uint)param_1 * 4))[1],
                          g_8ff7);
      uVar4 = f_1337_007a(local_56);
      f_12c4_0039(uVar4,pcVar5);
      pbVar1 = (byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x5d);
      *pbVar1 = *pbVar1 | 1;
    }
  }
  return;
}

