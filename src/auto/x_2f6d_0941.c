#include "ghidra.h"
extern char FAR s_07f8[];
#define MK_S07f8(x) ((void FAR*)(s_07f8 + (u16)(x)))
extern u16 FAR g_0881;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90de;
extern int FN f_1379_0043();
extern int FN f_13d5_002f();


void FN x_2f6d_0941(undefined2 param_1,int param_2,char param_3,undefined4 param_4)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  undefined2 uVar5;
  uint local_8;
  byte local_3;
  
  if (param_3 != -1) {
    iVar1 = f_1379_0043(param_1);
    for (local_3 = 0; local_3 < 5; local_3 = local_3 + 1) {
      if (((undefined1 FAR*)&g_90de)[local_3] == param_3) {
        uVar3 = 0;
        while ((uVar3 < g_0881 &&
               ((iVar2 = f_1379_0043(*((undefined2 FAR*)MK_S07f8(uVar3 * 0x13))), iVar2 != iVar1 ||
                (*((int FAR*)MK_S07f8(uVar3 * 0x13 + 2)) != param_2))))) {
          uVar3 = uVar3 + 1;
        }
        if (g_0881 <= uVar3) {
          return;
        }
        local_8 = 0;
        for (uVar4 = 0; uVar4 < g_9097; uVar4 = uVar4 + 1) {
          iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 8))));
          if (iVar2 == iVar1) {
            uVar5 = (undefined2)((ulong)g_908e >> 0x10);
            if ((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 10))) == param_2) &&
               (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0x1a))) == param_3)) {
              local_8 = local_8 + 1;
            }
          }
        }
        if (*((byte FAR*)MK_S07f8(uVar3 * 0x13 + (uint)local_3 + 0xe)) != local_8) {
          *((undefined1 FAR*)MK_S07f8(uVar3 * 0x13 + (uint)local_3 + 0xe)) = (undefined1)local_8;
          iVar2 = f_1379_0043(g_899f);
          if ((iVar2 == iVar1) && (g_899d == param_2)) {
            if ((int)param_4 == 0 && (*(u16 FAR*)((u8 FAR*)&param_4 + 2)) == 0) {
              f_13d5_002f(local_3);
            }
            else {
              *((undefined1 FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)((int)param_4 + (uint)local_3))) = 1;
            }
          }
        }
      }
    }
  }
  return;
}

