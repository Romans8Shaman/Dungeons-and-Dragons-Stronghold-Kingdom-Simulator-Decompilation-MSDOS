#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_8a29;
extern u16 FAR g_8a2b;
extern u16 FAR g_8aa9;
extern u16 FAR g_8aab;
extern u16 FAR g_8ae1;
extern u16 FAR g_8ae3;
extern u16 FAR g_8b05;
extern u16 FAR g_8b07;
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


void FN x_456d_1ea9(int param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)
{
  int iVar1;
  byte bVar2;
  byte bVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint local_10;
  uint local_e;
  int local_c;
  undefined2 local_a;
  undefined2 local_8;
  
  local_10 = (uint)*((byte FAR*)MK_DG(param_3 * 0x12 + 6));
  uVar4 = *((uint FAR*)MK_DG(param_3 * 0x12));
  bVar2 = *((byte FAR*)MK_DG(param_3 * 0x12 + 0xe));
  bVar3 = *((byte FAR*)MK_DG(param_3 * 0x12 + 0x11));
  if (bVar3 < local_10) {
    local_10 = bVar3 + 1;
  }
  iVar5 = param_1 + -1;
  local_c = param_2 + local_10 * -0x26 + -0x32;
  local_e = local_10;
  while (local_e = local_e - 1, -1 < (int)local_e) {
    iVar1 = local_c + 0x26;
    if ((bVar2 == 2) || (0x13 < uVar4)) {
      if (bVar2 < 2) {
        if ((local_e == 0) && ((uVar4 - iVar5 & 0x3f) < 0x20)) {
          uVar6 = uVar4 - iVar5 & 0x3f;
          local_8 = ((undefined2 FAR*)&g_8a2b)[uVar6 * 2];
          local_a = ((undefined2 FAR*)&g_8a29)[uVar6 * 2];
        }
        else {
          local_8 = g_8ae3;
          local_a = g_8ae1;
        }
        if (local_e == 0) {
          uVar6 = (uVar4 + g_899d) % 0xe;
          f_12d3_0034(((undefined2 FAR*)&g_919e)[uVar6 * 2],
                              ((undefined2 FAR*)&g_91a0)[uVar6 * 2],param_1 + 0xe,local_c + 0x8b
                              ,param_4,param_5,0x10,1);
        }
        f_12d3_0034(local_a,local_8,iVar5,iVar1,param_4,param_5,0x10,0);
        if ((uVar4 + local_e + g_899d + iVar5 & 0x1f) < 0x11) {
          uVar6 = uVar4 + local_e + g_899d + iVar5 & 0x1f;
          f_12d3_0034(((undefined2 FAR*)&g_915a)[uVar6 * 2],
                              ((undefined2 FAR*)&g_915c)[uVar6 * 2],
                              iVar5 + ((uint)*(byte FAR*)((uVar4 + local_e + g_899d + iVar5 >> 5
                                                       ) + local_e + g_899d & 0xff) * 0x50) /
                                      0x100,local_c + 0x66,param_4,param_5,0x10,0);
        }
        if ((((uVar4 + local_e) - g_899d) - iVar5 & 0xf) < 7) {
          uVar6 = ((uVar4 + local_e) - g_899d) - iVar5 & 0xf;
          f_12d3_0034(((undefined2 FAR*)&g_913e)[uVar6 * 2],
                              ((undefined2 FAR*)&g_9140)[uVar6 * 2],
                              iVar5 + ((uint)*(byte FAR*)((((((uVar4 + local_e) - g_899d) -
                                                          iVar5 >> 4) + local_e) - g_899d) +
                                                       0xe & 0xff) * 0x50) / 0x100,local_c + 0x66,
                              param_4,param_5,0x10,0);
        }
        uVar6 = (uVar4 + 5) % 7;
        f_12d3_0034(((undefined2 FAR*)&g_9122)[uVar6 * 2],
                            ((undefined2 FAR*)&g_9124)[uVar6 * 2],param_1 + 9,local_c + 0x62,
                            param_4,param_5,0x10,0);
        f_12d3_0034(((undefined2 FAR*)&g_9122)[(uVar4 % 7) * 2],
                            ((undefined2 FAR*)&g_9124)[(uVar4 % 7) * 2],param_1 + 0xd,
                            local_c + 0x62,param_4,param_5,0x10,0);
        uVar6 = (uVar4 + 2) % 7;
        f_12d3_0034(((undefined2 FAR*)&g_9122)[uVar6 * 2],
                            ((undefined2 FAR*)&g_9124)[uVar6 * 2],param_1 + 0x31,local_c + 0x62,
                            param_4,param_5,0x10,0);
        uVar6 = uVar4 + 3 & 7;
        f_12d3_0034(((undefined2 FAR*)&g_9102)[uVar6 * 2],
                            ((undefined2 FAR*)&g_9104)[uVar6 * 2],param_1 + 0x45,local_c + 0x62,
                            param_4,param_5,0x10,0);
        f_12d3_0034(((undefined2 FAR*)&g_9102)[(uVar4 & 7) * 2],
                            ((undefined2 FAR*)&g_9104)[(uVar4 & 7) * 2],param_1 + 0x3b,
                            local_c + 0x62,param_4,param_5,0x10,0);
        f_12d3_0034(((undefined2 FAR*)&g_90ee)[(uVar4 % 5) * 2],
                            ((undefined2 FAR*)&g_90f0)[(uVar4 % 5) * 2],param_1 + 0x27,
                            local_c + 0x62,param_4,param_5,0x10,0);
        f_12d3_0034(((undefined2 FAR*)&g_90ee)[(uVar4 % 5) * 2],
                            ((undefined2 FAR*)&g_90f0)[(uVar4 % 5) * 2],param_1 + 0x3f,
                            local_c + 0x62,param_4,param_5,0x10,0);
      }
      else {
        if (uVar4 < 9) {
          local_8 = ((undefined2 FAR*)&g_8aab)[(uVar4 + 0xe) * 2];
          local_a = ((undefined2 FAR*)&g_8aa9)[(uVar4 + 0xe) * 2];
        }
        else {
          local_8 = g_8b07;
          local_a = g_8b05;
        }
        f_12d3_0034(local_a,local_8,iVar5,iVar1,param_4,param_5,0x10,0);
      }
    }
    else {
      if ((local_10 - 1 == local_e) && (uVar4 < 0xf)) {
        local_8 = ((undefined2 FAR*)&g_8aab)[uVar4 * 2];
        local_a = ((undefined2 FAR*)&g_8aa9)[uVar4 * 2];
      }
      else {
        local_8 = g_8ae3;
        local_a = g_8ae1;
      }
      f_12d3_0034(local_a,local_8,iVar5,iVar1,param_4,param_5,0x10,0);
    }
    local_c = iVar1;
  }
  return;
}

