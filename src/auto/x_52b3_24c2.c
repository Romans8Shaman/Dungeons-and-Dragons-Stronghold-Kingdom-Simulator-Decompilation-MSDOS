#include "ghidra.h"
extern s8 FAR g_00d9;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern s8 FAR g_26a8;
extern s8 FAR g_7144;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern u16 FAR g_929c;
extern u16 FAR g_929e;
extern int FN f_0000_261e();
extern int FN f_0000_2d9b();
extern int FN f_12c4_002f();
extern int FN f_12d3_0034();
extern int FN f_1337_006b();


void FN x_52b3_24c2(int param_1,undefined2 param_2)
{
  uint uVar1;
  uint uVar2;
  undefined2 local_c;
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  f_0000_261e(&local_c);
  if (g_26a8 == '\x01') {
    local_a = 0x9c;
    local_6 = 0xbe;
  }
  else {
    local_a = 0x75;
    if (g_7144 == '\0') {
      local_6 = 0xb2;
    }
    else {
      local_6 = 0x96;
    }
  }
  local_c = 0x13;
  local_8 = 0xd7;
  g_00d9 = 1;
  g_0430 = 0xa000;
  f_12d3_0034(g_929c,g_929e,0,0,&local_c);
  g_042e = local_a;
  while( true ) {
    g_042c = 0x13;
    uVar1 = f_12c4_002f(param_1,param_2,g_8a25,g_8a27,0xd7,0xed);
    uVar2 = f_0000_2d9b(param_1,param_2);
    if (uVar2 <= uVar1) break;
    param_1 = param_1 + uVar1;
    g_042e = g_042e + 0xb;
  }
  f_1337_006b();
  return;
}

