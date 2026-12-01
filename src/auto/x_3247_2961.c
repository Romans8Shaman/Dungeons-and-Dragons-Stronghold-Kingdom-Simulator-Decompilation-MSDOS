#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_23fc[];
extern s8 FAR g_896e;
extern s8 FAR g_8ffe;


char * FN x_3247_2961(void)
{
  char NP *pcVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  char local_3;
  
  local_3 = -1;
  uVar3 = 0x7fff;
  uVar4 = 0x7fff;
  for (iVar2 = 0; iVar2 < (int)(uint)g_8ffe; iVar2 = iVar2 + 1) {
    if ((*((uint FAR*)MK_S0726(iVar2 * 0x34 + 0x26)) < uVar3) ||
       ((*((uint FAR*)MK_S0726(iVar2 * 0x34 + 0x26)) == uVar3 && (*((uint FAR*)MK_S0726(iVar2 * 0x34 + 0x28)) < uVar4)))) {
      local_3 = (char)iVar2;
      uVar3 = *((uint FAR*)MK_S0726(iVar2 * 0x34 + 0x26));
      uVar4 = *((uint FAR*)MK_S0726(iVar2 * 0x34 + 0x28));
    }
  }
  if (local_3 == -1) {
    pcVar1 = ((char FAR*)MK_S0726(0x0));
  }
  else {
    g_896e = local_3;
    pcVar1 = (char FAR*)g_23fc + 5;
  }
  return pcVar1;
}

