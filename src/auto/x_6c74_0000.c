#include "ghidra.h"
extern s8 FAR g_90e6;
extern int FN f_12ef_0039();
extern int FN f_1363_0039();


void FN x_6c74_0000(void)
{
  int iVar1;
  char local_4;
  byte local_3;
  
  local_4 = '\0';
  for (local_3 = 0; local_3 < g_90e6; local_3 = local_3 + 1) {
    for (iVar1 = 0; iVar1 < 10; iVar1 = iVar1 + 1) {
      f_1363_0039(CONCAT11((char)((uint)&local_4 >> 8),local_3),&local_4);
    }
  }
  if (local_4 != '\0') {
    f_12ef_0039();
  }
  return;
}

