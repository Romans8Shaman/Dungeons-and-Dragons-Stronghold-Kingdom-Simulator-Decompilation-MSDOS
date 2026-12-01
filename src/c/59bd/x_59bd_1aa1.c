#include "ghidra.h"
extern s8 FAR g_893c;
extern s8 FAR g_8948;
extern s8 FAR g_8954;
extern s8 FAR g_8960;


void FN x_59bd_1aa1(uint param_1)
{
  undefined1 uVar1;
  uint uVar2;
  
  for (uVar2 = 0; (int)uVar2 < 0xc; uVar2 = uVar2 + 1) {
    if (uVar2 != param_1) {
      uVar1 = (undefined1)uVar2;
      if ((byte)((undefined1 FAR*)&g_8960)[uVar2] == param_1) {
        if ((byte)((undefined1 FAR*)&g_8960)[param_1] == param_1) {
          ((undefined1 FAR*)&g_8960)[uVar2] = uVar1;
        }
        else {
          ((undefined1 FAR*)&g_8960)[uVar2] = ((undefined1 FAR*)&g_8960)[param_1];
        }
      }
      if ((byte)((undefined1 FAR*)&g_8954)[uVar2] == param_1) {
        if ((byte)((undefined1 FAR*)&g_8954)[param_1] == param_1) {
          ((undefined1 FAR*)&g_8954)[uVar2] = uVar1;
        }
        else {
          ((undefined1 FAR*)&g_8954)[uVar2] = ((undefined1 FAR*)&g_8954)[param_1];
        }
      }
      if ((byte)((undefined1 FAR*)&g_8948)[uVar2] == param_1) {
        if ((byte)((undefined1 FAR*)&g_8948)[param_1] == param_1) {
          ((undefined1 FAR*)&g_8948)[uVar2] = uVar1;
        }
        else {
          ((undefined1 FAR*)&g_8948)[uVar2] = ((undefined1 FAR*)&g_8948)[param_1];
        }
      }
      if ((byte)((undefined1 FAR*)&g_893c)[uVar2] == param_1) {
        if ((byte)((undefined1 FAR*)&g_893c)[param_1] == param_1) {
          ((undefined1 FAR*)&g_893c)[uVar2] = uVar1;
        }
        else {
          ((undefined1 FAR*)&g_893c)[uVar2] = ((undefined1 FAR*)&g_893c)[param_1];
        }
      }
    }
  }
  return;
}

