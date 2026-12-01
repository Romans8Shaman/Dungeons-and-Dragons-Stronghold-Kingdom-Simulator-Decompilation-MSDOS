#include "ghidra.h"
extern char FAR g_06ed[];


undefined2 FN x_0000_06f8(void)
{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  
  (*(u8 FAR*)MK_FP(0x0000,0x06f2)) =
       (*(u8 FAR*)MK_FP(0x0000,0x06f3)) + (*(u8 FAR*)MK_FP(0x0000,0x06f6)) + 1 + (*(u8 FAR*)MK_FP(0x0000,0x06f7)) +
       (CARRY1((*(u8 FAR*)MK_FP(0x0000,0x06f3)),(*(u8 FAR*)MK_FP(0x0000,0x06f6))) || 0xfe < (byte)((*(u8 FAR*)MK_FP(0x0000,0x06f3)) + (*(u8 FAR*)MK_FP(0x0000,0x06f6))));
  pcVar4 = (char FAR*)g_06ed + 9;
  pcVar5 = (char FAR*)g_06ed + 10;
  for (iVar3 = 5; iVar3 != 0; iVar3 = iVar3 + -1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + -1;
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + -1;
    *pcVar2 = *pcVar1;
  }
  return CONCAT11(0x10,(*(u8 FAR*)MK_FP(0x0000,0x06f2)));
}

