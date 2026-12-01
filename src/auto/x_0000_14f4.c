#include "ghidra.h"
extern char FAR g_240d[];
extern s8 FAR g_88ac;
extern s8 FAR g_88ad;
extern s8 FAR g_88ae;
extern s8 FAR g_88af;
extern s8 FAR g_88b2;
extern s8 FAR g_88b3;
extern s8 FAR g_88b4;
extern s8 FAR g_88b5;
extern s8 FAR g_88b6;
extern u16 FAR g_88b7;
extern u16 FAR g_88b9;
extern int __near __cdecl n_1418();
extern int __near __cdecl n_1445();
extern int __near __cdecl n_1453();


void __near __cdecl x_0000_14f4(byte param_1)
{
  undefined2 uVar1;
  int iVar2;
  
  g_88b2 = param_1;
  uVar1 = n_1453();
  g_88b4 = (char)((uint)uVar1 >> 8);
  if ((byte)uVar1 != g_88b2) {
    n_1453();
    uVar1 = n_1453();
    g_88b2 = (byte)uVar1;
    g_88b4 = (char)((uint)uVar1 >> 8);
    if ((g_88b2 == 3) && ('\x18' < (*(u8 FAR*)MK_FP(0x0000,0x0484)))) {
      g_88b2 = 0x40;
    }
  }
  if (((g_88b2 < 4) || (0x3f < g_88b2)) || (g_88b2 == 7)) {
    g_88b5 = 0;
  }
  else {
    g_88b5 = 1;
  }
  if (g_88b2 == 0x40) {
    g_88b3 = (*(u8 FAR*)MK_FP(0x0000,0x0484)) + '\x01';
  }
  else {
    g_88b3 = '\x19';
  }
  if (g_88b2 != 7) {
    iVar2 = n_1418(0x88bd,(char FAR*)g_240d + 3,0xffea,0xf000);
    if (iVar2 == 0) {
      iVar2 = n_1445();
      if (iVar2 == 0) {
        g_88b6 = 1;
        goto LAB_1000_159a;
      }
    }
  }
  g_88b6 = 0;
LAB_1000_159a:
  if (g_88b2 == 7) {
    g_88b9 = 0xb000;
  }
  else {
    g_88b9 = 0xb800;
  }
  g_88b7 = 0;
  g_88ad = 0;
  g_88ac = 0;
  g_88ae = g_88b4 + -1;
  g_88af = g_88b3 + -1;
  return;
}

