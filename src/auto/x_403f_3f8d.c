#include "ghidra.h"
extern u32 FAR g_8a09;
extern int FN f_12da_002f();




undefined2 FN x_403f_3f8d(char param_1,int param_2,int param_3,int param_4,int param_5)
{
  undefined2 uVar1;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  char local_3;
  
  if (param_1 == '\0') {
    local_6 = f_12da_002f(param_4 - param_2);
    local_8 = f_12da_002f(param_5 - param_3);
    if ((local_6 != 0) || (local_8 != 0)) {
      local_3 = '\0';
      while( true ) {
        local_a = local_6;
        local_c = local_8;
        uVar1 = (undefined2)((ulong)g_8a09 >> 0x10);
        if ((local_6 != 0) &&
           ((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_3 * 0x128 + (param_2 + local_6) * 2))) & 3) != 0))
        {
          local_a = 0;
        }
        if ((local_8 != 0) &&
           ((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + (param_3 + local_8) * 0x128 + param_2 * 2))) & 3) != 0))
        {
          local_c = 0;
        }
        if ((local_a == 0) && (local_c == 0)) break;
        if ((local_c == 0) || ((local_a != 0 && (local_3 != '\0')))) {
          param_2 = param_2 + local_a;
          if (param_2 == param_4) {
            if (param_3 == param_5) {
              return 1;
            }
            local_6 = 0;
          }
        }
        else {
          param_3 = param_3 + local_c;
          if (param_3 == param_5) {
            if (param_2 == param_4) {
              return 1;
            }
            local_8 = 0;
          }
        }
        local_3 = '\x01' - (local_3 != '\0');
      }
      return 0;
    }
  }
  return 1;
}

