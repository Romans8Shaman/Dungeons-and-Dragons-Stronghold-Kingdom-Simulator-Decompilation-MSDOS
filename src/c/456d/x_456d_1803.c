/* sks: ret=ax near=0 */
/* r16z: remove entry i of the 0x12-byte table s_11f2 (count in DS word 0x91df): when
   i + 1 < count, move the following entries down (f_0000_26d7(dst, src, n)); then count-- and
   f_456d_0000(). As in the original, i is in SI (seen by the callees). */
#include "ghidra.h"
extern char FAR s_11f2[];
extern void FN f_0000_26d7();
extern u16 FN f_456d_0000();
extern u16 __near g_91df;
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x06 modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_456d_1803(u16 i)
{
  save_si();
  ld_si();
  if (get_si() + 1 < g_91df)
    f_0000_26d7(s_11f2 + get_si() * 0x12, s_11f2 + get_si() * 0x12 + 0x12,
                (g_91df - get_si() - 1) * 0x12);
  g_91df--;
  f_456d_0000();
  rest_si();
  return rd_ax();
}
