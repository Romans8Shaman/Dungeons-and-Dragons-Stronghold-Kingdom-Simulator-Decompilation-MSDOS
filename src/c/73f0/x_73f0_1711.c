/* sks: ret=ax near=0 */
/* r16s: g2c output, hand-read against the disassembly (far record: flag bytes 0x25/0x2a, word 0x2b bit 2; DGROUP g_8ff4). Was untestable before the r16s harness fix. */
#include "ghidra.h"
extern u8 FAR g_8ff4;


undefined2 FN x_73f0_1711(undefined4 param_1)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x25))) < 2) &&
     ((((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 4) != 0 || (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x25))) == '\x01')) ||
      ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2a))) == '\x02' && (g_8ff4 != '\0')))))) {
    uVar2 = 1;
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}

