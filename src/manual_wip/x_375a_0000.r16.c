/* sks: ret=ax near=0 */
/* r16: opens slot i: f_375a_0b70(name[i]) (file open with retry) stores the handle in the
   word table at s_0ef4:2420, and clears the slot's far pointer at s_0ef4:1320. Returns i. */
#include "ghidra.h"
/* Borland keeps i in SI and the DOS calls in the open routine see SI: load it there too. */
void si_from_arg(void);
#pragma aux si_from_arg = 0x8b 0x76 0x06 modify exact [si];
extern char FAR s_0ef4[];
extern int FN f_375a_0b70();
int FN x_375a_0000(int i)
{
  si_from_arg();
  ((int FAR*)(s_0ef4 + 0x2420))[i] = f_375a_0b70(((void FAR* FAR*)s_0ef4)[i]);
  ((void FAR* FAR*)(s_0ef4 + 0x1320))[i] = 0;
  return i;
}
