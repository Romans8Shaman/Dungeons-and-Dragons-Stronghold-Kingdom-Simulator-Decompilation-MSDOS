/* sks: ret=void near=0 */
/* r16z: play the sound picked by key g_8c27 ('1'-'9' -> 0-8, 'A'-'F' -> 9-14; other keys
   leave i = the caller's SI, as the original). If f_12a6_00cf(): g_07ad = 1. Else if the far
   pointer T[i] (DGROUP 0x8fc8) is set: g_07b6 = f_1337_0020(T[i]); g_07ba = f_2ad5_0761(g_07b6,
   dword T[i]+5); f_2ad5_07c2(g_07ba, g_8c25) (argument word high byte = DGROUP's, as the
   original's AH); f_134c_002a(T[i]); if f_0000_026c(segment of g_07ba) then g_07ad = 1, else
   g_07ba = 0 and fatal f_12ce_0020(0x81). i in SI. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_07ad;
extern volatile u32 __near g_07b6;
extern volatile u32 __near g_07ba;
extern volatile signed char FAR g_8c27;
extern volatile u8 FAR g_8c25;
extern u8 FAR * volatile FAR g_8fc8[];
extern u8 FN f_12a6_00cf();
extern u32 FN f_1337_0020();
extern u32 FN f_2ad5_0761();
extern int FN f_2ad5_07c2();
extern int FN f_134c_002a();
extern int FN f_0000_026c();
extern void FN f_12ce_0020();
u32 rd32_5(u8 FAR *p);
#pragma aux rd32_5 = 0x26 0x8b 0x47 0x05 0x26 0x8b 0x57 0x07 parm [es bx] value [dx ax] modify exact [ax dx];
void FN x_2ad5_081e(void)
{
  rm_save_si();
  if (f_12a6_00cf() != 0) { g_07ad = 1; rm_rest_si(); return; }
  if (g_8c27 >= 0x31 && g_8c27 <= 0x39) rm_set_si((int)g_8c27 - 0x31);
  else if (g_8c27 >= 0x41 && g_8c27 <= 0x46) rm_set_si((int)g_8c27 - 0x38);
  if (g_8fc8[rm_get_si()] == 0) { rm_rest_si(); return; }
  g_07b6 = f_1337_0020(g_8fc8[rm_get_si()]);
  g_07ba = f_2ad5_0761(g_07b6, rd32_5(g_8fc8[rm_get_si()]));
  f_2ad5_07c2(g_07ba, (DGSEG & 0xff00) | g_8c25);
  f_134c_002a(g_8fc8[rm_get_si()]);
  if (f_0000_026c((u16)(g_07ba >> 16)) != 0) g_07ad = 1;
  else { g_07ba = 0; f_12ce_0020(0x81); }
  rm_rest_si();
}
