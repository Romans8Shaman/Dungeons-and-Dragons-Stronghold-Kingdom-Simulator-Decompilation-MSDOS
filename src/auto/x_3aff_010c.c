#include "ghidra.h"
extern char FAR g_240d[];
extern u32 FAR g_47f6;
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern char FAR g_4802[];
extern char FAR g_481d[];
extern char FAR g_4829[];
extern char FAR g_4847[];
extern int FN f_0000_2747();
extern int FN f_12bb_007a();


void FN x_3aff_010c(void)
{
  int NP *piVar1;
  int iVar2;
  int local_6;
  int iStack_4;
  
  iVar2 = 0;
  iStack_4 = g_47fc;
  local_6 = g_47fa;
  while (local_6 != 0 || iStack_4 != 0) {
    f_0000_2747((char FAR*)g_4802,DGSEG,
                  local_6,iStack_4,iVar2,*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 5))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 7))),
                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 1))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 3))),
                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0x11))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0x13))));
    iVar2 = iVar2 + 1;
    piVar1 = ((int FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0xb)));
    local_6 = *((int FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 9)));
    iStack_4 = *piVar1;
  }
  f_0000_2747((char FAR*)g_481d,DGSEG,iVar2);
  f_12bb_007a();
  iVar2 = 0;
  iStack_4 = (*(u16 FAR*)((u8 FAR*)&g_47f6 + 2));
  local_6 = (int)g_47f6;
  while (local_6 != 0 || iStack_4 != 0) {
    f_0000_2747((char FAR*)g_4829,
                  DGSEG,local_6,iStack_4,iVar2,
                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 5))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 7))),
                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 1))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 3))),
                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0x11))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0x13))));
    iVar2 = iVar2 + 1;
    piVar1 = ((int FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0xf)));
    local_6 = *((int FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(local_6 + 0xd)));
    iStack_4 = *piVar1;
  }
  f_0000_2747((char FAR*)g_4847,DGSEG,iVar2);
  f_12bb_007a();
  return;
}

