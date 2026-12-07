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
/* The original tests skip with mov ax,[bp+0xa] / or ax,[bp+0xc], so AX = skip lo|hi
   at the f_0000_0c57 call, and pushes its args from memory. the export parked this with
   deep 203/66/131 (register leaks at the callee ints). do_seek replicates that
   sequence; the call itself is then made with no C-level arguments. */
void do_seek(void);
#pragma aux do_seek = 0x8b 0x46 0x0a 0x0b 0x46 0x0c 0x6a 0x00 0xff 0x76 0x0c \
  0xff 0x76 0x0a 0x57 modify exact [ax sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
/* At the f_375a_075a calls the original's DX is the current n low word (from the
   clamp compare); Watcom leaves skip's low word there. push075a pushes the u32
   argument (hi first, as the original) with DX reset to the given low word. */
void push075a(u32 arg);
#pragma aux push075a = 0x52 0x50 0x8b 0x56 0xf8 0x8b 0x46 0xfa parm [dx ax] modify exact [ax dx sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void set_ax(u16 v);
#pragma aux set_ax = "" parm [ax] modify exact [];
/* f_0000_0d07 (read): the original enters it with AX = n lo|hi (from its loop test)
   and pushes c/buf/fd from SI/memory/DI; Watcom's call setup zeroes AX loading the
   buf pointer. push0d07 replicates the original's sequence. */
void push0d07(void);
#pragma aux push0d07 = 0x8b 0x46 0xf8 0x0b 0x46 0xfa 0x56 0xff 0x76 0xfe \
  0xff 0x76 0xfc 0x57 modify exact [ax sp];
void FN x_375a_0ba8(char FAR *name, u32 skip, u8 mode, u32 max)
{
  volatile struct { u32 pos; s32 n; void FAR *buf; } L;
  rm_save_sidi();
  rm_set_di(f_375a_0b70(name));
  if ((int)rm_get_di() < 0) { rm_rest_sidi(); return; }
  L.n = f_0000_238b(rm_get_di());
  if (skip != 0) {
    do_seek(); f_0000_0c57(); drop8();
    L.n -= skip;
  }
  if ((u32)L.n > max) L.n = max;
  if (L.n > 0xc000L) { push075a(0xc000UL); L.buf = f_375a_075a(); drop4(); }
  else { push075a(L.n); L.buf = f_375a_075a(); drop4(); }
  L.pos = 0;
  while (L.n != 0) {
    if (L.n > 0xc000L) rm_set_si(0xc000);
    else rm_set_si((u16)L.n);
    push0d07();
    rm_set_si(f_0000_0d07()); drop8();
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
