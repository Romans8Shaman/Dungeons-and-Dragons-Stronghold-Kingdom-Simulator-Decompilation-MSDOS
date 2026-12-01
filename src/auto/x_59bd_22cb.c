#include "ghidra.h"
extern u16 FAR g_8ff7;
extern s8 FAR g_8ffe;
extern int FN f_12c4_0039();
extern int FN f_12f8_002f();
extern int FN f_12f8_0048();
extern int FN f_12ff_002f();
extern int FN f_12ff_003e();
extern int FN f_12ff_0043();
extern int FN f_1322_0025();
extern int FN f_1337_005c();
extern int FN f_1337_007a();
extern int FN f_1356_0057();
extern int FN f_1389_002a();
extern int FN f_1389_003e();
extern int FN f_1389_0048();
extern int FN f_1389_004d();
extern int FN f_59bd_063f();
extern int FN f_59bd_0b39();
extern int FN f_59bd_1c74();
extern int FN f_59bd_2084();


void FN x_59bd_22cb(undefined4 param_1,int param_2)
{
  uint *puVar1;
  undefined4 uVar2;
  char cVar3;
  byte bVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  uint uVar9;
  uint uVar10;
  undefined1 local_120 [80];
  undefined1 local_d0 [80];
  undefined1 local_80 [120];
  int local_8;
  undefined2 uStack_6;
  char local_3;
  
  cVar3 = f_59bd_0b39((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
  if (((cVar3 == '\0') && (-1 < param_2)) && (param_2 < (int)(uint)g_8ffe)) {
    uVar9 = (uint)((ulong)((long)param_2 * 0x34) >> 0x10);
    iVar5 = (int)((long)param_2 * 0x34);
    _local_8 = CONCAT22(0x1726,iVar5);
    if (*((char FAR*)MK_DG(iVar5 + 0x11)) == '\0') {
      *((undefined1 FAR*)MK_DG(iVar5 + 4)) = 0;
      *((undefined1 FAR*)MK_DG(iVar5 + 5)) = 0;
    }
    if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x2b))) & 8) == 0) {
      if (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x2e))) == '\0') {
        if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0xd))) == '\x04') &&
           ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3e))) & 0x200) != 0)) {
          bVar4 = *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x21)));
          cVar3 = f_1389_004d(iVar5,0x1726);
          uVar10 = (uint)bVar4;
          if (cVar3 != '\0') {
            uVar10 = (int)(uint)bVar4 >> 1;
          }
        }
        else {
          bVar4 = f_1356_0057(*(undefined1 FAR*)
                                       ((int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x1d))) + 0x38),
                                      *(undefined1 FAR*)
                                       ((int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x1d))) + 0x39));
          iVar5 = (uint)bVar4 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3a)));
          cVar3 = f_12ff_0043((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
          uVar9 = iVar5 + cVar3;
          uVar10 = uVar9;
        }
        if ((uVar10 != 0) &&
           ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x40))) & 8) != 0)) {
          cVar3 = f_12ff_003e(*(undefined1 FAR*)
                                       ((int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17))) + 0x1a),0);
          uVar10 = uVar10 + (int)cVar3;
          if ((int)uVar10 < 1) {
            uVar10 = 1;
          }
        }
        uVar2 = *(undefined4 FAR*)((int)_local_8 + 0x1d);
        if (((*((uint FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x3e))) & 8) == 0) ||
           (cVar3 = f_12ff_0043((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2))), '\0' < cVar3)) {
          uVar2 = *(undefined4 FAR*)((int)_local_8 + 0x1d);
          if (((*((uint FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x40))) & 0x40) == 0) ||
             (cVar3 = f_12ff_0043((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2))), '\x01' < cVar3)) {
            uVar7 = (undefined2)((ulong)_local_8 >> 0x10);
            iVar5 = (int)_local_8;
            if (((*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(iVar5 + 0x1d)) + 0x3e) & 0x10) == 0) ||
               (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0xd))) != '\x02')) {
              local_3 = f_59bd_1c74((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(iVar5)),uVar10);
              if ((local_3 == '\0') &&
                 ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0xd))) == '\0' &&
                  ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3e))) & 2) != 0)))) {
                cVar3 = f_1389_003e(local_8,uStack_6,0);
                if (cVar3 == '\0') {
                  uVar7 = g_8ff7;
                  uVar6 = f_12ff_002f(local_8,uStack_6,local_120);
                  uVar10 = uVar9;
                  uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                  f_1322_0025(uVar8,uVar9,uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar10)));
                  uVar7 = f_1337_007a(local_80);
                  f_12c4_0039(uVar7,uVar9);
                  uVar7 = f_12f8_0048((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
                  f_12f8_002f(0x55,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(0)));
                  f_59bd_063f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_8,uStack_6);
                  local_3 = '\x01';
                }
              }
              if ((local_3 == '\0') &&
                 ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3e))) & 4) != 0)) {
                cVar3 = f_1389_003e(local_8,uStack_6,0);
                if (cVar3 == '\0') {
                  uVar7 = (undefined2)((ulong)_local_8 >> 0x10);
                  uVar2 = *(undefined4 FAR*)((int)_local_8 + 0x17);
                  if ((*((uint FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x14))) & 1) == 0) {
                    uVar6 = g_8ff7;
                    uVar7 = f_12ff_002f((int)_local_8,uVar7,local_120);
                    uVar10 = uVar9;
                    uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                    f_1322_0025(uVar8,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar9)),uVar10,uVar6);
                    uVar7 = f_1337_007a(local_80);
                    f_12c4_0039(uVar7,uVar9);
                    uVar7 = f_12f8_0048(local_8,uStack_6);
                    f_12f8_002f(5,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(0)));
                    uVar2 = *(undefined4 FAR*)((int)_local_8 + 0x17);
                    puVar1 = ((uint FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x14)));
                    *puVar1 = *puVar1 | 1;
                  }
                }
              }
              if (((local_3 == '\0') &&
                  ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3e))) & 0x400) != 0)) &&
                 (cVar3 = f_1337_005c(*(undefined1 FAR*)
                                               ((int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17))) + 0xe)),
                 cVar3 == '\0')) {
                cVar3 = f_1389_0048((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_8,uStack_6,1);
                if (cVar3 == '\0') {
                  uVar7 = g_8ff7;
                  uVar6 = f_12ff_002f(local_8,uStack_6,local_120);
                  uVar10 = uVar9;
                  uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                  f_1322_0025(uVar8,uVar9,uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar10)));
                  uVar7 = f_1337_007a(local_80);
                  f_12c4_0039(uVar7,uVar9);
                }
                else {
                  uVar7 = g_8ff7;
                  uVar6 = f_12ff_002f(local_8,uStack_6,local_120);
                  uVar10 = uVar9;
                  uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                  f_1322_0025(uVar8,uVar9,uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar10)));
                  uVar7 = f_1337_007a(local_80);
                  f_12c4_0039(uVar7,uVar9);
                }
              }
              if (((local_3 == '\0') &&
                  ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)((int)param_1 + 0x1d) + 0x3e))) & 0x800) != 0)) &&
                 (cVar3 = f_1337_005c(*(undefined1 FAR*)
                                               ((int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17))) + 0xe)),
                 cVar3 == '\0')) {
                cVar3 = f_1389_0048((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_8,uStack_6,2);
                if (cVar3 == '\0') {
                  uVar7 = g_8ff7;
                  uVar6 = f_12ff_002f(local_8,uStack_6,local_120);
                  uVar10 = uVar9;
                  uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                  f_1322_0025(uVar8,uVar9,uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar10)));
                  uVar7 = f_1337_007a(local_80);
                  f_12c4_0039(uVar7,uVar9);
                }
                else {
                  uVar7 = g_8ff7;
                  uVar6 = f_12ff_002f(local_8,uStack_6,local_120);
                  uVar10 = uVar9;
                  uVar8 = f_12ff_002f((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),local_d0);
                  f_1322_0025(uVar8,uVar9,uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar10)));
                  uVar7 = f_1337_007a(local_80);
                  f_12c4_0039(uVar7,uVar9);
                }
              }
            }
            else {
              uVar6 = g_8ff7;
              uVar7 = f_12ff_002f((void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(iVar5)),local_d0);
              f_1322_0025(uVar7,uVar9,uVar6);
              uVar7 = f_1337_007a(local_80);
              f_12c4_0039(uVar7,uVar9);
              uVar7 = f_12f8_0048(local_8,uStack_6);
              f_12f8_002f(0x16,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(0)));
            }
          }
          else {
            uVar7 = g_8ff7;
            uVar6 = f_12ff_002f(local_8,uStack_6,local_d0);
            f_1322_0025(uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar9)));
            uVar7 = f_1337_007a(local_80);
            f_12c4_0039(uVar7,uVar9);
            uVar7 = f_12f8_0048(local_8,uStack_6);
            f_12f8_002f(0x16,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(0)));
          }
        }
        else {
          uVar7 = g_8ff7;
          uVar6 = f_12ff_002f(local_8,uStack_6,local_d0);
          f_1322_0025(uVar6,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(uVar9)));
          uVar7 = f_1337_007a(local_80);
          f_12c4_0039(uVar7,uVar9);
          uVar7 = f_12f8_0048(local_8,uStack_6);
          f_12f8_002f(0x16,(void FAR*)MK_FP((u16)((u32)(_local_8)>>16),(u16)(0)));
        }
      }
      else {
        f_1389_002a((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2);
      }
    }
    else {
      f_59bd_2084((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2);
    }
  }
  return;
}

