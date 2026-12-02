/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_12ef_002a();
extern int FN f_136f_0039();
extern int FN f_663c_0121();


uint FN x_663c_0aea(int param_1,undefined2 param_2)
{
  char cVar1;
  byte bVar2;
  uint uVar3;
  byte bVar4;
  
  cVar1 = f_12ef_002a(param_1,param_2);
  if (cVar1 == '\0') {
    uVar3 = 0;
  }
  else {
    uVar3 = f_136f_0039(param_1,param_2);
    if (uVar3 == 0xffff) {
      uVar3 = f_663c_0121(param_1,param_2);
      if (uVar3 == 0) {
        bVar2 = f_663c_0121(param_1 + -1,param_2);
        if (*((byte FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11b)) < 2) {
          bVar2 = f_663c_0121(param_1 + -2,param_2);
          if (*((byte FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11b)) < 3) {
            bVar2 = f_663c_0121(param_1 + -3,param_2);
            bVar4 = (byte)((uint)bVar2 * 0x27 >> 8);
            if (*((byte FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11b)) < 4) {
              uVar3 = CONCAT11(bVar4,1);
            }
            else {
              uVar3 = (uint)bVar4 << 8;
            }
          }
          else {
            uVar3 = (uint)bVar2 * 0x27 & 0xff00;
          }
        }
        else {
          uVar3 = (uint)bVar2 * 0x27 & 0xff00;
        }
      }
      else {
        uVar3 = uVar3 & 0xff00;
      }
    }
    else {
      uVar3 = uVar3 & 0xff00;
    }
  }
  return uVar3;
}

