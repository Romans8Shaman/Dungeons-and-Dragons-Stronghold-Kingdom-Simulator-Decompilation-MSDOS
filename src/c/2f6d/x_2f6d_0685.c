/* sks: ret=void near=0 */
/* r16z: end-of-turn bookkeeping. If g_9096: each unit's stats byte +0x31 (stats at unit
   +0x17, units s_0726 + i*0x34, i < g_8ffe) is reset to the unit's +0x21 when f_1322_0057(), else
   to the stats' +0x32. Then push the current state g_9074 (0x13 bytes) onto the history s_07f8
   (count g_0881, cursor g_0883): at the end, skip it if it equals g_086e, else drop the oldest when
   0x12c are kept (memmove, count 0x12b); in the middle, close the gap after the cursor and drop one,
   then skip if equal to g_086e. Skips show g_9074 (f_2f6d_1db1); else append and show the copy. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern char FAR s_07f8[];
extern volatile u8 FAR g_9096;
extern volatile u8 FAR g_8ffe;
extern char FAR g_9074[];
extern char __near g_086e[];
extern volatile u16 __near g_0881;
extern volatile u16 __near g_0883;
extern u8 FN f_1322_0057();
extern int FN f_0000_25f6();
extern int FN f_0000_26d7();
extern int FN f_0000_261e();
extern int FN f_2f6d_1db1();
#define UNIT(i) ((u8 FAR*)s_0726 + (i) * 0x34)
#define STATS(i) (*(u8 FAR* FAR*)(UNIT(i) + 0x17))
#define HIST(n) ((char FAR*)s_07f8 + (n) * 0x13)
void FN x_2f6d_0685(void)
{
  int i;
  if (g_9096 != 0) {
    if (f_1322_0057() != 0) {
      for (i = 0; i < (int)g_8ffe; i++) STATS(i)[0x31] = UNIT(i)[0x21];
    } else {
      for (i = 0; i < (int)g_8ffe; i++) STATS(i)[0x31] = STATS(i)[0x32];
    }
  }
  /* mandate fix (part 131): the original's stats loops count in SI (xor si,si;
     inc si per unit), so after the g_9096 block SI = g_8ffe; Watcom counts in AX
     and leaves SI at the caller's value, and a downstream callee reads SI.
     Restore the original's SI here (no-op when g_9096 == 0, as in the original). */
  if (g_9096 != 0) rm_set_si(g_8ffe);
  if (g_0883 >= g_0881) {
    if (f_0000_25f6((char FAR*)g_086e, (char FAR*)g_9074, 0x13) == 0) {
      f_2f6d_1db1((char FAR*)g_9074);
      return;
    }
    if (g_0881 >= 0x12c) {
      f_0000_26d7(HIST(0), HIST(1), 0x1631);
      g_0881 = 0x12b;
    }
  } else {
    if (g_0883 + 1 < g_0881)
      f_0000_26d7(HIST(g_0883), HIST(g_0883 + 1), (g_0881 - g_0883 - 1) * 0x13);
    g_0881--;
    if (f_0000_25f6((char FAR*)g_086e, (char FAR*)g_9074, 0x13) == 0) {
      f_2f6d_1db1((char FAR*)g_9074);
      return;
    }
  }
  f_0000_261e(HIST(g_0881), (char FAR*)g_9074, 0x13);
  g_0881++;
  f_2f6d_1db1(HIST(g_0881 - 1));
}
/* PARKED r16z: default 395/5/0, deep 283/9/108: memory-only DIFFs (pairs of bytes 0x100 apart swapped, e.g. DGROUP+0x25ee/0x26ee); cause not found inside the 8-minute time-box (call arguments and loop order checked against the original). */
