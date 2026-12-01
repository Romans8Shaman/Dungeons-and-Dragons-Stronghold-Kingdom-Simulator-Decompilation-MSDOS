#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern char FAR g_240d[];
extern int __near __cdecl n_16ce();
extern int __near __cdecl n_1757();
extern int __near __cdecl n_17bb();
extern int __near __cdecl n_1815();




undefined2 FN x_0000_1838(uint param_1)
{
  int *piVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  
  (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)g_240d + 3;
  uVar3 = 0;
  if (param_1 != 0) {
    uVar2 = CONCAT11((byte)(param_1 + 0x13 >> 0xc) | (0xffec < param_1) << 4,
                     (char)(param_1 + 0x13 >> 4));
    if ((*(u8 FAR*)MK_FP(0x0000,0x15ee)) == 0) {
      uVar3 = n_1757();
    }
    else {
      iVar4 = (*(u8 FAR*)MK_FP(0x0000,0x15f2));
      if ((*(u8 FAR*)MK_FP(0x0000,0x15f2)) != 0) {
        do {
          if (uVar2 <= *((uint FAR*)MK_DG(0x0))) {
            if (uVar2 < *((uint FAR*)MK_DG(0x0))) {
              uVar3 = n_1815();
              return uVar3;
            }
            n_16ce();
            *(undefined2 FAR*)&g_0002 =
                 *(undefined2 FAR*)((char FAR*)g_0004 + 4);
            return 4;
          }
          piVar1 = (int FAR*)((char FAR*)g_0004 + 2);
          iVar4 = *piVar1;
        } while (*piVar1 != (*(u8 FAR*)MK_FP(0x0000,0x15f2)));
      }
      uVar3 = n_17bb();
    }
  }
  return uVar3;
}

