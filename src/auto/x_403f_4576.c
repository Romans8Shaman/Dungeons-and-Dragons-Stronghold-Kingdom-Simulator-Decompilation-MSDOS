#include "ghidra.h"
extern int FN f_1337_005c();
extern int FN f_13ba_002a();
extern int FN f_13ba_002f();
extern int FN f_403f_3d25();
extern int FN f_403f_3dc7();


uint FN x_403f_4576(byte param_1,undefined2 param_2,undefined2 param_3)
{
  undefined4 uVar1;
  char cVar2;
  byte bVar3;
  undefined1 uVar4;
  byte bVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  
  if (((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5d) & 2) == 0) ||
     ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5d) & 4) == 0)) {
    uVar1 = *(undefined4 FAR*)((uint)param_1 << 2);
    if (*(char FAR*)((int)uVar1 + 0x3f) == '\0') {
      uVar6 = f_403f_3dc7(param_2,param_3,CONCAT11((char)(((uint)param_1 << 2) >> 8),param_1));
      if ((*(uint FAR*)(uVar6 * 0x27 + 0x121) & 0x20) == 0) {
        if ((*(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x5d) & 2) == 0) {
          uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
          iVar7 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
          if (*((int FAR*)MK_DG(iVar7 + 0x56)) == 0 && *((int FAR*)MK_DG(iVar7 + 0x58)) == 0) {
            uVar6 = 0;
          }
          else {
            uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
            iVar7 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
            uVar6 = *((int FAR*)MK_DG(iVar7 + 0x4d)) * 2 + *((int FAR*)MK_DG(iVar7 + 0x4d));
            if (*(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x4f) < uVar6 >> 2) {
              uVar6 = 0;
            }
            else {
              uVar4 = f_13ba_002f(CONCAT11((byte)(uVar6 >> 10),param_1));
              bVar5 = f_13ba_002a(uVar4);
              uVar6 = (uint)bVar5;
              uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
              iVar8 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
              iVar7 = *((int FAR*)MK_DG(iVar8 + 0x58));
              if ((iVar7 < 0) ||
                 ((iVar7 == 0 && (*((uint FAR*)MK_DG(iVar8 + 0x56)) < *(uint FAR*)(uVar6 * 0x27 + 0x125))))) {
                uVar6 = 0;
              }
            }
          }
        }
        else {
          uVar6 = 0;
        }
      }
    }
    else {
      uVar6 = f_403f_3d25(param_2,param_3);
      if ((*(uint FAR*)(uVar6 * 0x27 + 0x121) & 2) == 0) {
        cVar2 = f_1337_005c(2);
        if ((cVar2 == '\0') && ((*(uint FAR*)(uVar6 * 0x27 + 0x121) & 0x20) != 0)) {
          if (*(char FAR*)(uVar6 * 0x27 + 0x131) == '\0') {
            uVar6 = uVar6 + 6;
          }
        }
        else {
          cVar2 = f_1337_005c(8);
          if ((cVar2 != '\0') &&
             ((cVar2 = f_1337_005c(3), cVar2 != '\0' ||
              (*(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x4d) <=
               *(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x4f))))) {
            cVar2 = f_1337_005c(0xc);
            if (cVar2 == '\0') {
              bVar5 = f_1337_005c(3);
              uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
              iVar8 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
              iVar7 = *((int FAR*)MK_DG(iVar8 + 0x58));
              if ((-1 < iVar7) &&
                 ((iVar7 != 0 ||
                  (*((uint FAR*)MK_DG((bVar5 + 0x2b) * 0x27 + 0x125)) <= *((uint FAR*)MK_DG(iVar8 + 0x56)))))) {
                return bVar5 + 0x2b;
              }
            }
            cVar2 = f_1337_005c(0xc);
            if (cVar2 == '\0') {
              bVar5 = f_1337_005c(3);
              uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
              iVar8 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
              iVar7 = *((int FAR*)MK_DG(iVar8 + 0x58));
              if ((-1 < iVar7) &&
                 ((iVar7 != 0 ||
                  (*((uint FAR*)MK_DG((bVar5 + 0xec) * 0x27 + 0x125)) <= *((uint FAR*)MK_DG(iVar8 + 0x56)))))) {
                return bVar5 + 0xec;
              }
            }
            bVar5 = *(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x3e);
            bVar3 = f_1337_005c(3);
            uVar6 = (uint)bVar3 + (uint)*(byte FAR*)((uint)bVar5 * 0x95 + 0x2724);
            uVar9 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
            iVar8 = (int)*(undefined4 FAR*)((uint)param_1 << 2);
            iVar7 = *((int FAR*)MK_DG(iVar8 + 0x58));
            if ((iVar7 < 0) ||
               ((iVar7 == 0 && (*((uint FAR*)MK_DG(iVar8 + 0x56)) < *(uint FAR*)(uVar6 * 0x27 + 0x125))))) {
              return (uint)*(byte FAR*)((uint)bVar5 * 0x95 + 0x2724);
            }
            return uVar6;
          }
          bVar5 = f_1337_005c(3);
          uVar6 = bVar5 + 1;
        }
      }
      else {
        cVar2 = f_1337_005c(0x14);
        if (cVar2 == '\0') {
          uVar6 = 0x72;
        }
        else {
          cVar2 = f_1337_005c(4);
          if (cVar2 == '\0') {
            uVar6 = 0x71;
          }
          else {
            uVar6 = 0x70;
          }
        }
      }
    }
  }
  else {
    uVar6 = 0;
  }
  return uVar6;
}

