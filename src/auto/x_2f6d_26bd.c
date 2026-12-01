#include "ghidra.h"
extern char FAR g_2365[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1322_003e();
extern int FN f_136f_0034();


void FN x_2f6d_26bd(void)
{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  char local_3;
  
  uVar3 = 0;
  do {
    if (g_9097 <= uVar3) {
      return;
    }
    uVar4 = (undefined2)((ulong)g_908e >> 0x10);
    cVar1 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37))),
                                *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 2))));
    if (cVar1 != '\0') {
      for (iVar2 = func_0x0004ff64((char FAR*)g_2365 + 10,uVar3); iVar2 != 0;
          iVar2 = iVar2 + -1) {
        uVar4 = (undefined2)((ulong)g_908e >> 0x10);
        if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 0xc))) & 1) == 0) {
          local_3 = '\0';
        }
        else {
          local_3 = *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 0xc))) + -2;
        }
        cVar1 = f_1322_003e(uVar3,local_3,0);
        if (cVar1 == '\0') break;
      }
    }
    uVar3 = uVar3 + 1;
  } while( true );
}

