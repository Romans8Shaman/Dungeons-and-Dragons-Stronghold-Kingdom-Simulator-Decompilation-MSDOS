#include "ghidra.h"
extern int FN f_1337_005c();


void FN x_223c_0879(char *param_1,int param_2,char param_3,byte param_4)
{
  byte bVar1;
  
  while (param_2 != 0) {
    if (*param_1 != '\0') {
      bVar1 = f_1337_005c(0x100);
      if (param_4 < bVar1) {
        *param_1 = '\0';
      }
      else {
        *param_1 = param_3;
      }
    }
    param_1 = (char FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(char FAR*)param_1 + 1);
    param_2 = param_2 + -1;
  }
  return;
}

