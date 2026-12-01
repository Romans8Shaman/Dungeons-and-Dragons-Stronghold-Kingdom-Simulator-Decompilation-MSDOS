#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_8b09;
extern u16 FAR g_8b0b;
extern u16 FAR g_8b39;
extern u16 FAR g_8b3b;
extern u16 FAR g_8b61;
extern u16 FAR g_8b63;
extern u16 FAR g_90ee;
extern u16 FAR g_90f0;
extern u16 FAR g_9102;
extern u16 FAR g_9104;
extern u16 FAR g_9122;
extern u16 FAR g_9124;
extern u16 FAR g_913e;
extern u16 FAR g_9140;
extern u16 FAR g_915a;
extern u16 FAR g_915c;
extern u16 FAR g_919e;
extern u16 FAR g_91a0;
extern int FN f_12d3_0034();
extern int FN f_456d_1ea9();


void FN x_456d_23d8(int param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)
{
  int iVar1;
  byte bVar2;
  byte bVar3;
  uint uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  uint uVar8;
  uint local_12;
  uint local_c;
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  bVar2 = *((byte FAR*)MK_DG(param_3 * 0x12 + 7));
  if (bVar2 < 2) {
    local_12 = (uint)*((byte FAR*)MK_DG(param_3 * 0x12 + 6));
    uVar4 = *((uint FAR*)MK_DG(param_3 * 0x12));
    bVar2 = *((byte FAR*)MK_DG(param_3 * 0x12 + 0xe));
    bVar3 = *((byte FAR*)MK_DG(param_3 * 0x12 + 0x11));
    if (bVar3 < local_12) {
      local_12 = bVar3 + 1;
    }
    iVar7 = param_1 + -1;
    local_a = param_2 + local_12 * -0x13 + 0x2a;
    local_c = local_12;
    while (uVar6 = g_8b3b, uVar5 = g_8b39, local_c = local_c - 1, -1 < (int)local_c) {
      iVar1 = local_a + 0x13;
      if ((bVar2 == 2) || (0x13 < uVar4)) {
        if (bVar2 < 2) {
          if (local_c == 0) {
            uVar8 = (uVar4 + g_899d) % 0xe;
            f_12d3_0034(((undefined2 FAR*)&g_919e)[uVar8 * 2],
                                ((undefined2 FAR*)&g_91a0)[uVar8 * 2],param_1 + 0xe,
                                local_a + 0x22,param_4,param_5,0x10,1);
          }
          f_12d3_0034(uVar5,uVar6,iVar7,iVar1,param_4,param_5,0x10,0);
          if ((uVar4 + local_c + g_899d + iVar7 & 0x1f) < 0x11) {
            uVar8 = uVar4 + local_c + g_899d + iVar7 & 0x1f;
            f_12d3_0034(((undefined2 FAR*)&g_915a)[uVar8 * 2],
                                ((undefined2 FAR*)&g_915c)[uVar8 * 2],
                                iVar7 + ((int)((uint)*(byte FAR*)((uVar4 + local_c + g_899d +
                                                                iVar7 >> 5) + local_c +
                                                               g_899d & 0xff) * 0x25) >> 8) +
                                3,local_a + 0x10,param_4,param_5,0x10,0);
          }
          if ((((uVar4 + local_c) - g_899d) - iVar7 & 0xf) < 7) {
            uVar8 = ((uVar4 + local_c) - g_899d) - iVar7 & 0xf;
            f_12d3_0034(((undefined2 FAR*)&g_913e)[uVar8 * 2],
                                ((undefined2 FAR*)&g_9140)[uVar8 * 2],
                                iVar7 + ((int)((uint)*(byte FAR*)((((((uVar4 + local_c) - g_899d
                                                                  ) - iVar7 >> 4) + local_c) -
                                                               g_899d) + 0xe & 0xff) * 0x25)
                                        >> 8) + 3,local_a + 0x10,param_4,param_5,0x10,0);
          }
          uVar8 = (uVar4 + 5) % 7;
          f_12d3_0034(((undefined2 FAR*)&g_9122)[uVar8 * 2],
                              ((undefined2 FAR*)&g_9124)[uVar8 * 2],param_1 + 4,local_a + 0xd,
                              param_4,param_5,0x10,0);
          f_12d3_0034(((undefined2 FAR*)&g_9122)[(uVar4 % 7) * 2],
                              ((undefined2 FAR*)&g_9124)[(uVar4 % 7) * 2],param_1 + 6,
                              local_a + 0xd,param_4,param_5,0x10,0);
          uVar8 = (uVar4 + 2) % 7;
          f_12d3_0034(((undefined2 FAR*)&g_9122)[uVar8 * 2],
                              ((undefined2 FAR*)&g_9124)[uVar8 * 2],param_1 + 0x18,local_a + 0xd
                              ,param_4,param_5,0x10,0);
          uVar8 = uVar4 + 3 & 7;
          f_12d3_0034(((undefined2 FAR*)&g_9102)[uVar8 * 2],
                              ((undefined2 FAR*)&g_9104)[uVar8 * 2],param_1 + 0x22,local_a + 0xd
                              ,param_4,param_5,0x10,0);
          f_12d3_0034(((undefined2 FAR*)&g_9102)[(uVar4 & 7) * 2],
                              ((undefined2 FAR*)&g_9104)[(uVar4 & 7) * 2],param_1 + 0x1d,
                              local_a + 0xd,param_4,param_5,0x10,0);
          f_12d3_0034(((undefined2 FAR*)&g_90ee)[(uVar4 % 5) * 2],
                              ((undefined2 FAR*)&g_90f0)[(uVar4 % 5) * 2],param_1 + 0x13,
                              local_a + 0xd,param_4,param_5,0x10,0);
          f_12d3_0034(((undefined2 FAR*)&g_90ee)[(uVar4 % 5) * 2],
                              ((undefined2 FAR*)&g_90f0)[(uVar4 % 5) * 2],param_1 + 0x1f,
                              local_a + 0xd,param_4,param_5,0x10,0);
        }
        else {
          if (uVar4 < 10) {
            local_6 = ((undefined2 FAR*)&g_8b0b)[(uVar4 + 0xc) * 2];
            local_8 = ((undefined2 FAR*)&g_8b09)[(uVar4 + 0xc) * 2];
          }
          else {
            local_6 = g_8b63;
            local_8 = g_8b61;
          }
          f_12d3_0034(local_8,local_6,iVar7,iVar1,param_4,param_5,0x10,0);
        }
      }
      else {
        if ((local_12 - 1 == local_c) && (uVar4 < 0xd)) {
          local_6 = ((undefined2 FAR*)&g_8b0b)[uVar4 * 2];
          local_8 = ((undefined2 FAR*)&g_8b09)[uVar4 * 2];
        }
        else {
          local_6 = g_8b3b;
          local_8 = g_8b39;
        }
        f_12d3_0034(local_8,local_6,iVar7,iVar1,param_4,param_5,0x10,0);
      }
      local_a = iVar1;
    }
  }
  else {
    f_456d_1ea9(param_1,param_2 + 10,param_3,param_4,param_5);
    if (2 < bVar2) {
      f_456d_1ea9(param_1 + 0x5e,param_2 + 10,param_3,param_4,param_5);
    }
  }
  return;
}

