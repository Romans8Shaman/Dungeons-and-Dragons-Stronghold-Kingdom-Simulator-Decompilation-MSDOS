#include "ghidra.h"
extern int FN f_12ce_0020();
extern int FN f_375a_0cf8();


char * FN x_375a_10ac(char *param_1,byte param_2)
{
  uint uVar1;
  
  if ((char FAR*)param_1 == ((char FAR*)MK_DG(0x0)) && (*(u16 FAR*)((u8 FAR*)&param_1 + 2)) == 0) {
    f_12ce_0020(0xb);
  }
  if (*param_1 == '\0') {
    (*(u16 FAR*)((u8 FAR*)&param_1 + 0)) = (char FAR*)f_375a_0cf8((char FAR*)param_1 + (uint)param_2 * 0x15,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
  }
  else {
    uVar1 = 0;
    while( true ) {
      if (param_2 <= uVar1) break;
      if ((char FAR*)param_1 == ((char FAR*)MK_DG(0x0)) && (*(u16 FAR*)((u8 FAR*)&param_1 + 2)) == 0) {
        f_12ce_0020(0xb);
      }
      param_1 = (char FAR*)CONCAT22(*(undefined2 FAR*)((char FAR*)param_1 + 3),
                                 *(char **)((char FAR*)param_1 + 1));
      uVar1 = uVar1 + 1;
    }
    if ((char FAR*)param_1 == ((char FAR*)MK_DG(0x0)) && (*(u16 FAR*)((u8 FAR*)&param_1 + 2)) == 0) {
      f_12ce_0020(0xb);
    }
  }
  return (char FAR*)param_1;
}

