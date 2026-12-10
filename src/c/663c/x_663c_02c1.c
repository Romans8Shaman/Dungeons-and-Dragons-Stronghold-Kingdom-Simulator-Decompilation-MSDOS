/* sks: ret=ax near=0 */
/* Mandate run (2026-12-09, part 126): re-admitted from the auto C (the counted r7 version) under CHANGES.md deviation D24. Header added; body unchanged. */
#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern char FAR g_23fc[];
extern u8 FAR g_74ac;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


char * FN x_663c_02c1(undefined2 param_1,int param_2,uint *param_3,undefined1 *param_4,char param_5)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  uint local_6;
  uint local_4;
  
  *param_4 = 0;
  iVar1 = f_1379_0043(param_1);
  *param_3 = 0xffff;
  local_6 = 0xffff;
  uVar5 = 0xffff;
  local_4 = 0xffff;
  for (uVar4 = 0; uVar4 < g_9097; uVar4 = uVar4 + 1) {
    iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37))));
    if (iVar2 == iVar1) {
      uVar6 = (undefined2)((ulong)g_908e >> 0x10);
      iVar2 = (int)g_908e;
      if (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + uVar4 * 0x37 + 2))) == param_2) {
        uVar3 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + uVar4 * 0x37 + 0xd))) * 0x95;
        if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar3 + 0x26d6))) != '\0') {
          return ((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar3 & 0xff00)));
        }
        if ((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar2 + uVar4 * 0x37 + 0xd) * 0x95 + 0x271c))) != -1) &&
           (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + uVar4 * 0x37 + 0x1a))) != -1)) {
          if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + uVar4 * 0x37 + 0x1a))) == param_5) {
            *param_3 = uVar4;
          }
          else if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + uVar4 * 0x37 + 0x1a))) == g_74ac) {
            local_6 = uVar4;
          }
          if ((local_4 != 0xffff) &&
             (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0x1a))) != local_4)) {
            *param_4 = 1;
          }
          local_4 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0x1a)));
          uVar5 = uVar4;
        }
      }
    }
  }
  if (*param_3 == 0xffff) {
    if (local_6 == 0xffff) {
      if (uVar5 == 0xffff) {
        return (char FAR*)g_23fc + 4;
      }
      *param_3 = uVar5;
    }
    else {
      *param_3 = local_6;
    }
  }
  uVar6 = (undefined2)((ulong)g_908e >> 0x10);
  iVar1 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + *param_3 * 0x37 + 0xd))) * 0x95;
  g_74ac = *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + *param_3 * 0x37 + 0x1a)));
  return (char FAR*)CONCAT11((char)((uint)iVar1 >> 8),'\x01' << (*((byte FAR*)MK_S095d(iVar1 + 0x271c)) & 0x1f));
}

