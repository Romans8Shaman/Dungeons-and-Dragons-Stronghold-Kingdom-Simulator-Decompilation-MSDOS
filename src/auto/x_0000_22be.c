#include "ghidra.h"
extern int FN f_0000_23cc();
extern int FN f_0000_2e59();


undefined2 FN x_0000_22be(int *param_1)
{
  int iVar1;
  int iVar2;
  int iVar3;
  
  if ((int FAR*)param_1 == ((int FAR*)MK_DG(0x0)) && param_1._2_2_ == 0) {
    f_0000_23cc();
  }
  else {
    if ((int FAR*)((int FAR*)param_1)[9] != (int FAR*)param_1) {
      return 0xffff;
    }
    if (*param_1 < 0) {
      iVar2 = ((int FAR*)param_1)[3] + *param_1 + 1;
      *param_1 = *param_1 - iVar2;
      iVar3 = ((int FAR*)param_1)[5];
      iVar1 = ((int FAR*)param_1)[4];
      ((int FAR*)param_1)[7] = iVar3;
      ((int FAR*)param_1)[6] = iVar1;
      iVar3 = f_0000_2e59((int)(char)((int FAR*)param_1)[2],iVar1,iVar3,iVar2);
      if ((iVar3 != iVar2) && ((((int FAR*)param_1)[1] & 0x200U) == 0)) {
        ((int FAR*)param_1)[1] = ((int FAR*)param_1)[1] | 0x10;
        return 0xffff;
      }
    }
    else if (((((int FAR*)param_1)[1] & 8U) != 0) ||
            ((((int FAR*)param_1)[7] == param_1._2_2_ &&
             (((int FAR*)param_1)[6] == (int)(int FAR*)param_1 + 5)))) {
      *param_1 = 0;
      if ((((int FAR*)param_1)[7] == param_1._2_2_) && (((int FAR*)param_1)[6] == (int)(int FAR*)param_1 + 5)
         ) {
        iVar3 = ((int FAR*)param_1)[4];
        ((int FAR*)param_1)[7] = ((int FAR*)param_1)[5];
        ((int FAR*)param_1)[6] = iVar3;
      }
    }
  }
  return 0;
}

