#include "ghidra.h"
extern char FAR g_2765[];
extern u16 FAR g_9097;
extern s8 FAR g_90e6;
extern int FN f_12ef_0034();
extern int FN f_12ef_0039();
extern int FN f_1337_005c();
extern int FN f_403f_4975();


void FN x_403f_4dd9(void)
{
  byte bVar1;
  char cVar2;
  char local_5;
  int local_4;
  
  local_5 = '\0';
  for (local_4 = 0; local_4 < (int)(uint)g_90e6; local_4 = local_4 + 1) {
    if (((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x3d) != '\0') &&
        (bVar1 = f_1337_005c(((char FAR*)g_2765 + 5)
                                     [(uint)*(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x3e) *
                                      0x95]),
        bVar1 < *(byte FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x2e))) &&
       ((*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x3f) != '\0' ||
        (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x4d) <=
         *(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x5b))))) {
      if (g_9097 < 0x21c) {
        f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
      }
      else if (*(char FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x3f) == '\0') {
        if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x45) < 0x23) {
          f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
        }
        else if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x45) < 0x4b) {
          cVar2 = f_1337_005c(8);
          if (cVar2 == '\0') {
            f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
          }
        }
        else {
          cVar2 = f_1337_005c(0x10);
          if (cVar2 == '\0') {
            f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
          }
        }
      }
      else if (*(int FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x47) == 0) {
        f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
      }
      else if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x45) < 0x19) {
        f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
      }
      else if (*(uint FAR*)((int)*((undefined4 FAR*)MK_DG(local_4 * 4)) + 0x45) < 0x32) {
        cVar2 = f_1337_005c(8);
        if (cVar2 == '\0') {
          f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
        }
      }
      else {
        cVar2 = f_1337_005c(0x10);
        if (cVar2 == '\0') {
          f_403f_4975(CONCAT11((char)((uint)&local_5 >> 8),(undefined1)local_4),&local_5);
        }
      }
    }
  }
  if (local_5 == '\0') {
    f_12ef_0034();
  }
  else {
    f_12ef_0039();
  }
  return;
}

