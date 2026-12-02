/* sks: ret=void near=0 */
/* r16: frees the 8 far blocks in the table at DGROUP:2a5b (f_375a_0718) and clears it. */
#include "ghidra.h"
extern void FAR * FAR g_2a5b[8];
extern void FN f_375a_0718();
void FN x_375a_0a10(void)
{
  volatile u8 i;   /* Borland keeps i on the stack at [bp-1] */
  for (i = 0; i < 8; i++) {
    if (g_2a5b[i]) f_375a_0718(g_2a5b[i]);
    g_2a5b[i] = 0;
  }
}
