#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_663c_0683();
extern int FN f_663c_0708();
extern int FN f_663c_0742();


uint FN x_663c_0778(byte param_1,int param_2,int param_3)
{
  char cVar1;
  byte bVar2;
  uint uVar3;
  
  if ((*((uint FAR*)MK_S095d((uint)param_1 * 0x27 + 0x121)) & 0x10) != 0) {
    cVar1 = f_663c_0683(param_2,param_3 + 1);
    if (((cVar1 == '\0') && (cVar1 = f_663c_0683(param_2,param_3), cVar1 == '\0')) &&
       (cVar1 = f_663c_0683(param_2,param_3 + -1), cVar1 == '\0')) {
      return 0;
    }
    cVar1 = f_663c_0708(param_2,param_3 + 1);
    if (((cVar1 != '\0') && (cVar1 = f_663c_0708(param_2,param_3), cVar1 != '\0')) &&
       (uVar3 = f_663c_0708(param_2,param_3 + -1), (char)uVar3 != '\0')) {
      return uVar3 & 0xff00;
    }
    cVar1 = f_663c_0742(param_2,param_3 + 1);
    if (((cVar1 == '\0') && (cVar1 = f_663c_0742(param_2,param_3), cVar1 == '\0')) &&
       (cVar1 = f_663c_0742(param_2,param_3 + -1), cVar1 == '\0')) {
      return 0;
    }
  }
  uVar3 = (uint)param_1 * 0x27;
  if ((*((uint FAR*)MK_S095d(uVar3 + 0x121)) & 8) != 0) {
    cVar1 = f_663c_0683(param_2,param_3);
    if (((cVar1 == '\0') && (cVar1 = f_663c_0683(param_2 + -1,param_3), cVar1 == '\0')) &&
       (cVar1 = f_663c_0683(param_2 + 1,param_3), cVar1 == '\0')) {
      return 0;
    }
    cVar1 = f_663c_0708(param_2,param_3);
    if (((cVar1 != '\0') && (cVar1 = f_663c_0708(param_2 + -1,param_3), cVar1 != '\0')) &&
       (uVar3 = f_663c_0708(param_2 + 1,param_3), (char)uVar3 != '\0')) {
      return uVar3 & 0xff00;
    }
    bVar2 = f_663c_0742(param_2,param_3);
    uVar3 = (uint)bVar2;
    if (uVar3 == 0) {
      bVar2 = f_663c_0742(param_2 + -1,param_3);
      uVar3 = (uint)bVar2;
      if (uVar3 == 0) {
        bVar2 = f_663c_0742(param_2 + 1,param_3);
        uVar3 = (uint)bVar2;
        if (uVar3 == 0) {
          return 0;
        }
      }
    }
  }
  return CONCAT11((char)(uVar3 >> 8),1);
}

