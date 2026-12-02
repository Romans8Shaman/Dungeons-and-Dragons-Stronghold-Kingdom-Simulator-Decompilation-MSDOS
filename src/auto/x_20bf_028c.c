#include "ghidra.h"
extern u8 FAR g_02f2;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern char FAR g_240d[];
extern u16 FAR g_9268;
extern u16 FAR g_926a;
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_12d3_002a();


void FN x_20bf_028c(char param_1,byte *param_2,byte param_3)
{
  byte bVar1;
  uint uVar2;
  uint uVar3;
  byte *pbVar4;
  int iVar5;
  undefined2 uVar6;
  uint local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  if (((param_1 != '\r') && (param_1 != '\n')) && (param_1 != '\x1a')) {
    if (param_1 == '\x7f') {
      f_12d3_002a(g_9268,g_926a,g_042e * 0x140 + g_042c + 0x140,
                          g_0430);
    }
    else {
      bVar1 = param_1 - 0x20;
      if (bVar1 < 0x61) {
        uVar2 = (uint)*param_2;
        uVar6 = (undefined2)((ulong)param_2 >> 0x10);
        pbVar4 = (byte FAR*)param_2;
        uVar3 = (uint)pbVar4[bVar1 + 0xc1];
        local_6 = (byte FAR*)CONCAT22(g_0430,((byte FAR*)MK_DG(g_042c + g_042e * 0x140)));
        local_a = (byte FAR*)CONCAT22(uVar6,pbVar4 + *((int FAR*)MK_DG(pbVar4 + (uint)bVar1 * 2 + 1)) + 0x121);
        if (g_02f2 == '\x02') {
          for (local_e = 0; local_e < uVar2; local_e = local_e + 1) {
            iVar5 = 0;
            while( true ) {
              if ((int)uVar3 <= iVar5) break;
              if ((*local_a == 0x9f) || (*local_a == 0x9b)) {
                *local_6 = 0x92;
              }
              else if (*local_a != 0) {
                *local_6 = *local_a;
              }
              local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + 1);
              local_a = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_a + 2)),((byte FAR*)MK_DG(local_a)) + 1);
              iVar5 = iVar5 + 1;
            }
            local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + (0x140 - uVar3));
          }
        }
        else if (g_02f2 == '\0') {
          for (local_e = 0; local_e < uVar2; local_e = local_e + 1) {
            iVar5 = 0;
            while( true ) {
              if ((int)uVar3 <= iVar5) break;
              if (*local_a == 1) {
                *local_6 = 0xec;
              }
              else if (*local_a == 0xe) {
                *local_6 = param_3;
              }
              else if (*local_a != 0) {
                *local_6 = *local_a;
              }
              local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + 1);
              local_a = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_a + 2)),((byte FAR*)MK_DG(local_a)) + 1);
              iVar5 = iVar5 + 1;
            }
            local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + (0x140 - uVar3));
          }
        }
        else {
          for (local_e = 0; local_e < uVar2; local_e = local_e + 1) {
            iVar5 = 0;
            while( true ) {
              if ((int)uVar3 <= iVar5) break;
              if (*local_a == 1) {
                *local_6 = 0xec;
              }
              else if (*local_a == 0xe) {
                *local_6 = param_3;
              }
              else if ((*local_a < 0xe4) || (0xe7 < *local_a)) {
                if (*local_a != 0) {
                  *local_6 = *local_a;
                }
              }
              else {
                *local_6 = *local_a | 0x10;
              }
              local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + 1);
              local_a = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_a + 2)),((byte FAR*)MK_DG(local_a)) + 1);
              iVar5 = iVar5 + 1;
            }
            local_6 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&local_6 + 2)),((byte FAR*)MK_DG(local_6)) + (0x140 - uVar3));
          }
        }
        g_042c = g_042c + uVar3;
      }
      else {
        f_0000_2747(0x2f5,DGSEG,bVar1);
        f_12a6_0057();
      }
    }
  }
  return;
}

