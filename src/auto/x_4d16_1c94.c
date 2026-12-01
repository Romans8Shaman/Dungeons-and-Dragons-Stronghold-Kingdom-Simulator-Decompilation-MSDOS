#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_1337_005c();
extern int FN f_1356_005c();


int FN x_4d16_1c94(undefined4 param_1,byte param_2)
{
  undefined4 uVar1;
  char cVar2;
  byte bVar3;
  undefined4 NP *puVar4;
  int iVar5;
  undefined2 uVar6;
  byte local_9;
  byte local_8;
  byte local_7;
  undefined4 local_6;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_7 = *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar5 + 0x17) + 0xf)));
  local_8 = *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar5 + 0x1d) + 0x46)));
  if ((local_8 == 0xff) && (local_8 = 0, *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar5 + 0x1d) + 0x53))) < 4))
  {
    local_7 = local_7 >> 1;
  }
  local_6 = (byte FAR*)CONCAT22(*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)local_8 * 4 + 0x5aed))),
                             (byte FAR*)*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)local_8 * 4 + 0x5aeb))));
  while ((*local_6 != 0xff && (*local_6 < local_7))) {
    local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_S117a(local_6)) + 6);
  }
  local_9 = (((byte FAR*)MK_S117a(local_6)))[param_2 + 1];
  if ((param_2 == 3) && (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar5 + 0x17) + 0x1a))) != -1)) {
    puVar4 = ((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)*(byte *)((int)*(undefined4 *)(iVar5 + 0x17) + 0x1a) << 2)));
    uVar1 = *puVar4;
    cVar2 = f_1356_005c(CONCAT11((char)((uint)puVar4 >> 8),
                                         *((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x2b)))));
    local_9 = local_9 - cVar2;
  }
  bVar3 = f_1337_005c(0x14);
  if ((int)(bVar3 + 1) < (int)(char)local_9) {
    iVar5 = (uint)(byte)((char)local_9 >> 7) << 8;
  }
  else {
    iVar5 = CONCAT11((char)local_9 >> 7,1);
  }
  return iVar5;
}

