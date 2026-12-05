/* sks: ret=void near=0 */
/* r16z: fill the 9 dwords at s_095d + 0x4dd0 + i * 12 with f_5ed7_0000() (one call each,
   in order). i in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_095d[];
extern u32 FN f_5ed7_0000();
#define F(o) { u32 v = f_5ed7_0000(); *(u32 FAR*)(s_095d + (int)rm_get_si() * 12 + (o)) = v; }
void FN x_5ed7_009b(volatile int i)
{
  rm_save_si();
  rm_set_si(i);
  F(0x4dd0) F(0x4dd4) F(0x4dd8) F(0x4ddc) F(0x4de0) F(0x4de4) F(0x4de8) F(0x4dec) F(0x4df0)
  rm_set_dx((u16)((u32)(void FAR*)s_095d >> 16));   /* DX = the table segment, as the original */
  rm_rest_si();
}
