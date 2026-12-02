/* sks: ret=ax near=0 */
/* r16z: s = f_5236_0121(v) (a segment, 0 = none); if s: when word s:2 is 0 store v at s:8,
   else at s:2. As in the original, v is in DI and s in SI (the near callee sees DI); AX is s. */
#include "ghidra.h"
extern u16 FN f_5236_0121();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov di,[bp+6]; push di */
void ld_push_di(void);
#pragma aux ld_push_di = 0x8b 0x7e 0x06 0x57 modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* mov es,si; mov es:[8 or 2],di */
void st8_di(void);
#pragma aux st8_di = 0x8e 0xc6 0x26 0x89 0x3e 0x08 0x00 modify exact [es];
void st2_di(void);
#pragma aux st2_di = 0x8e 0xc6 0x26 0x89 0x3e 0x02 0x00 modify exact [es];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_5236_01b9(u16 v)
{
  save_sidi();
  ld_push_di();
  set_si(f_5236_0121());
  drop2();
  if (rd_ax()) {
    if (*(u16 FAR*)MK_FP(get_si(), 2) == 0) st8_di(); else st2_di();
  }
  rest_sidi();
  return rd_ax();
}
