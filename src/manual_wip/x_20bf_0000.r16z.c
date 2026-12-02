/* sks: ret=ax near=0 */
/* r16z: copy a w x h block: h times f_0000_261e(d, s, w) (memcpy), then d += w and
   s += 0x140 (one 320-byte screen row). As in the original, w is in SI and the row counter in DI
   (seen by the callee); the argument offsets are updated in place; AX ends 0. */
#include "ghidra.h"
extern void FN f_0000_261e();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov si,[bp+0e]; mov di,[bp+10] */
void ld_sidi(void);
#pragma aux ld_sidi = 0x8b 0x76 0x0e 0x8b 0x7e 0x10 modify exact [];
/* mov ax,di; dec di */
u16 di_post_dec(void);
#pragma aux di_post_dec = 0x8b 0xc7 0x4f value [ax] modify exact [ax];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_20bf_0000(u16 so, u16 ss, u16 doff, u16 ds_, u16 w, u16 h)
{
  save_sidi();
  ld_sidi();
  while (di_post_dec()) {
    f_0000_261e(MK_FP(ds_, doff), MK_FP(ss, so), get_si());
    doff += get_si();
    so += 0x140;
  }
  rest_sidi();
  return rd_ax();
}
