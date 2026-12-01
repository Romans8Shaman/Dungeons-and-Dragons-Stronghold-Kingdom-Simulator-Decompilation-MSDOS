#include "ghidra.h"
extern char FAR s_0ef4[];
#define MK_S0ef4(x) ((void FAR*)(s_0ef4 + (u16)(x)))
extern char FAR g_240d[];
extern char FAR g_2419[];
extern u16 FAR g_2a4f;
extern u16 FAR g_2a51;
extern u16 FAR g_2a53;
extern u16 FAR g_2a55;
extern char FAR g_45a3[];
extern int FN f_0000_032f();
extern int FN f_0000_05c5();
extern int FN f_0000_0c57();
extern int FN f_0000_0d07();
extern int FN f_0000_2747();
extern int FN f_12a6_0025();
extern int FN f_12a6_0057();




uint FN x_375a_008f(int param_1,int param_2,int param_3,uint param_4,uint param_5)
{
  uint *puVar1;
  int *piVar2;
  uint uVar3;
  undefined2 uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  bool bVar8;
  dword dVar9;
  int local_16;
  int local_14;
  uint local_10;
  uint local_e;
  uint local_c;
  uint local_a;
  
  uVar3 = param_4;
  uVar5 = *((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1322));
  uVar6 = *((uint FAR*)MK_S0ef4(param_1 * 4 + 0xaa2));
  if ((uVar5 < uVar6) ||
     ((uVar5 == uVar6 && (*((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1320)) < *((uint FAR*)MK_S0ef4(param_1 * 4 + 0xaa0)))))) {
    puVar1 = ((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1320));
    uVar6 = param_5 + *((int FAR*)MK_S0ef4(param_1 * 4 + 0x1322)) + (uint)CARRY2(param_4,*puVar1);
    uVar5 = *((uint FAR*)MK_S0ef4(param_1 * 4 + 0xaa2));
    if ((uVar5 <= uVar6) &&
       ((uVar5 < uVar6 || (*((uint FAR*)MK_S0ef4(param_1 * 4 + 0xaa0)) < param_4 + *puVar1)))) {
      uVar5 = *((uint FAR*)MK_S0ef4(param_1 * 4 + 0xaa0));
      puVar1 = ((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1320));
      param_4 = uVar5 - *puVar1;
      param_5 = (*((int FAR*)MK_S0ef4(param_1 * 4 + 0xaa2)) - *((int FAR*)MK_S0ef4(param_1 * 4 + 0x1322))) -
                (uint)(uVar5 < *puVar1);
    }
    local_e = param_5;
    local_10 = param_4;
    if (param_1 == 0) {
      if (((*(u8 FAR*)MK_FP(0x0ef4,0x1322)) <= g_2a51) &&
         (((*(u8 FAR*)MK_FP(0x0ef4,0x1322)) < g_2a51 || ((*(u8 FAR*)MK_FP(0x0ef4,0x1320)) < g_2a4f)))) {
        uVar5 = (g_2a51 - (*(u8 FAR*)MK_FP(0x0ef4,0x1322))) - (uint)(g_2a4f < (*(u8 FAR*)MK_FP(0x0ef4,0x1320)));
        if ((uVar5 < param_5) || ((uVar5 <= param_5 && (g_2a4f - (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) <= param_4))))
        {
          local_c = g_2a4f - (*(u8 FAR*)MK_FP(0x0ef4,0x1320));
          uVar5 = (g_2a51 - (*(u8 FAR*)MK_FP(0x0ef4,0x1322))) - (uint)(g_2a4f < (*(u8 FAR*)MK_FP(0x0ef4,0x1320)));
          local_a = uVar5;
        }
        else {
          local_a = param_5;
          local_c = param_4;
          uVar5 = param_4;
        }
        uVar4 = f_12a6_0025(param_2,param_3,(*(u8 FAR*)MK_FP(0x0ef4,0x1320)),(*(u8 FAR*)MK_FP(0x0ef4,0x1322)),local_c,local_a);
        f_0000_032f(uVar4,uVar5);
        bVar8 = CARRY2((*(u8 FAR*)MK_FP(0x0ef4,0x1320)),local_c);
        (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) = (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) + local_c;
        (*(u8 FAR*)MK_FP(0x0ef4,0x1322)) = (*(u8 FAR*)MK_FP(0x0ef4,0x1322)) + local_a + (uint)bVar8;
        local_10 = param_4 - local_c;
        local_e = (param_5 - local_a) - (uint)(param_4 < local_c);
        dVar9 = LXURSH(CONCAT22(local_a,local_c),4);
        param_3 = (int)dVar9 + param_3;
        param_2 = param_2 + (local_c & 0xf);
      }
      if (local_10 != 0 || local_e != 0) {
        uVar5 = g_2a51 + g_2a55 + (uint)CARRY2(g_2a4f,g_2a53);
        if (((*(u8 FAR*)MK_FP(0x0ef4,0x1322)) <= uVar5) &&
           (((*(u8 FAR*)MK_FP(0x0ef4,0x1322)) < uVar5 || ((*(u8 FAR*)MK_FP(0x0ef4,0x1320)) < g_2a4f + g_2a53)))) {
          uVar5 = ((g_2a51 + g_2a55 + (uint)CARRY2(g_2a4f,g_2a53)) -
                  (*(u8 FAR*)MK_FP(0x0ef4,0x1322))) - (uint)(g_2a4f + g_2a53 < (*(u8 FAR*)MK_FP(0x0ef4,0x1320)));
          if ((uVar5 < local_e) ||
             ((uVar5 <= local_e && ((g_2a4f + g_2a53) - (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) <= local_10))))
          {
            local_c = (g_2a4f + g_2a53) - (*(u8 FAR*)MK_FP(0x0ef4,0x1320));
            local_a = ((g_2a51 + g_2a55 + (uint)CARRY2(g_2a4f,g_2a53)) -
                      (*(u8 FAR*)MK_FP(0x0ef4,0x1322))) - (uint)(g_2a4f + g_2a53 < (*(u8 FAR*)MK_FP(0x0ef4,0x1320)));
          }
          else {
            local_a = local_e;
            local_c = local_10;
          }
          iVar7 = (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) - g_2a4f;
          uVar4 = f_12a6_0025(param_2,param_3,iVar7,
                                      ((*(u8 FAR*)MK_FP(0x0ef4,0x1322)) - g_2a51) -
                                      (uint)((*(u8 FAR*)MK_FP(0x0ef4,0x1320)) < g_2a4f),local_c,local_a);
          f_0000_05c5(uVar4,iVar7);
          bVar8 = CARRY2((*(u8 FAR*)MK_FP(0x0ef4,0x1320)),local_c);
          (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) = (*(u8 FAR*)MK_FP(0x0ef4,0x1320)) + local_c;
          (*(u8 FAR*)MK_FP(0x0ef4,0x1322)) = (*(u8 FAR*)MK_FP(0x0ef4,0x1322)) + local_a + (uint)bVar8;
          bVar8 = local_10 < local_c;
          local_10 = local_10 - local_c;
          local_e = (local_e - local_a) - (uint)bVar8;
          dVar9 = LXURSH(CONCAT22(local_a,local_c),4);
          param_3 = (int)dVar9 + param_3;
          param_2 = param_2 + (local_c & 0xf);
        }
      }
      uVar5 = g_2a51 + g_2a55 + (uint)CARRY2(g_2a4f,g_2a53);
      if ((uVar5 <= (*(u8 FAR*)MK_FP(0x0ef4,0x1322))) &&
         ((uVar5 != (*(u8 FAR*)MK_FP(0x0ef4,0x1322)) || (g_2a4f + g_2a53 <= (*(u8 FAR*)MK_FP(0x0ef4,0x1320)))))) {
        f_0000_0c57((*(u8 FAR*)MK_FP(0x0ef4,0x2420)),(*(u8 FAR*)MK_FP(0x0ef4,0x1320)),(*(u8 FAR*)MK_FP(0x0ef4,0x1322)),0);
      }
      if (local_10 == 0 && local_e == 0) {
        return uVar3 - param_4;
      }
    }
    uVar4 = *(undefined2 FAR*)((char FAR*)g_2419 + 7 + param_1 * 2);
    local_14 = param_3;
    local_16 = param_2;
    while( true ) {
      if ((local_e == 0) && (local_10 == 0)) goto LAB_475a_0460;
      if ((local_e == 0) && (local_10 < 0xc001)) {
        uVar5 = local_10;
      }
      else {
        uVar5 = 0xc000;
      }
      uVar6 = f_0000_0d07(uVar4,local_16,local_14,uVar5);
      if (uVar6 != uVar5) break;
      bVar8 = local_10 < uVar6;
      local_10 = local_10 - uVar6;
      local_e = local_e - bVar8;
      local_16 = f_12a6_0025(local_16 + uVar6,local_14);
      puVar1 = ((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1320));
      uVar5 = *puVar1;
      *puVar1 = *puVar1 + uVar6;
      piVar2 = ((int FAR*)MK_S0ef4(param_1 * 4 + 0x1322));
      *piVar2 = *piVar2 + (uint)CARRY2(uVar5,uVar6);
      local_14 = param_2;
    }
    f_0000_2747((char FAR*)g_45a3,DGSEG,
                  *((undefined2 FAR*)MK_S0ef4(param_1 * 4)),(((undefined2 FAR*)MK_S0ef4(param_1 * 4)))[1]);
    f_12a6_0057();
LAB_475a_0460:
    param_4 = uVar3 - param_4;
  }
  return param_4;
}

