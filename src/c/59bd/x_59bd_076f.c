/* sks: ret=void near=0 */
/* r15: the r7 C hard-coded the flat-image segment 0x1726; in the real EXE it is the relocated segment of s_0726 (found by the DOSBox village-screen bisect). */
#include "ghidra.h"
#define SEGOF(s) ((u16)((u32)(void FAR*)(s) >> 16))
/* sks: ret=void near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern u8 FAR g_9096;
extern int FN f_12f8_002f();
extern int FN f_12f8_0048();
extern int FN f_1315_0070();
extern int FN f_59bd_0229();


void FN x_59bd_076f(void)
{
  uint *puVar1;
  undefined2 uVar2;
  int iVar3;
  
  if (g_9096 != '\0') {
    for (iVar3 = 0; iVar3 < (int)(uint)g_8ffe; iVar3 = iVar3 + 1) {
      if ((*((uint FAR*)MK_S0726(iVar3 * 0x34 + 0x2b)) & 0x800) == 0) {
        f_59bd_0229(iVar3 * 0x34,SEGOF(s_0726));
        puVar1 = ((uint FAR*)MK_S0726(iVar3 * 0x34 + 0x2b));
        *puVar1 = *puVar1 | 0x800;
        uVar2 = f_12f8_0048(iVar3 * 0x34,SEGOF(s_0726));
        f_12f8_002f(0x1b,0,uVar2);
        f_1315_0070();
        return;
      }
    }
  }
  return;
}

