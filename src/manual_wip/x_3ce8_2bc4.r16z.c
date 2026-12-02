/* sks: ret=void near=0 */
/* r16z: show the message for item (0xff = none) of kind: g_0862/g_0863 = kind/item while
   f_13ac_003e (if g_26a8) and f_130c_0020 run with the cursor (g_899f, g_899d) moved to
   (g_90da, g_90d8), then restored, both bytes back to 0xff. Kind 0xfe: print item name
   s_117a[item] and f_1363_003e(item) with format g_535b, or text g_53a1 for no item. Else find
   kind in the 30 six-byte records g_4a26 (none -> nothing) and print its name (+2) with the item
   (format g_52ed) or alone (g_5323). Output via f_12c4_003e. */
#include "ghidra.h"
extern char FAR s_117a[];
extern volatile u8 FAR g_0862;
extern volatile u8 FAR g_0863;
extern volatile u8 FAR g_26a8;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern volatile u16 __near g_90d8;
extern volatile u16 __near g_90da;
extern u8 __near g_4a26[];
extern char __near g_52ed[];
extern char __near g_5323[];
extern char __near g_535b[];
extern char __near g_53a1[];
extern int FN f_13ac_003e();
extern int FN f_130c_0020();
extern char FAR * FN f_1363_003e();
extern char FAR * FN f_1337_007a();
extern int FN f_12c4_003e();
#define NAME(it) (*(char FAR* FAR*)(s_117a + (u16)(it) * 4))
#define RNAME(i) (*(char FAR* __near*)(g_4a26 + (i) * 6 + 2))
void FN x_3ce8_2bc4(u8 item, int kind)
{
  volatile u16 sy;
  volatile u16 sx;
  char buf[0x100];
  int i;
  g_0862 = (u8)kind;
  g_0863 = item;
  if (g_26a8 != 0) f_13ac_003e();
  sy = g_899f;
  sx = g_899d;
  g_899f = g_90da;
  g_899d = g_90d8;
  f_130c_0020();
  g_899f = sy;
  g_899d = sx;
  g_0862 = 0xff;
  g_0863 = 0xff;
  if (kind == 0xfe) {
    if (item != 0xff)
      f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)g_535b, NAME(item), f_1363_003e(item)));
    else
      f_12c4_003e((char FAR*)g_53a1);
    return;
  }
  for (i = 0; i < 0x1e; i++)
    if (g_4a26[i * 6] == kind) break;
  if (i == 0x1e) return;
  if (item != 0xff)
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)g_52ed, RNAME(i), NAME(item), f_1363_003e(item)));
  else
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)g_5323, RNAME(i)));
}
/* PARKED r16z: default 197/3/200: in the sprintf(buf, g_5323, name) branch the trace's 10-word view of the call's stack shows the word above the arguments: the original saves SI after 'sub sp' (so it is the caller's SI), Watcom saves SI before (so it is buf[0]). Prologue-order artefact; can't be matched from C. */
