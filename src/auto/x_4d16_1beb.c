#include "ghidra.h"
extern char FAR g_2227[];
extern s8 FAR g_8ffe;
extern int FN f_4d16_052d();


int FN x_4d16_1beb(undefined4 param_1,byte param_2,byte param_3,int *param_4)
{
  int iVar1;
  undefined4 uVar2;
  char cVar3;
  undefined2 uVar4;
  
  do {
    if ((int)(uint)g_8ffe <= *param_4) {
      return 0;
    }
    uVar2 = *(undefined4 FAR*)(*param_4 * 0x34 + 0x17);
    if (*((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0xf))) <= param_3) {
      uVar4 = (undefined2)((ulong)param_1 >> 0x10);
      if ((*(char FAR*)*(undefined4 FAR*)(*param_4 * 0x34 + 0x1d) != *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x2f)))) &&
         (cVar3 = f_4d16_052d((int)param_1,uVar4,(uint)param_2 * 0x21,
                                (char FAR*)g_2227 + 4,*param_4), cVar3 != '\0')) {
        iVar1 = *param_4;
        *param_4 = *param_4 + 1;
        return iVar1 * 0x34;
      }
    }
    *param_4 = *param_4 + 1;
  } while( true );
}

