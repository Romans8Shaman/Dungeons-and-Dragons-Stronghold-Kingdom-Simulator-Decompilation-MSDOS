#include "ghidra.h"
extern u32 FAR g_47f6;
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern u16 FAR g_90b6;
extern u32 FAR g_90bc;
extern u16 FAR g_90be;
extern int FN f_12a6_0025();




void FN x_5ed7_733c(void)
{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  byte NP *pbVar4;
  uint uVar5;
  undefined2 uVar6;
  byte *pbVar7;
  sdword sVar8;
  
  uVar1 = g_90be;
  pbVar4 = g_90bc;
  g_47fc = g_90be;
  g_47fa = g_90bc;
  pbVar7 = g_90bc + 0xf;
  pbVar7[0] = 0;
  pbVar7[1] = 0;
  (pbVar4 + 0xd)[0] = 0;
  (pbVar4 + 0xd)[1] = 0;
  pbVar7 = PADD(g_90bc,0x15);
  uVar3 = (undefined2)((ulong)pbVar7 >> 0x10);
  uVar1 = f_12a6_0025(pbVar7);
  uVar6 = (undefined2)((ulong)g_90bc >> 0x10);
  pbVar4 = ((byte FAR*)MK_DG(g_90bc));
  *(undefined2 FAR*)(pbVar4 + 0xb) = uVar3;
  *(undefined2 FAR*)(pbVar4 + 9) = uVar1;
  for (uVar5 = 1; uVar5 < g_90b6 - 1; uVar5 = uVar5 + 1) {
    sVar8 = LXMUL(0x15,(long)(int)uVar5);
    pbVar7 = PADD(g_90bc,sVar8);
    uVar3 = (undefined2)((ulong)pbVar7 >> 0x10);
    iVar2 = f_12a6_0025(pbVar7);
    sVar8 = LXMUL(0x15,(long)(int)uVar5);
    pbVar7 = PADD(g_90bc,sVar8);
    pbVar7 = PADD(pbVar7,0x15);
    uVar6 = (undefined2)((ulong)pbVar7 >> 0x10);
    uVar1 = f_12a6_0025(pbVar7);
    *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 0xb))) = uVar6;
    *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 9))) = uVar1;
    sVar8 = LXMUL(0x15,(long)(int)uVar5);
    pbVar7 = PADD(g_90bc,sVar8);
    pbVar7 = PADD(pbVar7,-0x15);
    uVar6 = (undefined2)((ulong)pbVar7 >> 0x10);
    uVar1 = f_12a6_0025(pbVar7);
    *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 0xf))) = uVar6;
    *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 0xd))) = uVar1;
  }
  sVar8 = LXMUL(0x15,(ulong)g_90b6);
  pbVar7 = PADD(g_90bc,sVar8);
  pbVar7 = PADD(pbVar7,-0x15);
  uVar1 = (undefined2)((ulong)pbVar7 >> 0x10);
  iVar2 = f_12a6_0025(pbVar7);
  (*(u16 FAR*)((u8 FAR*)&g_47f6 + 0)) = iVar2;
  (*(u16 FAR*)((u8 FAR*)&g_47f6 + 2)) = uVar1;
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 0xb))) = 0;
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 9))) = 0;
  sVar8 = LXMUL(0x15,(ulong)g_90b6);
  pbVar7 = PADD(g_90bc,sVar8);
  pbVar7 = PADD(pbVar7,-0x2a);
  uVar6 = (undefined2)((ulong)pbVar7 >> 0x10);
  uVar3 = f_12a6_0025(pbVar7);
  uVar1 = (*(u16 FAR*)((u8 FAR*)&g_47f6 + 2));
  iVar2 = (int)g_47f6;
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)((int)g_47f6 + 0xf))) = uVar6;
  *((undefined2 FAR*)MK_FP((u16)((u32)(g_47f6)>>16),(u16)(iVar2 + 0xd))) = uVar3;
  return;
}

