/* sks: ret=void near=0 args=--plant r1=fe|0|1|2|3|4,r0=ff|0|1|2|3 */
/* r16z: show the message for item (0xff = none) of kind: g_0862/g_0863 = kind/item while
   f_13ac_003e (if g_26a8) and f_130c_0020 run with the cursor (g_899f, g_899d) moved to
   (g_90da, g_90d8), then restored, both bytes back to 0xff. Kind 0xfe: print item name
   s_117a[item] and f_1363_003e(item) with format g_535b, or text g_53a1 for no item. Else find
   kind in the 30 six-byte records g_4a26 (none -> nothing) and print its name (+2) with the item
   (format g_52ed) or alone (g_5323). Output via f_12c4_003e.
   Register mirror (src/regmirror.h): the original saves SI after its locals and keeps the record
   index in SI (the callees see it); here SI is that index too, through helpers, and the
   parameters are volatile so Watcom uses no SI/DI itself.
   Test header: --plant kind = 0xfe (the item-message path, never hit with random kinds) or 0-4,
   item = 0xff or 0-3, so both 0xfe sub-paths run (COVDUMP check r16z). */
#include "ghidra.h"
#include "regmirror.h"
u8 kind_si(void);     /* mov ax,si; mov dx,6; imul dx; mov bx,ax; mov al,[bx+4a26]: g_4a26[SI*6] */
#pragma aux kind_si = 0x8b 0xc6 0xba 0x06 0x00 0xf7 0xea 0x8b 0xd8 0x8a 0x87 0x26 0x4a value [al] modify exact [ax bx dx];
u16 rec_si(void);     /* mov ax,si; mov dx,6; imul dx: SI*6 (DX = 0 as in the original) */
#pragma aux rec_si = 0x8b 0xc6 0xba 0x06 0x00 0xf7 0xea value [ax] modify exact [ax dx];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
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
#define RNAME (*(char FAR* __near*)(g_4a26 + rec_si() + 2))
void FN x_3ce8_2bc4(volatile u8 item, volatile int kind)
{
  volatile u16 sy;
  volatile u16 sx;
  char buf[0x100];
  rm_save_si();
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
    rm_rest_si();
    return;
  }
  for (rm_set_si(0); (int)rm_get_si() < 0x1e; inc_si())
    if (kind_si() == kind) break;
  if (rm_get_si() == 0x1e) { rm_rest_si(); return; }
  if (item != 0xff)
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)g_52ed, RNAME, NAME(item), f_1363_003e(item)));
  else
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)g_5323, RNAME));
  rm_rest_si();
}
