/* sks: ret=void near=0 */
/* Mandate run (2026-12-09, part 123): re-admitted from the auto C (the counted r7 version; the src/demoted file is a different, headerless manual attempt). Header records the configuration the clean re-screen used. */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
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
  
  uVar2 = *((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
  local_4 = f_4a95_18cc(CONCAT11((char)(((uint)param_1 << 2) >> 8),
                                   *((undefined1 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x3e)))));
  if ((((((local_4 < (int)(uint)g_91e6) &&
         (*(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x5e) == 0)) &&
        (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x40) != '\0')) &&
       (((*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x5d) & 1) == 0 &&
        (9 < *(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x45))))) &&
      ((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x49) != -1 &&
       ((local_5 = *(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x49),
        *(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_5 << 2)) + 0x45) < 0x50 ||
        (cVar3 = f_1337_005c(0x28), cVar3 == '\0')))))) &&
     (8 < *(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x2a))) {
    if (*(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_5 << 2)) + 0x45) < 0x28) {
      if (*(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_5 << 2)) + 0x45) < 0x14) {
        return;
      }
      cVar3 = f_1337_005c(0x78);
    }
    else {
      cVar3 = f_1337_005c(0x50);
    }
    if (cVar3 == '\0') {
      f_12f8_0020(0x52,0);
      *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x5e) = 0x19;
      pcVar5 = (char FAR*)g_216e + 0xc;
      f_1322_0025(*((undefined2 FAR*)MK_S117a((uint)param_1 * 4)),(((undefined2 FAR*)MK_S117a((uint)param_1 * 4)))[1],
                          g_8ff7);
      uVar4 = f_1337_007a(local_56);
      f_12c4_0039(uVar4,pcVar5);
      pbVar1 = (byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x5d);
      *pbVar1 = *pbVar1 | 1;
    }
  }
  return;
}

