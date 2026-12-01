#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern s8 FAR g_0862;
extern s8 FAR g_0863;
extern char FAR g_216e[];
extern char FAR g_240d[];
extern s8 FAR g_26a8;
extern s8 FAR g_4a26;
extern char FAR g_53a1[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_90d8;
extern u16 FAR g_90da;
extern int FN f_12c4_003e();
extern int FN f_130c_0020();
extern int FN f_1337_007a();
extern int FN f_1363_003e();
extern int FN f_13ac_003e();


void FN x_3ce8_2bc4(char param_1,char NP *param_2)
{
  char NP *pcVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 local_106 [256];
  undefined2 local_6;
  undefined2 local_4;
  
  g_0862 = (*(u8 FAR*)((u8 FAR*)&param_2 + 0));
  g_0863 = param_1;
  if (g_26a8 != '\0') {
    f_13ac_003e();
  }
  local_4 = g_899f;
  local_6 = g_899d;
  g_899f = g_90da;
  g_899d = g_90d8;
  f_130c_0020();
  g_899f = local_4;
  g_899d = local_6;
  g_0862 = 0xff;
  pcVar1 = DGSEG;
  g_0863 = 0xff;
  if (param_2 == ((char FAR*)MK_S117a(0xfe))) {
    if (param_1 == -1) {
      f_12c4_003e((char FAR*)g_53a1,
                          DGSEG);
    }
    else {
      f_1363_003e(CONCAT11(0x24,param_1));
      pcVar1 = (char FAR*)g_216e + 0xc;
      uVar2 = f_1337_007a(local_106);
      f_12c4_003e(uVar2,pcVar1);
    }
  }
  else {
    iVar4 = 0;
    while ((iVar4 < 0x1e &&
           (pcVar1 = (char FAR*)(uint)(byte)((undefined1 FAR*)&g_4a26)[iVar4 * 6],
           pcVar1 != param_2))) {
      iVar4 = iVar4 + 1;
    }
    if (iVar4 != 0x1e) {
      if (param_1 == -1) {
        uVar3 = (undefined2)((ulong)((long)iVar4 * 6) >> 0x10);
        uVar2 = f_1337_007a(local_106);
        f_12c4_003e(uVar2,uVar3);
      }
      else {
        f_1363_003e(CONCAT11((char)((uint)pcVar1 >> 8),param_1));
        uVar3 = (undefined2)((ulong)((long)iVar4 * 6) >> 0x10);
        uVar2 = f_1337_007a(local_106);
        f_12c4_003e(uVar2,uVar3);
      }
    }
  }
  return;
}

