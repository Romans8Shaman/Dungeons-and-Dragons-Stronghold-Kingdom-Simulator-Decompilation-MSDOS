#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u32 FAR g_9092;
extern int FN f_12d3_0034();
extern int FN f_1337_0025();
extern int FN f_2b98_11c1();


void FN x_2b98_1035(byte param_1,undefined2 param_2,undefined2 param_3)
{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int NP *piVar8;
  int local_e;
  undefined2 uStack_c;
  
  iVar4 = (uint)param_1 * 0x34;
  uStack_c = *((undefined2 FAR*)MK_S0726(iVar4 + 0x15));
  local_e = *((int FAR*)MK_S0726(iVar4 + 0x13));
  piVar8 = ((int FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(local_e + (uint)*(byte *)(iVar4 + 0x12) * 4)));
  iVar6 = piVar8[1];
  iVar1 = *piVar8;
  piVar8 = ((int FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(local_e + (uint)*(byte *)(iVar4 + 0x30) * 4)));
  if (*piVar8 == 0 && piVar8[1] == 0) {
    local_e = (int)g_9092;
    uStack_c = (*(u16 FAR*)((u8 FAR*)&g_9092 + 2));
  }
  piVar8 = ((int FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(local_e + (uint)*(byte *)(iVar4 + 0x30) * 4)));
  iVar2 = piVar8[1];
  iVar3 = *piVar8;
  uVar7 = 0x1726;
  local_e = local_e + (uint)*((byte FAR*)MK_S0726(iVar4 + 0x30)) * 4;
  iVar5 = f_1337_0025(*((undefined2 FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(local_e + 0x58))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(local_e + 0x5a))),
                              CONCAT11((char)((uint)param_1 * 0x34 >> 8),
                                       *((undefined1 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x31))));
  if (*((char FAR*)MK_S0726(iVar4 + 0x30)) == '\r') {
    iVar6 = *((int FAR*)MK_S0726(iVar4 + 0x28));
  }
  else if (*((char FAR*)MK_S0726(iVar4 + 0x30)) == '\f') {
    iVar6 = *((int FAR*)MK_S0726(iVar4 + 0x28)) - *((int FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(iVar1 + 0xd)));
  }
  else {
    iVar6 = *((int FAR*)MK_S0726(iVar4 + 0x28)) - (*((int FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(iVar1 + 0xd))) >> 1);
  }
  f_12d3_0034(iVar5 + 6,uVar7,*((undefined2 FAR*)MK_S0726(iVar4 + 0x26)),iVar6,param_2,param_3,0x10,
                      *((undefined1 FAR*)MK_S0726(iVar4 + 0x33)));
  *((char FAR*)MK_S0726(iVar4 + 0x31)) = *((char FAR*)MK_S0726(iVar4 + 0x31)) + '\x01';
  if (*((byte FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(iVar3 + 0x1b))) <= *((byte FAR*)MK_S0726(iVar4 + 0x31))) {
    if (*((char FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(iVar3 + 0x1a))) == -1) {
      *((undefined1 FAR*)MK_S0726(iVar4 + 0x30)) = 0;
    }
    else {
      *((undefined1 FAR*)MK_S0726(iVar4 + 0x31)) = *((undefined1 FAR*)MK_FP((u16)((u32)(g_9092)>>16),(u16)(iVar3 + 0x1a)));
    }
  }
  f_2b98_11c1(iVar4,0x1726);
  return;
}

