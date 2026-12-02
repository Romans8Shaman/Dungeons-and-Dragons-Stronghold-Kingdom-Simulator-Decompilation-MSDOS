#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_403f_3a6b();
extern int FN f_403f_3c93();
extern int FN f_403f_3d25();
extern int FN f_403f_3dc7();
extern int FN f_403f_3f3b();
extern int FN f_403f_3f8d();
extern int FN f_403f_40ad();


undefined2 FN x_403f_416e(uint *param_1,uint *param_2,byte param_3,byte param_4,char param_5)
{
  byte *pbVar1;
  byte bVar2;
  uint uVar3;
  uint uVar4;
  char cVar5;
  int iVar6;
  int iVar7;
  char local_8;
  char local_7;
  int local_6;
  int local_4;
  
  uVar3 = *param_1;
  uVar4 = *param_2;
  bVar2 = *(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_3 << 2)) + 0x3f);
  iVar6 = 0x1000 << (bVar2 & 0x1f);
  cVar5 = f_403f_3c93(*param_1,*param_2,CONCAT11((char)((uint)iVar6 >> 8),param_3),iVar6);
  if (cVar5 == '\0') {
    cVar5 = f_403f_40ad((uint FAR*)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(uint FAR*)param_2,(*(u16 FAR*)((u8 FAR*)&param_2 + 2)),param_3,iVar6)
    ;
    if (cVar5 == '\0') {
      for (local_4 = 1; local_4 < 0x94; local_4 = local_4 + 1) {
        for (local_6 = 0; local_6 <= local_4; local_6 = local_6 + 1) {
          for (local_7 = -1; local_7 < '\x02'; local_7 = local_7 + '\x02') {
            for (local_8 = -1; local_8 < '\x02'; local_8 = local_8 + '\x02') {
              *param_1 = uVar3 + local_7 * local_6;
              if (local_7 < '\0') {
                *param_1 = *param_1 - 1;
              }
              *param_2 = uVar4 + local_8 * local_4;
              if ((((3 < *param_1) && (*param_1 < 0x90)) && (*param_2 != 0)) && (*param_2 < 0x3b)) {
                cVar5 = f_403f_3c93(*param_1,*param_2,
                                      CONCAT11((char)((uint)(local_8 * local_4) >> 8),param_3),iVar6
                                     );
                if (cVar5 != '\0') {
                  return 0;
                }
                if ((bVar2 != 0) && (iVar7 = f_403f_3d25(*param_1,*param_2), iVar7 != 0)) {
                  return 1;
                }
                if (((param_4 == 3) &&
                    (cVar5 = f_403f_3f3b(*param_1,*param_2,iVar6), cVar5 != '\0')) &&
                   (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')) {
                  return 0;
                }
                if (((((param_4 & 1) == 0) && (param_5 == '\0')) &&
                    (cVar5 = f_403f_3a6b(*param_1,*param_2), cVar5 != '\0')) &&
                   (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')) {
                  return 1;
                }
                if ((((param_4 & 2) == 0) &&
                    (iVar7 = f_403f_3dc7(*param_1,*param_2,param_3), iVar7 != 0)) &&
                   (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')) {
                  return 1;
                }
              }
              *param_1 = uVar3 + local_7 * local_4;
              if (local_7 < '\0') {
                *param_1 = *param_1 - 1;
              }
              *param_2 = uVar4 + local_8 * local_6;
              if (((3 < *param_1) && (*param_1 < 0x90)) && ((*param_2 != 0 && (*param_2 < 0x3b)))) {
                cVar5 = f_403f_3c93(*param_1,*param_2,
                                      CONCAT11((char)((uint)(local_8 * local_6) >> 8),param_3),iVar6
                                     );
                if (cVar5 != '\0') {
                  return 0;
                }
                if ((bVar2 != 0) && (iVar7 = f_403f_3d25(*param_1,*param_2), iVar7 != 0)) {
                  return 1;
                }
                if ((((param_4 & 3) == 3) &&
                    (cVar5 = f_403f_3f3b(*param_1,*param_2,iVar6), cVar5 != '\0')) &&
                   (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')) {
                  return 0;
                }
                if ((((param_4 & 1) == 0) && (param_5 == '\0')) &&
                   ((cVar5 = f_403f_3a6b(*param_1,*param_2), cVar5 != '\0' &&
                    (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')))) {
                  return 1;
                }
                if ((((param_4 & 2) == 0) &&
                    (iVar7 = f_403f_3dc7(*param_1,*param_2,param_3), iVar7 != 0)) &&
                   (cVar5 = f_403f_3f8d(bVar2,uVar3,uVar4,*param_1,*param_2), cVar5 != '\0')) {
                  return 1;
                }
              }
            }
          }
        }
      }
      if ((param_4 & 1) == 0) {
        pbVar1 = (byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_3 << 2)) + 0x5d);
        *pbVar1 = *pbVar1 | 2;
      }
      *param_1 = uVar3;
      *param_2 = uVar4;
    }
  }
  return 0;
}

