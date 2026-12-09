/* sks: ret=ax near=0 */
/* x_5236_01b9 true-C rewrite: s = f_5236_0121(v) (a segment,
   0 = none); if s: when word s:2 is 0 store v at s:8, else
   at s:2. Return s. The logic is plain C, but the call
   environment is the original's: the callee chain observes
   DI (= v) and the caller's stack depth at the call (the
   original has pushed bp, si, di before pushing the arg),
   so SI/DI are stack-saved at entry and DI is loaded from
   the parameter slot before the call. Asm left: three
   small primitives, 7 bytes. */
#include "ghidra.h"
extern u16 FN f_5236_0121();
void save_sidi(void);   /* push si; push di */
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);   /* pop di; pop si */
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void ld_di_v(void);     /* mov di,[bp+6] (modify []: Watcom
   must not add its own DI save - the idiom; DI's plant
   is preserved by save_sidi/rest_sidi) */
#pragma aux ld_di_v = 0x8b 0x7e 0x06 modify exact [];
u16 FN x_5236_01b9(u16 v)
{
  u16 s;
  save_sidi();
  ld_di_v();
  s = f_5236_0121(v);
  if (s != 0) {
    if (*(u16 FAR*)MK_FP(s, 2) == 0)
      *(u16 FAR*)MK_FP(s, 8) = v;
    else
      *(u16 FAR*)MK_FP(s, 2) = v;
  }
  rest_sidi();
  return s;
}
