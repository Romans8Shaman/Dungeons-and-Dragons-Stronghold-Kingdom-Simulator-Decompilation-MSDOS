/* sks: ret=void near=0 */
/* r16z: f_5ed7_009b(i), then fill the 9 dwords at s_095d + 0x4230 + i * 12 with
   f_5ed7_0000() (one call each, in order). i in SI as in the original. Same shape as x_5ed7_009b. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_095d[];
extern u32 FN f_5ed7_0000();
extern int FN f_5ed7_009b();
#define F(o) { u32 v = f_5ed7_0000(); *(u32 FAR*)(s_095d + (int)rm_get_si() * 12 + (o)) = v; }
void FN x_5ed7_01c5(volatile int i)
{
  rm_save_si();
  rm_set_si(i);
  f_5ed7_009b(rm_get_si());
  F(0x4230) F(0x4234) F(0x4238) F(0x423c) F(0x4240) F(0x4244) F(0x4248) F(0x424c) F(0x4250)
  rm_set_dx((u16)((u32)(void FAR*)s_095d >> 16));   /* DX = the table segment, as the original */
  rm_rest_si();
}
