#include "ghidra.h"
extern int FN f_0000_0865();
extern int FN f_0000_09a2();
extern int FN f_0000_0e30();


void FN x_2463_016c(char *param_1)
{
  char cVar1;
  int iVar2;
  
  iVar2 = f_0000_0865((char FAR*)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
  if (iVar2 == 0) {
    cVar1 = f_0000_0e30((int)*param_1);
    if (((((char FAR*)param_1)[1] == ':') && ('@' < cVar1)) && (cVar1 < '[')) {
      iVar2 = f_0000_0e30((int)cVar1);
      f_0000_09a2(iVar2 + -0x41);
    }
  }
  return;
}

