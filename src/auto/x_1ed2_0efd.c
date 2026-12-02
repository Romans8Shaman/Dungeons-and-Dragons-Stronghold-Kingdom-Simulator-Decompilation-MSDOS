#include "ghidra.h"
extern u16 FAR g_0430;
extern u16 FAR g_8938;
extern u16 FAR g_893a;
extern u8 FAR g_8980;
extern u8 FAR g_89a1;
extern u8 FAR g_89a2;
extern u8 FAR g_89a3;
extern u8 FAR g_89a4;
extern u8 FAR g_89a5;
extern u8 FAR g_89a6;
extern u8 FAR g_90de;
extern int FN f_12a6_00a2();
extern int FN f_12a6_00f2();
extern int FN f_12a6_0101();
extern int FN f_12d3_002a();
extern int FN f_1ed2_0000();
extern int FN f_1ed2_018a();
extern int FN f_1ed2_01eb();


void FN x_1ed2_0efd(int param_1)
{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  if (((undefined1 FAR*)&g_90de)[param_1] != -1) {
    iVar1 = *((int FAR*)MK_DG(param_1 * 2 + 0xda));
    f_12d3_002a(g_8938,g_893a,iVar1 * 0x140 + 0x124,g_0430);
    iVar2 = f_1ed2_018a(param_1);
    iVar2 = iVar2 + 2;
    uVar3 = f_1ed2_01eb(param_1);
    f_12a6_00a2(0x12e,iVar1,iVar2,uVar3,0x126,iVar1 + 8,g_89a1,g_0430);
    f_12a6_00a2(0x12e,iVar1,iVar2,uVar3,0x136,iVar1 + 8,g_89a2,g_0430);
    f_12a6_00a2(iVar2,uVar3,0x126,iVar1 + 8,0x136,iVar1 + 8,g_89a3,g_0430);
    f_12a6_0101(0x12e,iVar1,iVar2,uVar3,g_89a4,g_0430);
    f_12a6_0101(iVar2,uVar3,0x136,iVar1 + 8,g_89a5,g_0430);
    f_12a6_0101(0x126,iVar1 + 8,iVar2,uVar3,g_89a6,g_0430);
    f_12a6_00f2(iVar2,uVar3,iVar2,uVar3,0x6c,g_0430);
    f_1ed2_0000(g_8980,g_0430);
  }
  return;
}

