#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))


int FN x_4a95_18cc(byte param_1)
{
  return (uint)*((byte FAR*)MK_S095d((uint)param_1 * 0x95 + 0x2719)) +
         (uint)*((byte FAR*)MK_S095d((uint)param_1 * 0x95 + 0x2718)) +
         (uint)*((byte FAR*)MK_S095d((uint)param_1 * 0x95 + 0x271a));
}

