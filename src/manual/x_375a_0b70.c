/* sks: ret=ax near=0 */
/* r16: retries f_0000_26f8(a, b, 0x41) while it fails (-1) with error code 0x20 or 0x37
   (DOS sharing/lock and network-busy errors). f_0000_0776 runs before each try, f_0000_07e7
   returns the error code. Borland keeps the result in DI and the error code in SI, and the
   DOS calls inside the helpers see those registers, so the C puts them there too. */
#include "ghidra.h"
extern void FN f_0000_0776();
extern int FN f_0000_07e7();
extern int FN f_0000_26f8();
int get_di(void);
#pragma aux get_di = 0x89 0xf8 value [ax] modify exact [ax];
void set_di(int v);
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
void set_si(int v);
#pragma aux set_si = 0x89 0xc6 parm [ax] modify exact [si];
int FN x_375a_0b70(int a, int b)
{
  int e;
  do {
    f_0000_0776();
    set_di(f_0000_26f8(a, b, 0x41));
    e = f_0000_07e7();
    set_si(e);
  } while (get_di() == -1 && (e == 0x20 || e == 0x37));
  return get_di();
}
