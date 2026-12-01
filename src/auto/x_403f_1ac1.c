#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_12ff_0057();
extern int FN f_403f_197d();


void FN x_403f_1ac1(int param_1)
{
  int *piVar1;
  byte bVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  char local_7;
  char local_6;
  
  uVar6 = (undefined2)((ulong)g_908e >> 0x10);
  if (*(char FAR*)((int)g_908e + param_1 * 0x37 + 0x1a) != -1) {
    cVar4 = f_12ff_0057((int)g_908e + param_1 * 0x37,uVar6);
    bVar2 = *(byte FAR*)((int)g_908e + param_1 * 0x37 + 0x1a);
    for (local_6 = '\0'; local_6 < '\x04'; local_6 = local_6 + '\x01') {
      uVar3 = *(undefined4 FAR*)((uint)bVar2 << 2);
      if ((*(int FAR*)((int)uVar3 + local_6 * 2 + 0x76) != 0) && ((int)cVar4 < local_6 + 1)) {
        local_7 = local_6;
        uVar3 = *(undefined4 FAR*)((uint)bVar2 << 2);
        piVar1 = (int FAR*)((int)uVar3 + local_6 * 2 + 0x76);
        *piVar1 = *piVar1 + -1;
        uVar6 = (undefined2)((ulong)g_908e >> 0x10);
        iVar5 = (int)g_908e;
        *((char FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0x36)) =
             *((char FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0x36)) +
             (char)((*((byte FAR*)MK_DG(iVar5 + param_1 * 0x37 + 0x36)) / 6) % 6) * -6;
        bVar2 = *(byte FAR*)((int)g_908e + param_1 * 0x37 + 0xd);
        if ((*(char FAR*)((uint)bVar2 * 0x95 + 0x271c) == '\x03') && ('\x01' < local_6)) {
          local_7 = '\x01';
        }
        iVar5 = (uint)bVar2 * 0x95;
        if ((*((char FAR*)MK_DG(iVar5 + 0x271c)) == '\x01') && ('\x02' < local_7)) {
          local_7 = '\x02';
        }
        cVar4 = f_403f_197d(CONCAT11((char)((uint)iVar5 >> 8),local_7 + '\x01'));
        uVar6 = (undefined2)((ulong)g_908e >> 0x10);
        *(char FAR*)((int)g_908e + param_1 * 0x37 + 0x36) =
             *(char FAR*)((int)g_908e + param_1 * 0x37 + 0x36) + cVar4 * '\x06';
        return;
      }
    }
  }
  return;
}

