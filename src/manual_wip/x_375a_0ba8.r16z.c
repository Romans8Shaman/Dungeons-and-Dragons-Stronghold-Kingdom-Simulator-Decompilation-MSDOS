/* sks: ret=void near=0 */
/* r16z: load part of a file into memory. fd = f_375a_0b70(name) (open); fd < 0 -> return.
   n = f_0000_238b(fd) (length); if skip: f_0000_0c57(fd, skip, 0) (seek) and n -= skip; n = min(n,
   max). buf = f_375a_075a(n > 0xc000 ? 0xc000 : n) (signed compare as the original). pos = 0;
   while n: c = min(n, 0xc000); c = f_0000_0d07(fd, buf, c) (read); stop on 0 or -1; then mode ?
   f_0000_0632(pos, buf, c, 0) : f_0000_03c2(pos, buf, c, 0) (copy out); pos += c, n -= c.
   f_0000_2225(fd) (close), f_375a_0718(buf) (free). fd in DI, c in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern int FN f_375a_0b70();
extern s32 FN f_0000_238b();
extern int FN f_0000_0c57();
extern void FAR * FN f_375a_075a();
extern int FN f_0000_0d07();
extern int FN f_0000_0632();
extern int FN f_0000_03c2();
extern int FN f_0000_2225();
extern int FN f_375a_0718();
void FN x_375a_0ba8(char FAR *name, u32 skip, u8 mode, u32 max)
{
  volatile struct { u32 pos; s32 n; void FAR *buf; } L;
  rm_save_sidi();
  rm_set_di(f_375a_0b70(name));
  if ((int)rm_get_di() < 0) { rm_rest_sidi(); return; }
  L.n = f_0000_238b(rm_get_di());
  if (skip != 0) {
    f_0000_0c57(rm_get_di(), skip, 0);
    L.n -= skip;
  }
  if ((u32)L.n > max) L.n = max;
  if (L.n > 0xc000L) L.buf = f_375a_075a(0xc000UL);
  else L.buf = f_375a_075a(L.n);
  L.pos = 0;
  while (L.n != 0) {
    if (L.n > 0xc000L) rm_set_si(0xc000);
    else rm_set_si((u16)L.n);
    rm_set_si(f_0000_0d07(rm_get_di(), L.buf, rm_get_si()));
    if (rm_get_si() == 0 || rm_get_si() == 0xffff) break;
    if (mode != 0) f_0000_0632(L.pos, L.buf, rm_get_si(), 0);
    else f_0000_03c2(L.pos, L.buf, rm_get_si(), 0);
    L.pos += rm_get_si();
    L.n -= rm_get_si();
  }
  f_0000_2225(rm_get_di());
  f_375a_0718(L.buf);
  rm_rest_sidi();
}
