#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_23fc[];
extern u8 FAR g_8ffe;
extern u32 FAR g_908e;
extern u8 FAR g_9096;
extern int FN f_0000_2666();
extern int FN f_0000_26d7();
extern int FN f_1337_005c();
extern int FN f_13d5_004d();
extern int FN f_1408_002f();
extern int FN f_3247_1d87();
extern int FN f_3247_1ffe();
extern int FN f_3247_288b();


char * FN x_3247_2301(int param_1)
{
  char cVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined1 local_3e [4];
  char local_3a;
  undefined1 local_32;
  undefined1 local_30;
  undefined1 local_2f;
  undefined1 local_2d;
  int local_2b;
  undefined2 uStack_29;
  int local_27;
  undefined2 local_25;
  int local_23;
  undefined4 local_21;
  undefined1 local_1d;
  undefined1 local_1c;
  undefined1 local_f;
  undefined1 local_9;
  uint local_8;
  int local_6;
  undefined2 uStack_4;
  
  if (g_9096 != '\0') {
    for (local_8 = 0; (int)local_8 < (int)(uint)g_8ffe; local_8 = local_8 + 1) {
      if (((*((char FAR*)MK_S0726(local_8 * 0x34 + 0x2d)) == '\0') &&
          (*((int FAR*)MK_S0726(local_8 * 0x34 + 0x1b)) == param_1)) &&
         ((*((uint FAR*)MK_S0726(local_8 * 0x34 + 0x2b)) & 0xae4) == 0)) {
        *((undefined1 FAR*)MK_S0726(local_8 * 0x34 + 0x2d)) = 1;
        if (((*((char FAR*)MK_S0726(local_8 * 0x34 + 0x11)) == '\0') &&
            (cVar1 = f_1408_002f(*((undefined2 FAR*)MK_S0726(local_8 * 0x34))), cVar1 != '\0')) ||
           (cVar1 = f_3247_1d87(local_8 & 0xff), cVar1 == '\0')) {
          f_0000_26d7(local_3e);
          local_32 = 0xff;
          f_13d5_004d(local_8,0);
          pcVar2 = (char FAR*)f_3247_1ffe(local_3e);
          return pcVar2;
        }
        return ((char FAR*)MK_S0726(0x1));
      }
    }
  }
  if (g_8ffe < 0x18) {
    local_6 = (int)g_908e + param_1 * 0x37;
    uStack_4 = (*(u16 FAR*)((u8 FAR*)&g_908e + 2));
    f_0000_2666(local_3e);
    local_32 = 0xff;
    local_25 = uStack_4;
    local_27 = local_6;
    local_23 = param_1;
    local_21 = (undefined1 FAR*)
               CONCAT22(0x195d,(undefined1 FAR*)((uint)*((byte FAR*)MK_S0726(local_6 + 0xd)) * 0x95 + 0x26d6));
    cVar1 = f_3247_288b();
    if (cVar1 == '\0') {
      *((undefined1 FAR*)MK_S0726(local_6 + 0x31)) = *((undefined1 FAR*)MK_S0726(local_6 + 0x32));
    }
    local_1c = *((undefined1 FAR*)MK_S0726(local_6 + 0x32));
    local_1d = *((undefined1 FAR*)MK_S0726(local_6 + 0x31));
    local_9 = (*((uint FAR*)MK_S0726(local_6 + 0x16)) & 1) != 0;
    puVar3 = ((undefined1 FAR*)MK_S0726(local_21));
    uVar4 = (undefined2)((ulong)local_21 >> 0x10);
    if (*((byte FAR*)MK_S0726(local_6 + 0xf)) < 10) {
      if (*((byte FAR*)MK_S0726(local_6 + 0xf)) < 4) {
        uStack_29 = *((undefined2 FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 5));
        local_2b = *((int FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 3));
      }
      else {
        uStack_29 = *((undefined2 FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 9));
        local_2b = *((int FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 7));
      }
    }
    else {
      uStack_29 = *((undefined2 FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 0xd));
      local_2b = *((int FAR*)MK_S0726(puVar3 + (uint)(byte)local_9 * 0xc + 0xb));
    }
    local_30 = 0xff;
    local_f = *local_21;
    if ((*((int FAR*)MK_S0726(local_2b + 0x68)) == 0 && *((int FAR*)MK_S0726(local_2b + 0x6a)) == 0) ||
       (*((int FAR*)MK_S0726(local_2b + 0x58)) == 0 && *((int FAR*)MK_S0726(local_2b + 0x5a)) == 0)) {
      if (*((int FAR*)MK_S0726(local_2b + 0x68)) != 0 || *((int FAR*)MK_S0726(local_2b + 0x6a)) != 0) {
        local_2d = 1;
      }
    }
    else {
      local_2d = f_1337_005c(2);
    }
    cVar1 = f_1337_005c(2);
    local_3a = cVar1 * '\x02' + -1;
    if (local_3a < '\x01') {
      if (local_3a < '\0') {
        local_2f = 1;
      }
      else {
        local_2f = f_1337_005c(2);
      }
    }
    else {
      local_2f = 0;
    }
    pcVar2 = (char FAR*)f_3247_1ffe(local_3e);
  }
  else {
    pcVar2 = (char FAR*)g_23fc + 4;
  }
  return pcVar2;
}

