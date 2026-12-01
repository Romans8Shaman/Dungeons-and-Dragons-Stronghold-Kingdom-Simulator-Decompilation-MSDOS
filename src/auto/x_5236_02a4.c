#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern u16 FAR g_9266;
extern int FN f_5236_0000();
extern int FN f_5236_0039();
extern int FN f_5236_0121();
extern int FN f_5236_01b9();
extern int FN f_5236_0600();


undefined2 FN x_5236_02a4(undefined2 param_1,int param_2,uint param_3,int param_4)
{
  uint uVar1;
  int iVar2;
  uint uVar3;
  char cVar4;
  uint uVar5;
  uint uVar6;
  sdword sVar7;
  
  cVar4 = f_5236_0000(param_1,param_2);
  if (cVar4 == '\0') {
    sVar7 = LXRSH(CONCAT22(param_4 + (uint)(0xffec < param_3),param_3 + 0x13),4);
    uVar5 = (uint)sVar7;
    uVar1 = *((uint FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0)));
    if (uVar5 != uVar1) {
      if (uVar5 < uVar1) {
        if (*(int FAR*)&g_0002 == 0) {
          *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = (uVar1 - uVar5) + *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0)));
        }
        else {
          *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = uVar1 - uVar5;
        }
        *(undefined2 FAR*)&g_0002 = 0;
        *(int FAR*)((char FAR*)g_0004 + 4) = param_2;
        *((uint FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = uVar5;
        f_5236_01b9(param_2 + uVar5);
      }
      else {
        iVar2 = *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0)));
        if ((*(int FAR*)&g_0002 == 0) && (uVar5 <= uVar1 + iVar2)) {
          *((uint FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = uVar5;
          if (uVar5 < uVar1 + iVar2) {
            *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = (uVar1 + iVar2) - uVar5;
            *(undefined2 FAR*)&g_0002 = 0;
            *(int FAR*)((char FAR*)g_0004 + 4) = param_2;
            f_5236_01b9(param_2 + uVar5);
          }
          else {
            f_5236_01b9(param_2);
          }
        }
        else {
          uVar6 = 0;
          do {
            uVar6 = f_5236_0121(uVar6);
            if (uVar6 == 0) {
              return 0;
            }
            if (g_9266 <= uVar6) {
              return 0;
            }
            uVar3 = *((uint FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0)));
          } while ((*(int FAR*)&g_0002 != 0) || (uVar3 < uVar5));
          *((uint FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = uVar5;
          *(undefined2 FAR*)&g_0002 =
               *(undefined2 FAR*)((char FAR*)g_0004 + 4);
          if (uVar5 < uVar3) {
            *((int FAR*)MK_FP((u16)((u32)(sVar7)>>16),(u16)(0x0))) = uVar3 - uVar5;
            *(undefined2 FAR*)&g_0002 = 0;
            *(uint FAR*)((char FAR*)g_0004 + 4) = uVar6;
            f_5236_01b9(uVar6 + uVar5);
          }
          else {
            f_5236_01b9(uVar6);
          }
          if (uVar1 < uVar5) {
            uVar5 = uVar1;
          }
          sVar7 = LXLSH((ulong)uVar5,4);
          f_5236_0039(4,uVar6,param_1,param_2,sVar7 + -4);
          f_5236_0600(param_1,param_2);
          param_1 = 4;
        }
      }
    }
  }
  else {
    param_1 = 0;
  }
  return param_1;
}

