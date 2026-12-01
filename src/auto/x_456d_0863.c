#include "ghidra.h"
extern s8 FAR g_0728;
extern char FAR g_3f38[];
extern u16 FAR g_8ed8;
extern u16 FAR g_8eea;
extern s8 FAR g_9202;
extern int FN f_12ef_004d();
extern int FN f_12ef_0075();
extern int FN f_1398_0025();
extern int FN f_456d_0617();
extern int FN f_456d_0768();
extern int FN f_456d_23d8();


void FN x_456d_0863(undefined2 param_1,undefined2 param_2)
{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  
  bVar1 = false;
  g_9202 = 0;
  for (uVar5 = g_8eea; uVar5 < g_8ed8; uVar5 = uVar5 + 1) {
    iVar4 = *((int FAR*)MK_DG(uVar5 * 2 + 0x360));
    if ((-3 < iVar4) && (iVar4 < 2)) {
      iVar2 = f_12ef_0075(iVar4,0);
      if (((char FAR*)g_3f38 + 0x10)[iVar2 * 3 + *((int FAR*)MK_DG(uVar5 * 2))] != '\0')
      {
        iVar3 = f_456d_0617(iVar4,iVar2);
        f_1398_0025(iVar4,CONCAT11(0x19,((char FAR*)g_3f38 + 0x10)
                                                [iVar2 * 3 + *((int FAR*)MK_DG(uVar5 * 2))]),
                            *((undefined2 FAR*)MK_DG(uVar5 * 2 + 0xa20)),(uint)g_0728 - iVar3,param_1,
                            param_2);
        bVar1 = true;
      }
      iVar2 = iRam0002d2d7;
      if (*((int FAR*)MK_DG(iVar4 * 2 + -0x6e25)) != -1) {
        if (*((char FAR*)MK_DG(iVar4 + -0x6f14)) == '\0') {
          iVar2 = *((int FAR*)MK_DG(iVar4 * 2 + -0x6e25));
          iVar4 = f_456d_0768(iVar4,*((undefined1 FAR*)MK_DG(iVar2 * 0x12 + 7)));
          f_456d_23d8(*((undefined2 FAR*)MK_DG(uVar5 * 2 + 0xa20)),(uint)g_0728 - iVar4,iVar2,param_1
                        ,param_2);
          bVar1 = true;
        }
        else if (iVar4 == -2) {
          iVar4 = f_456d_0768(0xfffe,*(undefined1 FAR*)(iRam0002d2d7 * 0x12 + 7));
          f_456d_23d8(*((int FAR*)MK_DG(uVar5 * 2 + 0xa20)) + -0x30,(uint)g_0728 - iVar4,iVar2,
                        param_1,param_2);
          bVar1 = true;
        }
      }
    }
  }
  if (bVar1) {
    f_12ef_004d(param_1,param_2);
  }
  return;
}

