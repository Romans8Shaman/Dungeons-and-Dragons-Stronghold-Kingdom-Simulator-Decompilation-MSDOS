#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u8 FAR g_693a;
extern u16 FAR g_92c8;
extern int FN f_403f_015c();
extern int FN f_403f_018f();


uint FN x_403f_0411(byte param_1,undefined1 param_2)
{
  uint uVar1;
  
  if (*((int FAR*)MK_S095d((uint)param_1 * 0x27 + 0x123)) == 0) {
    uVar1 = 0;
  }
  else if (*((char FAR*)MK_S095d((uint)param_1 * 0x27 + 0x133)) == '\x19') {
    uVar1 = *((uint FAR*)MK_S095d((uint)param_1 * 0x27 + 0x123));
    if (g_693a == '\0') {
      if (g_92c8 < 0xf) {
        uVar1 = uVar1 >> 2;
      }
      else {
        uVar1 = uVar1 >> 1;
      }
    }
    else if (g_693a == '\x02') {
      uVar1 = uVar1 + (uVar1 >> 2);
    }
  }
  else if ((*((uint FAR*)MK_S095d((uint)param_1 * 0x27 + 0x121)) & 0x20) == 0) {
    if ((*((uint FAR*)MK_S095d((uint)param_1 * 0x27 + 0x121)) & 0x80) == 0) {
      uVar1 = *((uint FAR*)MK_S095d((uint)param_1 * 0x27 + 0x123));
    }
    else {
      uVar1 = f_403f_018f(CONCAT11((char)((uint)param_1 * 0x27 >> 8),param_2),
                            *((undefined2 FAR*)MK_S095d((uint)param_1 * 0x27 + 0x123)));
      if (g_693a == '\x01') {
        uVar1 = uVar1 + ((int)uVar1 >> 2);
      }
      else if (g_693a == '\x02') {
        uVar1 = (int)uVar1 >> 2;
      }
    }
  }
  else {
    uVar1 = f_403f_015c(CONCAT11((char)((uint)param_1 * 0x27 >> 8),param_2),
                          *((undefined2 FAR*)MK_S095d((uint)param_1 * 0x27 + 0x123)));
  }
  return uVar1;
}

