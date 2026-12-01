#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_1337_007a();


undefined2 FN x_2b98_0ac0(undefined4 param_1,undefined2 param_2,undefined2 param_3)
{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x20) == 0) {
    if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 4) == 0) {
      if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x800) == 0) {
        if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar1 + 0x17) + 0x14))) & 1) == 0) {
          if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x200) == 0) {
            if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x80) == 0) {
              if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x40) == 0) {
                uVar2 = *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar1 + 0x1d) + 0x24)));
              }
              else {
                uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
                iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
                uVar2 = f_1337_007a(param_2,param_3,0x83c,
                                            DGSEG,
                                            *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),
                                            *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
              }
            }
            else {
              uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
              iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
              uVar2 = f_1337_007a(param_2,param_3,0x830,DGSEG,
                                          *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),
                                          *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
            }
          }
          else {
            uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
            iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
            uVar2 = f_1337_007a(param_2,param_3,0x823,DGSEG,
                                        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))))
            ;
          }
        }
        else {
          uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
          iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
          uVar2 = f_1337_007a(param_2,param_3,0x817,DGSEG,
                                      *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
        }
      }
      else {
        uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
        iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
        uVar2 = f_1337_007a(param_2,param_3,0x80d,DGSEG,
                                    *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
      }
    }
    else {
      uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
      iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
      uVar2 = f_1337_007a(param_2,param_3,0x803,DGSEG,
                                  *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
    }
  }
  else {
    uVar3 = (undefined2)((ulong)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d))) >> 0x10);
    iVar1 = (int)*((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x1d)));
    uVar2 = f_1337_007a(param_2,param_3,0x7f8,DGSEG,
                                *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x26))));
  }
  return uVar2;
}

