/* sks: ret=void near=0 */
/* r16: f_5236_0121(x) returns a block segment (0 = none). Stores x at seg:0002 if that
   word is non-zero, else at seg:0008. */
#include "ghidra.h"
extern u16 FN f_5236_0121();
void FN x_5236_01b9(int x)
{
  u16 seg = f_5236_0121(x);
  if (seg == 0) return;
  if (*(int FAR*)MK_FP(seg, 2) == 0) *(int FAR*)MK_FP(seg, 8) = x;
  else *(int FAR*)MK_FP(seg, 2) = x;
}
