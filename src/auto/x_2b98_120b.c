#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_8ffe;


void FN x_2b98_120b(uint param_1,int param_2)
{
  char *pcVar1;
  int iVar2;
  int iVar3;
  int local_4;
  
  if ((int)param_1 < param_2) {
    for (iVar3 = 0; iVar3 < 10; iVar3 = iVar3 + 1) {
      for (iVar2 = 0; iVar2 < 0x69; iVar2 = iVar2 + 1) {
        if (((int)(param_1 + 1) < (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa))) &&
           ((int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) <= param_2 + 1)) {
          pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa));
          *pcVar1 = *pcVar1 + -1;
        }
        else if ((uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) == param_1 + 1) {
          *((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) = (char)param_2 + '\x01';
        }
        if (((int)(param_1 + 1) < (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0))) &&
           ((int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) <= param_2 + 1)) {
          pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0));
          *pcVar1 = *pcVar1 + -1;
        }
        else if ((uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) == param_1 + 1) {
          *((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) = (char)param_2 + '\x01';
        }
      }
    }
    for (local_4 = 0; local_4 < (int)(uint)g_8ffe; local_4 = local_4 + 1) {
      if (*((char FAR*)MK_S0726(local_4 * 0x34 + 0xc)) != -1) {
        if (((int)param_1 < (int)(uint)*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc))) &&
           ((int)(uint)*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc)) <= param_2)) {
          pcVar1 = ((char FAR*)MK_S0726(local_4 * 0x34 + 0xc));
          *pcVar1 = *pcVar1 + -1;
        }
        else if (*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc)) == param_1) {
          *((char FAR*)MK_S0726(local_4 * 0x34 + 0xc)) = (char)param_2;
        }
      }
    }
  }
  else {
    for (iVar3 = 0; iVar3 < 10; iVar3 = iVar3 + 1) {
      for (iVar2 = 0; iVar2 < 0x69; iVar2 = iVar2 + 1) {
        if (((int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) < param_2 + 1) ||
           ((int)(param_1 + 1) <= (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)))) {
          if ((uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) == param_1 + 1) {
            *((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) = (char)param_2 + '\x01';
          }
        }
        else {
          pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa));
          *pcVar1 = *pcVar1 + '\x01';
        }
        if (((int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) < param_2 + 1) ||
           ((int)(param_1 + 1) <= (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)))) {
          if ((uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) == param_1 + 1) {
            *((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) = (char)param_2 + '\x01';
          }
        }
        else {
          pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0));
          *pcVar1 = *pcVar1 + '\x01';
        }
      }
    }
    for (local_4 = 0; local_4 < (int)(uint)g_8ffe; local_4 = local_4 + 1) {
      if (*((char FAR*)MK_S0726(local_4 * 0x34 + 0xc)) != -1) {
        if (((int)(uint)*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc)) < param_2) ||
           ((int)param_1 <= (int)(uint)*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc)))) {
          if (*((byte FAR*)MK_S0726(local_4 * 0x34 + 0xc)) == param_1) {
            *((char FAR*)MK_S0726(local_4 * 0x34 + 0xc)) = (char)param_2;
          }
        }
        else {
          pcVar1 = ((char FAR*)MK_S0726(local_4 * 0x34 + 0xc));
          *pcVar1 = *pcVar1 + '\x01';
        }
      }
    }
  }
  return;
}

