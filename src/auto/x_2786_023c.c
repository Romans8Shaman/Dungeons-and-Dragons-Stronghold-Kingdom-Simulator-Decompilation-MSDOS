#include "ghidra.h"
extern u16 FAR g_0742;
extern int FN f_2786_0101();


void FN x_2786_023c(void)
{
  int iVar1;
  int iVar2;
  undefined1 local_6 [2];
  int local_4;
  
  g_0742 = 0;
  iVar1 = f_2786_0101(0xffff,0xffff,local_6);
  local_4 = iVar1;
  iVar2 = f_2786_0101(0,0xffff,local_6);
  if (iVar2 < iVar1) {
    iVar1 = iVar2;
  }
  if (local_4 < iVar2) {
    local_4 = iVar2;
  }
  iVar2 = f_2786_0101(1,0xffff,local_6);
  if (iVar2 < iVar1) {
    iVar1 = iVar2;
  }
  if (local_4 < iVar2) {
    local_4 = iVar2;
  }
  iVar2 = f_2786_0101(2,0xffff,local_6);
  if (iVar2 < iVar1) {
    iVar1 = iVar2;
  }
  iVar2 = f_2786_0101(0xfffe,0xffff,local_6);
  if (iVar2 < iVar1) {
    iVar1 = iVar2;
  }
  if (0x5a < local_4 - iVar1) {
    iVar1 = local_4 + -0x5a;
  }
  g_0742 = iVar1 / 3;
  return;
}

