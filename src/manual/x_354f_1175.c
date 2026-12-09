/* sks: ret=ax near=0 args=--budget 2000000 */
/* x_354f_1175 true-C rewrite: load a list of far pointers
   from a file into arr: open the file named by
   f_1337_004d(DS:273d, DGROUP:8c6c) with f_1337_0066
   (handle h; < 0 -> 0 items); read the first record
   (f_354f_1104(h)), n = f_0000_219f(it) and free it
   (f_1337_0070); then arr[i] = f_354f_1104(h) for i < n
   (unsigned) and close h (f_0000_2225; it sees the AL
   left by the last read or free). Returns n. As in the
   original, i is in SI and h in DI (the DOS calls see
   them), saved by hand below the 6 bytes of locals; the
   loop test keeps the push_ax/pop_ax guard so the
   test never clobbers the AL the close call inherits.
   What is new vs his hybrid: the frame is exactly the
   original's (no Watcom register saves intrude, as they
   did when h was a C local cached in SI). Only the store_si
   remains as a multi-byte helper: a C store expression
   over a get_si() index lets Watcom allocate SI itself
   as the address scratch and destroy the counter. */
#include "ghidra.h"
extern u32 FN f_1337_004d();
extern int FN f_1337_0066();
extern u32 FN f_354f_1104();
extern u16 FN f_0000_219f();
extern void FN f_1337_0070();
extern void FN f_0000_2225();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void set_di(u16 v);
#pragma aux set_di = 0x8b 0xf8 parm [ax] modify exact [];
u16 get_di(void);
#pragma aux get_di = 0x8b 0xc7 value [ax] modify exact [ax];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
void zero_si(void);
#pragma aux zero_si = 0x33 0xf6 modify exact [];
void push_ax(void);
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);
#pragma aux pop_ax = 0x58 modify exact [ax sp];
void push_di(void);
#pragma aux push_di = 0x57 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
/* mov bx,si; shl bx,2; mov es,[bp+8]; add bx,[bp+6]; mov es:[bx+2],dx; mov es:[bx],ax */
void store_si(u32 v);
#pragma aux store_si = 0x8b 0xde 0xc1 0xe3 0x02 0x8e 0x46 0x08 0x03 0x5e 0x06 \
    0x26 0x89 0x57 0x02 0x26 0x89 0x07 parm [dx ax] modify exact [bx es];
struct fr11 { u32 q; u16 n; };   /* q at bp-6, n at bp-2 */
u16 FN x_354f_1175(u32 FAR *arr)
{
  volatile struct fr11 f;
  save_sidi();
  f.n = 0;
  set_di(f_1337_0066(f_1337_004d(MK_DG(0x273d), MK_DG(0x8c6c))));
  if ((int)get_di() >= 0) {
    f.q = f_354f_1104(get_di());
    f.n = f_0000_219f(f.q);
    f_1337_0070(f.q);
    zero_si();
    for (;;) {                        /* AX at the close is what the original leaves there */
      push_ax();
      if (get_si() >= f.n) { pop_ax(); break; }
      pop_ax();
      store_si(f_354f_1104(get_di()));
      inc_si();
    }
    push_di(); f_0000_2225(); drop2();
  }
  rest_sidi();
  return f.n;
}
