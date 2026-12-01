#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_12c4_0034();


int FN x_663c_226e(undefined4 param_1,undefined4 param_2,undefined4 param_3,uint param_4,char param_5)
{
  byte bVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int local_4;
  
  uVar2 = f_12c4_0034((int)param_2,(*(u16 FAR*)((u8 FAR*)&param_2 + 2)),(int)param_3,(*(u16 FAR*)((u8 FAR*)&param_3 + 2)));
  if (param_4 < uVar2) {
    if (param_5 == '\x02') {
      local_4 = f_12c4_0034(0x78d8,DGSEG,(int)param_3,
                                    (*(u16 FAR*)((u8 FAR*)&param_3 + 2)));
    }
    else {
      local_4 = f_12c4_0034(0x78db,DGSEG,(int)param_3,
                                    (*(u16 FAR*)((u8 FAR*)&param_3 + 2)));
    }
    iVar3 = 0;
    iVar4 = 0;
    while( true ) {
      uVar5 = (undefined2)((ulong)param_1 >> 0x10);
      if ((*((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + iVar3))) == '\0') ||
         ((int)param_4 <
          (int)(local_4 + iVar4 +
               (uint)*(byte FAR*)((int)param_3 + *((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + iVar3))) + 0xa1)))) break;
      bVar1 = *(byte FAR*)((int)param_3 + *((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + iVar3))) + 0xa1);
      *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3))) = *((undefined1 FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + iVar3)));
      iVar3 = iVar3 + 1;
      iVar4 = iVar4 + (uint)bVar1;
    }
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3))) = 0x2e;
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3 + 1))) = 0x2e;
    iVar4 = iVar3 + 2;
    if (param_5 != '\x02') {
      *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar4))) = 0x2e;
      iVar4 = iVar3 + 3;
    }
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar4))) = 0;
    (*(u16 FAR*)((u8 FAR*)&param_2 + 0)) = (int)param_1;
  }
  return (int)param_2;
}

