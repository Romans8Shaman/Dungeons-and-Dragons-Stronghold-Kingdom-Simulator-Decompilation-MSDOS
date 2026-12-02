#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern char FAR g_2365[];
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_9012;
extern u16 FAR g_9014;
extern u8 FAR g_90de;
extern int FN f_12c4_0048();
extern int FN f_12c4_005c();
extern int FN f_1337_007a();
extern int FN f_136f_0061();
extern int FN f_13d5_0039();


void FN x_2f6d_18fe(uint param_1,int param_2)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  char NP *pcVar4;
  undefined1 local_56 [80];
  uint local_6;
  byte local_4;
  char local_3;
  
  if (((int)param_1 < 5) &&
     ((local_6 = (uint)*((byte FAR*)MK_S117a(param_1 + 0x9082)), param_2 != 0 || (g_9012 != local_6)))) {
    g_9012 = local_6;
    f_12c4_0048();
    local_4 = ((undefined1 FAR*)&g_90de)[param_1];
    if (local_4 != 0xff) {
      iVar1 = f_136f_0061(g_899f,g_899d);
      if (iVar1 < 0) {
        f_12c4_005c(0x8f6,DGSEG,0xa000);
        *((undefined1 FAR*)MK_S117a(param_1 + 0x9082)) = 0;
      }
      else {
        uVar2 = func_0x0004fb21((char FAR*)g_2365 + 10,param_1 & 0xff);
        g_9014 = uVar2;
        if (uVar2 < local_6) {
          (*(u8 FAR*)((u8 FAR*)&local_6 + 0)) = (undefined1)uVar2;
          *((undefined1 FAR*)MK_S117a(param_1 + 0x9082)) = (undefined1)local_6;
          local_6 = uVar2;
        }
        local_3 = *(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_4 << 2)) + 0x2f);
        if (local_3 != -1) {
          f_13d5_0039(local_6,0xa000);
          pcVar4 = DGSEG;
          uVar3 = f_1337_007a(local_56);
          f_12c4_005c(uVar3,pcVar4);
        }
      }
    }
  }
  return;
}

