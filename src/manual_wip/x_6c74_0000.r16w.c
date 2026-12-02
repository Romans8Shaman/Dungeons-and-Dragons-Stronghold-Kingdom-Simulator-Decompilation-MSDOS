/* sks: ret=al near=0 */
/* r16w: for each k < g_90e6 (byte), call f_1363_0039(k, &flag) 10 times; if any call set
   the flag byte, f_12ef_0039() and return its AL, else AL = g_90e6. */
#include "ghidra.h"
extern u8 FAR g_90e6;
extern void FN f_1363_0039();
extern u8 FN f_12ef_0039();
u8 FN x_6c74_0000(void)
{
  u8 flag = 0, k = 0, n;
  int i;
  while ((n = g_90e6) > k) {
    for (i = 0; i < 10; i++) f_1363_0039(k, (u8 FAR*)&flag);
    k++;
  }
  if (flag) return f_12ef_0039();
  return n;
}
