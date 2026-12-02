#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern char FAR g_240d[];
extern u32 FAR g_8995;
extern u16 FAR g_8a09;
extern u32 FAR g_8a0d;
extern u8 FAR g_91e2;
extern u8 FAR g_92c6;
extern int FN f_1342_0034();
extern int FN f_13b6_0020();
extern int FN f_13f1_0025();
extern int FN f_456d_0aba();
extern int FN f_456d_0f39();
extern int FN f_456d_2e4c();




void FN x_456d_1005(int param_1,int param_2,byte param_3,undefined1 param_4)
{
  byte *pbVar1;
  uint *puVar2;
  byte bVar3;
  int iVar4;
  char NP *pcVar5;
  undefined1 uVar8;
  int iVar6;
  int iVar7;
  
  iVar4 = *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + param_1 * 0x78 + param_2 * 2)));
  bVar3 = *((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9)));
  pcVar5 = ((char FAR*)MK_S095d((uint)bVar3 * 0x27));
  if ((*(uint FAR*)(pcVar5 + 0x121) & 4) != 0) {
    pcVar5 = DGSEG;
    g_91e2 = 1;
  }
  uVar8 = (undefined1)((uint)pcVar5 >> 8);
  iVar6 = f_1342_0034(param_1,param_2,CONCAT11(uVar8,param_3),CONCAT11(uVar8,param_4));
  if ((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 2) == 2) {
    f_456d_0aba(param_1,param_2);
  }
  if (((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 0xf) != 0) ||
     ((*((byte FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) & 0xf) != 0)) {
    f_456d_0f39(param_1,param_2);
  }
  if (((*((byte FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) & 1) != 0) ||
     ((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 1) != 0)) {
    f_456d_0f39(param_1,param_2 + 1);
  }
  if (((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 2) != 0) ||
     ((*((byte FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) & 2) != 0)) {
    f_456d_0f39(param_1 + -1,param_2);
  }
  if (((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 3) == 3) ||
     ((*((byte FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) & 3) == 3)) {
    f_456d_0f39(param_1 + 1,param_2);
    f_456d_0f39(param_1,param_2 + 1);
  }
  if (*((char FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11a)) == '\x02') {
    if ((*((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x128)) & 3) != 0) {
      pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar6 * 9 + 3)));
      *pbVar1 = *pbVar1 | 4;
      puVar2 = ((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x128));
      *puVar2 = *puVar2 & 0xfffc;
    }
    if ((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 4) != 0) {
      if ((*((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x126)) & 3) != 0) {
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar6 * 9 + 3)));
        *pbVar1 = *pbVar1 | 8;
        puVar2 = ((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x126));
        *puVar2 = *puVar2 & 0xfffc;
        f_456d_0f39(param_1 + -2,param_2);
        f_456d_0f39(param_1 + -1,param_2 + -1);
        f_456d_0f39(param_1 + -1,param_2 + 1);
      }
      if ((*((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x12a)) & 3) != 0) {
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar6 * 9 + 3)));
        *pbVar1 = *pbVar1 | 0x10;
        puVar2 = ((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x12a));
        *puVar2 = *puVar2 & 0xfffc;
        f_456d_0f39(param_1 + 1,param_2 + -1);
        f_456d_0f39(param_1 + 1,param_2 + 1);
        f_456d_0f39(param_1 + 2,param_2);
      }
    }
    if ((*((byte FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e)) & 8) != 0) {
      if ((*((uint FAR*)MK_S095d((int)g_8a09 + param_2 * 0x128 + param_1 * 2)) & 3) != 0) {
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar6 * 9 + 3)));
        *pbVar1 = *pbVar1 | 8;
        puVar2 = ((uint FAR*)MK_S095d((int)g_8a09 + param_2 * 0x128 + param_1 * 2));
        *puVar2 = *puVar2 & 0xfffc;
        f_456d_0f39(param_1 + -1,param_2 + -1);
        f_456d_0f39(param_1 + 1,param_2 + -1);
        f_456d_0f39(param_1,param_2 + -2);
      }
      if ((*((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x250)) & 3) != 0) {
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar6 * 9 + 3)));
        *pbVar1 = *pbVar1 | 0x10;
        puVar2 = ((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x250));
        *puVar2 = *puVar2 & 0xfffc;
        f_456d_0f39(param_1 + -1,param_2 + 1);
        f_456d_0f39(param_1 + 1,param_2 + 1);
        f_456d_0f39(param_1,param_2 + 2);
      }
    }
    f_456d_0f39(param_1,param_2);
    f_456d_0f39(param_1 + 1,param_2);
    f_456d_0f39(param_1 + -1,param_2);
    f_456d_0f39(param_1,param_2 + -1);
    f_456d_0f39(param_1,param_2 + 1);
  }
  if (*((char FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11a)) == '\x02') {
    f_456d_0aba(param_1,param_2);
    if ((*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9 + 3))) & 4) != 0) {
      f_456d_2e4c(param_1,param_2);
    }
    if (*((char FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) == '\x04') {
      iVar7 = f_13f1_0025(param_1 + -1,param_2);
      if ((iVar7 == 0) && ((*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9 + 3))) & 8) != 0)) {
        f_456d_0aba(param_1 + -1,param_2);
        f_456d_2e4c(param_1 + -1,param_2);
        f_456d_0f39(param_1 + -1,param_2 + -1);
        f_456d_0f39(param_1 + -1,param_2 + 1);
        f_456d_0f39(param_1 + -2,param_2);
      }
      iVar7 = f_13f1_0025(param_1 + 1,param_2);
      if ((iVar7 == 0) && ((*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9 + 3))) & 0x10) != 0)) {
        f_456d_0aba(param_1 + 1,param_2);
        f_456d_2e4c(param_1 + 1,param_2);
        f_456d_0f39(param_1 + 1,param_2 + -1);
        f_456d_0f39(param_1 + 1,param_2 + 1);
        f_456d_0f39(param_1 + 2,param_2);
      }
    }
    else if (*((char FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x11e)) == '\b') {
      iVar7 = f_13f1_0025(param_1,param_2 + -1);
      if ((iVar7 == 0) && ((*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9 + 3))) & 8) != 0)) {
        f_456d_0aba(param_1,param_2 + -1);
        f_456d_2e4c(param_1,param_2 + -1);
        f_456d_0f39(param_1 + -1,param_2 + -1);
        f_456d_0f39(param_1 + 1,param_2 + -1);
        f_456d_0f39(param_1,param_2 + -2);
      }
      iVar7 = f_13f1_0025(param_1,param_2 + 1);
      if ((iVar7 == 0) && ((*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar4 * 9 + 3))) & 0x10) != 0)) {
        f_456d_0aba(param_1,param_2 + 1);
        f_456d_2e4c(param_1,param_2 + 1);
        f_456d_0f39(param_1 + -1,param_2 + 1);
        f_456d_0f39(param_1 + 1,param_2 + 1);
        f_456d_0f39(param_1,param_2 + 2);
      }
    }
    f_456d_0f39(param_1,param_2);
    f_456d_0f39(param_1 + 1,param_2);
    f_456d_0f39(param_1 + -1,param_2);
    f_456d_0f39(param_1,param_2 + -1);
    f_456d_0f39(param_1,param_2 + 1);
  }
  if ((*((char FAR*)MK_S095d((uint)param_3 * 0x27 + 0x133)) == '\x12') && (g_92c6 < 5)) {
    *((int FAR*)MK_S095d((uint)g_92c6 * 2 + -0x6d44)) = iVar6;
    g_92c6 = g_92c6 + 1;
  }
  if ((*((int FAR*)MK_S095d((uint)param_3 * 0x27 + 0x12e)) != 0) || (*((int FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x12e)) != 0))
  {
    f_13b6_0020();
  }
  return;
}

