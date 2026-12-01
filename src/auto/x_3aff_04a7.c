#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern char FAR g_4228[];
extern char FAR g_4da2[];


void FN x_3aff_04a7(int param_1)
{
  undefined2 uVar1;
  
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x32 + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x30 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x34 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x2e + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x32 + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x38 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x34 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x36 + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x3e + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x3c + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x40 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x3a + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x3e + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x44 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x40 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x42 + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x4a + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x48 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x4c + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x46 + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x4a + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x50 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x4c + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x4e + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)((char FAR*)g_4228 + 0xc + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 10 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4228 + 0xe + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 8 + param_1 * 0xc) = uVar1;
  uVar1 = *(undefined2 FAR*)((char FAR*)g_4228 + 0xc + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 0x12 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4228 + 0xe + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 0x10 + param_1 * 0xc) = uVar1;
  uVar1 = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4240));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x423e)) = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4242));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x423c)) = uVar1;
  uVar1 = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4240));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4246)) = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4242));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4244)) = uVar1;
  uVar1 = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x424c));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x424a)) = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x424e));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4248)) = uVar1;
  uVar1 = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x424c));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4252)) = *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x424e));
  *((undefined2 FAR*)MK_S095d(param_1 * 0xc + 0x4250)) = uVar1;
  return;
}

