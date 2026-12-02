/* sks: ret=void near=0 */
#include "ghidra.h"
extern char FAR s_0726[];
extern u32 FN f_1322_0025();
extern int FN f_1337_007a();          /* sprintf */
#define REC(k) ((u8 FAR*)(s_0726 + (u16)((u16)(k) * 0x34)))

void FN x_52b3_12b7(u8 k, char FAR *buf)
{
  if (!((*(u8 FAR* FAR*)(REC(k) + 0x17))[0x33] & 1))
    f_1337_007a(buf, MK_DG(0x638d), f_1322_0025(*(u32 FAR*)(*(u8 FAR* FAR*)(REC(k) + 0x1d) + 0x24)));
  else
    f_1337_007a(buf, MK_DG(0x63a2), f_1322_0025(*(u32 FAR*)(*(u8 FAR* FAR*)(REC(k) + 0x1d) + 0x24)));
}
