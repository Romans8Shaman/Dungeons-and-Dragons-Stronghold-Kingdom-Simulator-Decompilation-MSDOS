#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern char FAR g_240d[];
extern int __near __cdecl n_16ce();
extern int __near __cdecl n_1757();
extern int __near __cdecl n_17bb();
extern int __near __cdecl n_1815();


uint FN x_0000_1842(uint param_1,uint param_2)
{
  int *piVar1;
  uint uVar2;
  int iVar3;
  
  (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)g_240d + 3;
  if (param_1 != 0 || param_2 != 0) {
    uVar2 = param_2 + (0xffec < param_1);
    if ((CARRY2(param_2,(uint)(0xffec < param_1))) || ((uVar2 & 0xfff0) != 0)) {
      param_1 = 0;
    }
    else {
      uVar2 = CONCAT11((byte)(param_1 + 0x13 >> 0xc) | (char)uVar2 * '\x10',
                       (char)(param_1 + 0x13 >> 4));
      if ((*(u8 FAR*)MK_FP(0x0000,0x15ee)) == 0) {
        param_1 = n_1757();
      }
      else {
        iVar3 = (*(u8 FAR*)MK_FP(0x0000,0x15f2));
        if ((*(u8 FAR*)MK_FP(0x0000,0x15f2)) != 0) {
          do {
            if (uVar2 <= *((uint FAR*)MK_DG(0x0))) {
              if (uVar2 < *((uint FAR*)MK_DG(0x0))) {
                uVar2 = n_1815();
                return uVar2;
              }
              n_16ce();
              *(undefined2 FAR*)&g_0002 =
                   *(undefined2 FAR*)((char FAR*)g_0004 + 4);
              return 4;
            }
            piVar1 = (int FAR*)((char FAR*)g_0004 + 2);
            iVar3 = *piVar1;
          } while (*piVar1 != (*(u8 FAR*)MK_FP(0x0000,0x15f2)));
        }
        param_1 = n_17bb();
      }
    }
  }
  return param_1;
}

