/* sks: ret=void near=0 */
/* r16z: take amount amt from the store of item k: rec = s_117a[k] (far pointers), its
   long at +0x56. If it holds at least amt (signed), it is reduced by amt. Otherwise the rest
   (amt - store) is kept, the store becomes 0, m = f_663c_0904(k), and the long g_8991 is
   reduced by the smaller of the rest and m. The record pointer is re-read each time, like the
   original. */
#include "ghidra.h"
extern u8 FAR * volatile FAR s_117a[];
extern volatile s32 FAR g_8991;
extern s32 FN f_663c_0904();
#define REC (*(volatile s32 FAR*)(s_117a[k] + 0x56))
void FN x_663c_0a02(volatile u8 k, volatile s32 amt)
{
  volatile s32 m;
  if (REC >= amt) {
    REC -= amt;
    return;
  }
  amt -= REC;
  REC = 0;
  m = f_663c_0904(k);
  if (amt < m) g_8991 -= amt;
  else g_8991 -= m;
}
