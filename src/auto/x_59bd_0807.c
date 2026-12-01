#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_8ffe;
extern int FN f_1356_0057();
extern int FN f_1389_003e();
extern int FN f_59bd_1c74();


void FN x_59bd_0807(int param_1)
{
  byte bVar1;
  char cVar2;
  int NP *piVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  undefined4 local_6;
  
  piVar3 = ((int FAR*)MK_S0726(param_1 * 0x34));
  local_6 = (int FAR*)CONCAT22(0x1726,piVar3);
  if ((*(uint FAR*)((int)*(undefined4 FAR*)((int)piVar3 + 0x1d) + 0x3e) & 4) != 0) {
    for (iVar6 = 0; iVar6 < (int)(uint)g_8ffe; iVar6 = iVar6 + 1) {
      if ((iVar6 != param_1) &&
         (uVar4 = *local_6 - *((int FAR*)MK_S0726(iVar6 * 0x34)), uVar5 = (int)uVar4 >> 0xf,
         (int)((uVar4 ^ uVar5) - uVar5) < 0x32)) {
        bVar1 = f_1356_0057(6,6);
        uVar4 = (uint)bVar1;
        cVar2 = f_1389_003e(iVar6 * 0x34,0x1726,1);
        if (cVar2 != '\0') {
          uVar4 = (int)uVar4 >> 1;
        }
        f_59bd_1c74(piVar3,0x1726,iVar6 * 0x34,0x1726,uVar4);
      }
    }
  }
  return;
}

