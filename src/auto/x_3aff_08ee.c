#include "ghidra.h"
extern u16 FAR g_47fe;
extern u16 FAR g_4800;
extern u16 FAR g_90b4;
extern u16 FAR g_90b6;
extern u16 FAR g_90bc;
extern u16 FAR g_90be;
extern int FN f_12a6_0025();
extern int FN f_12ce_0020();
extern int FN f_1337_0070();
extern int FN f_3aff_0721();


undefined1 * FN x_3aff_08ee(undefined2 param_1,undefined2 param_2,uint param_3,int param_4)
{
  uint uVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  bool bVar4;
  sdword n;
  byte *pbVar5;
  ulong b;
  undefined4 local_6;
  
  if (g_90b6 < 0xd93) {
    b = (ulong)g_90b6;
    g_90b6 = g_90b6 + 1;
    n = LXMUL(0x15,b);
    pbVar5 = PADD((byte FAR*)CONCAT22(g_90be,g_90bc),n);
    uVar3 = (undefined2)((ulong)pbVar5 >> 0x10);
    puVar2 = (undefined1 FAR*)f_12a6_0025(pbVar5);
    local_6 = (undefined1 FAR*)CONCAT22(uVar3,puVar2);
  }
  else {
    f_12ce_0020(0x24);
  }
  uVar3 = (undefined2)((ulong)local_6 >> 0x10);
  puVar2 = ((undefined1 FAR*)MK_DG(local_6));
  *(int FAR*)(puVar2 + 7) = param_4;
  *(uint FAR*)(puVar2 + 5) = param_3;
  *local_6 = 0;
  uVar1 = g_47fe;
  *(int FAR*)(puVar2 + 3) = g_4800;
  *(uint FAR*)(puVar2 + 1) = uVar1;
  *(undefined2 FAR*)(puVar2 + 0x13) = 0;
  *(undefined2 FAR*)(puVar2 + 0x11) = 0;
  bVar4 = CARRY2(g_47fe,param_3);
  g_47fe = g_47fe + param_3;
  g_4800 = g_4800 + param_4 + (uint)bVar4;
  *(undefined2 FAR*)(puVar2 + 0xb) = 0;
  *(undefined2 FAR*)(puVar2 + 9) = 0;
  *(undefined2 FAR*)(puVar2 + 0xf) = 0;
  *(undefined2 FAR*)(puVar2 + 0xd) = 0;
  f_3aff_0721(g_90b4,param_1,param_2,param_3,param_4);
  f_1337_0070(param_1,param_2);
  return puVar2;
}

