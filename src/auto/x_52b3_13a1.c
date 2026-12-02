#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern int FN f_1315_007a();
extern int FN f_1322_0025();
extern int FN f_1337_007a();
extern int FN f_52b3_06cd();
extern int FN f_52b3_12b7();
extern int FN f_52b3_1353();
extern int FN f_52b3_24c2();


void FN x_52b3_13a1(byte param_1)
{
  byte *pbVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined1 local_d2 [80];
  undefined1 local_82 [120];
  undefined1 local_a [6];
  undefined2 local_4;
  
  uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  uVar3 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  *((byte FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + 0x33))) = *((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33))) ^ 1;
  uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  if ((*((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33))) & 1) == 0) {
    uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
    pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33)));
    *pbVar1 = *pbVar1 & 0xfb;
  }
  else {
    uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
    f_52b3_1353(CONCAT11((char)((uint)param_1 * 0x34 >> 8),*((undefined1 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x1a)))));
    uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
    pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33)));
    *pbVar1 = *pbVar1 | 4;
    local_4 = *((undefined2 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1b));
    f_1315_007a(local_4,0,0,local_a);
  }
  uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  uVar3 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  *((byte FAR*)MK_FP((u16)((u32)(uVar3)>>16),(u16)((int)uVar3 + 0x33))) = *((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33))) & 0xfd;
  f_52b3_06cd((uint)param_1 * 0x34,0x1726,0,0);
  uVar4 = 0x1726;
  uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  if ((*((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x33))) & 1) == 0) {
    uVar5 = 0x1726;
    uVar2 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1d));
    uVar4 = (undefined2)((ulong)uVar2 >> 0x10);
    iVar6 = (int)uVar2;
    f_1322_0025(*((undefined2 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)(iVar6 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)(iVar6 + 0x26))));
    uVar4 = f_1337_007a(local_82);
    f_52b3_24c2(uVar4,uVar5);
  }
  else {
    f_52b3_12b7(CONCAT11((char)((uint)local_d2 >> 8),param_1),local_d2);
    uVar5 = f_1337_007a(local_82);
    f_52b3_24c2((void FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)(uVar5)));
  }
  return;
}

