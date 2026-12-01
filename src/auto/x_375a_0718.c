#include "ghidra.h"
extern u16 FAR g_2a57;
extern u16 FAR g_2a59;
extern s8 FAR g_61b0;
extern int FN f_0000_172e();
extern int FN f_13a6_0039();


void FN x_375a_0718(int param_1,int param_2)
{
  if ((param_2 != g_2a59) || (param_1 != g_2a57)) {
    if (g_61b0 == '\0') {
      f_0000_172e(param_1,param_2);
    }
    else {
      f_13a6_0039(param_1,param_2);
    }
  }
  return;
}

