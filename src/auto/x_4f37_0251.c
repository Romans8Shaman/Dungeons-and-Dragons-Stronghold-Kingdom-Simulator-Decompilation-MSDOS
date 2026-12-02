#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_216e[];
extern char FAR g_240d[];
extern u8 FAR g_7144;
extern u16 FAR g_89c1;
extern u16 FAR g_89c3;
extern u16 FAR g_89cd;
extern u16 FAR g_89cf;
extern u16 FAR g_89f5;
extern u16 FAR g_89f7;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern u16 FAR g_8fa4;
extern u8 FAR g_90de;
extern int FN f_12c4_002f();
extern int FN f_12d3_002a();
extern int FN f_12d3_002f();
extern int FN f_1337_007a();
extern int FN f_1342_0043();
extern int FN f_13f1_0039();
extern int FN f_4f37_007e();
extern int FN f_4f37_01af();


void FN x_4f37_0251(void)
{
  undefined4 uVar1;
  undefined2 uVar2;
  char NP *pcVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined1 local_104 [128];
  undefined1 local_84 [128];
  undefined1 local_4;
  byte local_3;
  
  f_1342_0043();
  f_12d3_002f(g_89cd,g_89cf,0,0,0x5ce5,DGSEG,0);
  if (g_7144 == '\0') {
    f_12d3_002a(g_89f5,g_89f7,(undefined2 FAR*)&g_8fa4,0xa000);
    f_12d3_002a(g_89c1,g_89c3,0xe249,0xa000);
    for (iVar4 = 0; iVar4 < 5; iVar4 = iVar4 + 1) {
      if (((undefined1 FAR*)&g_90de)[iVar4] != -1) {
        g_042c = 0xea;
        g_042e = iVar4 * 0xd + 0x87;
        uVar1 = *(undefined4 FAR*)((uint)(byte)((undefined1 FAR*)&g_90de)[iVar4] << 2);
        local_3 = *((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x2f)));
        if (local_3 == 0xff) {
          local_4 = 0x46;
        }
        else {
          local_4 = *(undefined1 FAR*)*((undefined4 FAR*)MK_S117a((uint)local_3 * 4 + 0xeb));
        }
        uVar8 = 0xe;
        uVar7 = 0x13f;
        pcVar3 = (char FAR*)g_216e + 0xc;
        uVar5 = g_8a25;
        uVar6 = g_8a27;
        f_13f1_0039(local_84);
        uVar2 = f_1337_007a(local_104);
        f_12c4_002f(uVar2,pcVar3,uVar5,uVar6,uVar7,uVar8);
      }
    }
    f_4f37_007e();
    f_4f37_01af();
  }
  return;
}

