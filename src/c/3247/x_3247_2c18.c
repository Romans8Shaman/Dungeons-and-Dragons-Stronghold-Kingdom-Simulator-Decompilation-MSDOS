/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_23fc[];
extern u8 FAR g_896e;
extern u8 FAR g_8ffe;


char * FN x_3247_2c18(void)
{
  char NP *pcVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  byte local_3;
  
  local_3 = 0xff;
  uVar3 = 0;
  uVar4 = 0;
  for (uVar2 = 0; (int)uVar2 < (int)(uint)g_8ffe; uVar2 = uVar2 + 1) {
    if (((g_896e != uVar2) &&
        ((*((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x26)) < *((uint FAR*)MK_S0726((uint)g_896e * 0x34 + 0x26)) ||
         ((*((int FAR*)MK_S0726((uint)g_896e * 0x34 + 0x26)) == *((int FAR*)MK_S0726(uVar2 * 0x34 + 0x26)) &&
          (*((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x28)) < *((uint FAR*)MK_S0726((uint)g_896e * 0x34 + 0x28)))))))) &&
       ((uVar3 < *((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x26)) ||
        ((*((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x26)) == uVar3 && (uVar4 < *((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x28)))))))) {
      local_3 = (byte)uVar2;
      uVar3 = *((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x26));
      uVar4 = *((uint FAR*)MK_S0726(uVar2 * 0x34 + 0x28));
    }
  }
  if (local_3 == 0xff) {
    pcVar1 = ((char FAR*)MK_S0726(0x0));
  }
  else {
    g_896e = local_3;
    pcVar1 = (char FAR*)g_23fc + 5;
  }
  return pcVar1;
}

