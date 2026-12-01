#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern s8 FAR g_8ffe;
extern int FN f_0000_26d7();
extern int FN f_12ff_00bb();
extern int FN f_1315_0057();


void FN x_59bd_0256(uint param_1,int param_2)
{
  char *pcVar1;
  undefined2 uVar2;
  uint NP *puVar3;
  int iVar4;
  bool bVar5;
  uint uVar6;
  undefined4 local_8;
  
  uVar2 = *((undefined2 FAR*)MK_S0726(param_1 * 0x34 + 0x19));
  puVar3 = (uint FAR*)*((int FAR*)MK_S0726(param_1 * 0x34 + 0x17));
  local_8 = (uint FAR*)CONCAT22(uVar2,puVar3);
  iVar4 = *((int FAR*)MK_S0726(param_1 * 0x34 + 0x1b));
  f_12ff_00bb(param_1 + 1);
  bVar5 = false;
  for (uVar6 = 0; (int)uVar6 < (int)(uint)g_8ffe; uVar6 = uVar6 + 1) {
    if ((uVar6 != param_1) && (*((int FAR*)MK_S0726(uVar6 * 0x34 + 0x1b)) == iVar4)) {
      bVar5 = true;
    }
    if (*((char FAR*)MK_S0726(uVar6 * 0x34 + 0xc)) != -1) {
      if ((int)param_1 < (int)(uint)*((byte FAR*)MK_S0726(uVar6 * 0x34 + 0xc))) {
        pcVar1 = ((char FAR*)MK_S0726(uVar6 * 0x34 + 0xc));
        *pcVar1 = *pcVar1 + -1;
      }
      else if (*((byte FAR*)MK_S0726(uVar6 * 0x34 + 0xc)) == param_1) {
        *((undefined1 FAR*)MK_S0726(uVar6 * 0x34 + 0xc)) = 0xff;
      }
    }
  }
  if ((int)(param_1 + 1) < (int)(uint)g_8ffe) {
    f_0000_26d7(param_1 * 0x34,0x1726,param_1 * 0x34 + 0x34,0x1726,
                  ((g_8ffe - param_1) + -1) * 0x34);
  }
  g_8ffe = g_8ffe - 1;
  if ((((param_2 != 0) && (!bVar5)) && (puVar3[1] == g_899d)) &&
     ((g_899f - 2U <= *local_8 && (g_899f - 2U <= *local_8)))) {
    puVar3[4] = puVar3[2];
    uVar6 = puVar3[3];
    puVar3[5] = uVar6;
    f_1315_0057(puVar3,uVar2,CONCAT11((char)(uVar6 >> 8),(char)puVar3[6]));
  }
  return;
}

