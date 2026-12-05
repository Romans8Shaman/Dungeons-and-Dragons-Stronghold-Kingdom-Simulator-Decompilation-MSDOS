/* sks: ret=dxax near=0 */
/* r16z: load a whole file into the pool. fd = f_1337_0066(name) (open); fd < 0 -> fatal
   f_12ce_0020(0x23). n = f_0000_238b(fd) (file length), + 0xf if flag. res = f_3aff_0eda(n) (pool
   node). buf = f_1337_0043(min(n, 0xc000)) (signed compare, as the original). While n: c =
   min(n, 0xc000); f_0000_2666(buf, 0, c) (memset); f_0000_0d07(fd, buf, c) (read);
   f_3aff_0721(g_90b4, buf, (u32)c); n -= c. f_0000_2225(fd) (close), f_1337_0070(buf) (free),
   return res. fd in DI, c in SI as in the original; locals in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_90b4;
extern int FN f_1337_0066();
extern void FN f_12ce_0020();
extern s32 FN f_0000_238b();
extern u8 FAR * FN f_3aff_0eda();
extern u8 FAR * FN f_1337_0043();
extern int FN f_0000_2666();
extern int FN f_0000_0d07();
extern int FN f_3aff_0721();
extern int FN f_0000_2225();
extern int FN f_1337_0070();
u8 FAR * FN x_3aff_0fd0(char FAR * volatile name, volatile u8 flag)
{
  volatile struct { u8 FAR *res; u8 FAR *buf; s32 n; s32 t; } L;
  rm_save_sidi();
  rm_set_di(f_1337_0066(name));
  if ((int)rm_get_di() < 0) f_12ce_0020(0x23);
  L.t = f_0000_238b(rm_get_di());
  L.n = L.t;
  if (flag != 0) L.n += 0xf;
  L.res = f_3aff_0eda(L.n);
  if (L.n >= 0xc000L) L.buf = f_1337_0043(0xc000UL);
  else L.buf = f_1337_0043(L.n);
  while (L.n != 0) {
    if (L.n >= 0xc000L) rm_set_si(0xc000);
    else rm_set_si((u16)L.n);
    f_0000_2666(L.buf, 0, rm_get_si());
    f_0000_0d07(rm_get_di(), L.buf, rm_get_si());
    f_3aff_0721(g_90b4, L.buf, (u32)rm_get_si());
    L.n -= rm_get_si();
  }
  f_0000_2225(rm_get_di());
  f_1337_0070(L.buf);
  rm_rest_sidi();
  return L.res;
}
