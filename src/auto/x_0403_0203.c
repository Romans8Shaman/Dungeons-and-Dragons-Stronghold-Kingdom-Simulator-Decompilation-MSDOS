#include "ghidra.h"
extern char FAR s_125d[];
#define MK_S125d(x) ((void FAR*)(s_125d + (u16)(x)))
extern char FAR g_0004[];
extern u16 FAR g_0077;
extern u16 FAR g_008b;
extern char FAR g_240d[];
extern int __near __cdecl n_0260();


void __near __cdecl x_0403_0203(void)
{
  byte *pbVar1;
  byte NP *pbVar2;
  byte bVar3;
  byte *pbVar4;
  byte bVar5;
  int iVar6;
  byte NP *pbVar7;
  byte NP *pbVar8;
  undefined2 uVar9;
  bool bVar10;
  char NP *pcVar11;
  
  pcVar11 = DGSEG;
  pbVar7 = ((byte FAR*)MK_S125d(0x0));
  bVar10 = true;
  do {
    pbVar8 = (byte FAR*)((char FAR*)g_0004 + 2);
    iVar6 = 5;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pbVar4 = pbVar8;
      pbVar8 = pbVar8 + 1;
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 1;
      bVar10 = *pbVar1 == *pbVar4;
    } while (bVar10);
    uVar9 = g_0077;
    if (bVar10) {
      do {
        if (*pbVar7 == 0) {
          return;
        }
        pbVar8 = (byte FAR*)((int)(undefined2 FAR*)&g_008b + 1);
        bVar5 = 0;
        while( true ) {
          pbVar2 = pbVar7 + 1;
          bVar3 = *pbVar7;
          if ((bVar3 == 0) || (pbVar7 = pbVar2, bVar3 == 0x3b)) break;
          pbVar1 = pbVar8;
          pbVar8 = pbVar8 + 1;
          *pbVar1 = bVar3;
          bVar5 = bVar3;
        }
        bVar10 = bVar5 < 0x3a;
        if ((bVar5 != 0x3a) && (bVar10 = bVar5 < 0x5c, bVar5 != 0x5c)) {
          *pbVar8 = 0x5c;
        }
        n_0260(pbVar7,uVar9,pcVar11);
      } while (bVar10);
      return;
    }
    pbVar7 = pbVar7 + -1;
    do {
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 1;
    } while (*pbVar1 != 0);
    bVar10 = false;
    if (*pbVar7 == 0) {
      return;
    }
  } while( true );
}

