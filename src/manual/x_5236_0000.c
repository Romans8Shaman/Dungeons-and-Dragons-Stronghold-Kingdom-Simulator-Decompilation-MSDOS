/* sks: ret=al near=0 */
/* r16z: check a value: 0 when kind == 4 and DS words 0x9264 <= v < 0x9262 (unsigned);
   else wait for a key (f_12a6_0057), print DS:61b1 with v (f_0000_2747), wait again, and 1.
   v is in SI as in the original (seen by the callees); only AL is set. */
#include "ghidra.h"
extern void FN f_12a6_0057();
extern void FN f_0000_2747();
extern u16 __near g_9264;
extern u16 __near g_9262;
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
/* mov si,[bp+8] */
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x08 modify exact [];
u16 si_val(void);
#pragma aux si_val = value [si] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* push si; push ds; push 61b1h */
void push_args(void);
#pragma aux push_args = 0x56 0x1e 0x68 0xb1 0x61 modify exact [sp];
void drop6(void);
#pragma aux drop6 = 0x83 0xc4 0x06 modify exact [sp];
/* cmp si,[9264]; jb no; cmp si,[9262]; jb yes -> AX untouched: done as C on near globals */
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
u8 FN x_5236_0000(u16 kind, u16 v)
{
  save_si();
  ld_si();
  if (kind == 4 && si_val() >= g_9264 && si_val() < g_9262)   /* cmp si,[..]: AX kept */ { set_al(0); goto out; }
  f_12a6_0057();
  push_args(); f_0000_2747(); drop6();
  f_12a6_0057();
  set_al(1);
out:
  rest_si();
  return rd_al();
}
