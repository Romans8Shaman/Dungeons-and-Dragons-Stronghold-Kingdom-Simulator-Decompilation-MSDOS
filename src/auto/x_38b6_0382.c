#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_0438;
extern u16 FAR g_0881;
extern u16 FAR g_47fe;
extern u16 FAR g_4800;
extern u16 FAR g_899d;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90de;
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_12c4_005c();
extern int FN f_1322_0020();
extern int FN f_1337_0070();
extern int FN f_1337_007a();
extern int FN f_1379_0043();
extern int FN f_13d5_002f();
extern int FN f_38b6_0251();
extern int FN f_3aff_0721();


uint FN x_38b6_0382(undefined4 param_1,int param_2,undefined4 param_3)
{
  int *piVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  undefined2 uVar9;
  bool bVar10;
  undefined1 auStack_56 [46];
  undefined2 uStack_28;
  undefined2 uStack_26;
  undefined1 NP *puStack_24;
  uint local_8;
  uint local_6;
  undefined2 uStack_4;
  
  uVar7 = (((int FAR*)MK_S117a((uint)(byte)param_1 * 4)))[1];
  iVar4 = *((int FAR*)MK_S117a((uint)(byte)param_1 * 4));
  uVar8 = *((uint FAR*)MK_S117a(iVar4 + 0x39));
  _local_6 = CONCAT22(uStack_4,uVar8);
  iVar5 = *((int FAR*)MK_S117a(iVar4 + 0x3b));
  uVar6 = (uint)*((byte FAR*)MK_S117a(iVar4 + 0x2f));
  if (uVar6 == 4) {
    f_1322_0020();
  }
  else if (uVar6 < 5) {
    if (uVar6 < 4) {
      switch(uVar6) {
      case 0:
        piVar1 = (int FAR*)(uVar6 * 2 + (*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
        *piVar1 = *piVar1 + uVar6;
        puVar2 = (undefined1 FAR*)((int)(undefined2 FAR*)&g_4800 + uVar6 * 2 + param_2);
        *puVar2 = *puVar2;
        bVar10 = CARRY2(g_47fe,uVar7);
        g_47fe = g_47fe + uVar7;
        g_4800 = uVar6 + iVar5 + (uint)bVar10;
        *(undefined2 FAR*)(uVar8 + 0xb) = 0;
        *(undefined2 FAR*)(uVar8 + 9) = 0;
        *(undefined2 FAR*)(uVar8 + 0xf) = 0;
        *(undefined2 FAR*)(uVar8 + 0xd) = 0;
        if (g_0438 != '\0') {
          f_0000_2747();
          f_12a6_0057();
        }
        f_3aff_0721();
        f_1337_0070();
        return uVar8;
      case 2:
        return uVar6;
      case 3:
        puStack_24 = auStack_56;
        uStack_26 = 0x4000;
        uStack_28 = 0x10f0;
        f_1337_007a();
        uVar7 = f_12c4_005c();
        return uVar7;
      }
      do {
        uVar7 = (uint)(byte)((undefined1 FAR*)&g_90de)[(*(u8 FAR*)((u8 FAR*)&uStack_4 + 1))];
        if (((undefined1 FAR*)&g_90de)[(*(u8 FAR*)((u8 FAR*)&uStack_4 + 1))] == (byte)param_2) {
          uVar8 = 0;
          while ((uVar8 < g_0881 &&
                 ((uVar7 = f_1379_0043(), uVar7 != local_6 ||
                  (uVar7 = *(uint FAR*)(uVar8 * 0x13 + 2), uVar7 != (*(u16 FAR*)((u8 FAR*)&param_1 + 2))))))) {
            uVar8 = uVar8 + 1;
          }
          if (g_0881 <= uVar8) {
            return uVar7;
          }
          local_8 = 0;
          for (uVar7 = 0; uVar7 < g_9097; uVar7 = uVar7 + 1) {
            uVar6 = f_1379_0043();
            if (uVar6 == local_6) {
              uVar9 = (undefined2)((ulong)g_908e >> 0x10);
              if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 10))) == (*(u16 FAR*)((u8 FAR*)&param_1 + 2))) &&
                 (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 0x1a))) == (byte)param_2)) {
                local_8 = local_8 + 1;
              }
            }
          }
          uVar7 = (uint)*(byte FAR*)(uVar8 * 0x13 + (uint)(*(u8 FAR*)((u8 FAR*)&uStack_4 + 1)) + 0xe);
          if (uVar7 != local_8) {
            *(undefined1 FAR*)(uVar8 * 0x13 + (uint)(*(u8 FAR*)((u8 FAR*)&uStack_4 + 1)) + 0xe) = (undefined1)local_8;
            uVar7 = f_1379_0043();
            if ((uVar7 == local_6) && (uVar7 = g_899d, g_899d == (*(u16 FAR*)((u8 FAR*)&param_1 + 2)))) {
              if ((int)param_3 == 0 && (*(u16 FAR*)((u8 FAR*)&param_3 + 2)) == 0) {
                uVar7 = f_13d5_002f();
              }
              else {
                uVar7 = (uint)(*(u8 FAR*)((u8 FAR*)&uStack_4 + 1));
                *((undefined1 FAR*)MK_FP((u16)((u32)(param_3)>>16),(u16)((int)param_3 + uVar7))) = 1;
              }
            }
          }
        }
        bVar3 = (*(u8 FAR*)((u8 FAR*)&uStack_4 + 1)) + 1;
        _local_6 = CONCAT13(bVar3,_local_6);
        if (4 < bVar3) {
          return uVar7;
        }
      } while( true );
    }
  }
  else if (uVar6 == 5) {
    f_1322_0020();
  }
  else if (uVar6 == 6) {
    f_1322_0020();
  }
  else if ((uVar6 == 0xff) &&
          ((*(uint FAR*)((uint)*((byte FAR*)MK_S117a(iVar4 + 0x3e)) * 0x95 + 0x2716) & 0x800) == 0)) {
    if ((char)param_3 == '\0') {
      f_1322_0020();
    }
    else {
      f_1322_0020();
    }
  }
  uVar7 = (uint)*((byte FAR*)MK_S117a(iVar4 + 0x3e)) * 0x95;
  if ((*(uint FAR*)(uVar7 + 0x2714) & 0x8000) != 0) {
    uVar7 = f_38b6_0251();
  }
  return uVar7;
}

