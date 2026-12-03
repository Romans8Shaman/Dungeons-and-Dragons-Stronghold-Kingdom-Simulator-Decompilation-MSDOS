/* sks: ret=al near=0 args=--plant r2=97|98|9a|9b|a2|a3|a4|a5|0|10 */
/* r16z: auto C (Ghidra) with the return fixed to a byte (the original returns AL with AH
   left over). Terrain class t = s_095d:11e + 0x27*tile: 1/2 (slope pieces) -> adjust the tile at
   (x, y) and its neighbour by f_456d_1005, return 1; 0x21/0x22 -> neighbour only, return 0. Plant:
   tile byte from each class (values read from the image table). */
#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_13f1_0025();
extern int FN f_456d_1005();


u8 FN x_456d_2b9e(int param_1,int param_2,byte param_3,undefined1 param_4)
{
  char cVar1;
  byte bVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  
  cVar1 = *((char FAR*)MK_S095d((uint)param_3 * 0x27 + 0x11e));
  if (cVar1 == '\0') {
    uVar3 = 0;
  }
  else if (cVar1 == '\x01') {
    bVar2 = f_13f1_0025(param_1,param_2 + -1);
    uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x02') {
      f_456d_1005(param_1,param_2,CONCAT11(uVar4,param_3 + 2),CONCAT11(uVar4,param_4));
    }
    else {
      f_456d_1005(param_1,param_2,CONCAT11(uVar4,param_3),CONCAT11(uVar4,param_4));
    }
    bVar2 = f_13f1_0025(param_1 + -1,param_2);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x02') {
      uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
      f_456d_1005(param_1 + -1,param_2,CONCAT11(uVar4,bVar2 + 1),CONCAT11(uVar4,param_4));
    }
    uVar3 = 1;
  }
  else if (cVar1 == '\x02') {
    bVar2 = f_13f1_0025(param_1 + 1,param_2);
    uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x01') {
      f_456d_1005(param_1,param_2,CONCAT11(uVar4,param_3 + 1),CONCAT11(uVar4,param_4));
    }
    else {
      f_456d_1005(param_1,param_2,CONCAT11(uVar4,param_3),CONCAT11(uVar4,param_4));
    }
    bVar2 = f_13f1_0025(param_1,param_2 + 1);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x01') {
      uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
      f_456d_1005(param_1,param_2 + 1,CONCAT11(uVar4,bVar2 + 2),CONCAT11(uVar4,param_4));
    }
    uVar3 = 1;
  }
  else if (cVar1 == '!') {
    bVar2 = f_13f1_0025(param_1 + -1,param_2);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x02') {
      uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
      f_456d_1005(param_1 + -1,param_2,CONCAT11(uVar4,bVar2 + 1),CONCAT11(uVar4,param_4));
    }
    uVar3 = 0;
  }
  else if (cVar1 == '\"') {
    bVar2 = f_13f1_0025(param_1,param_2 + 1);
    if (*((char FAR*)MK_S095d((uint)bVar2 * 0x27 + 0x11e)) == '\x01') {
      uVar4 = (undefined1)((uint)bVar2 * 0x27 >> 8);
      f_456d_1005(param_1,param_2 + 1,CONCAT11(uVar4,bVar2 + 2),CONCAT11(uVar4,param_4));
    }
    uVar3 = 0;
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}

