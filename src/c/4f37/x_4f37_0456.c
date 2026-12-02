/* sks: ret=void near=0 */
/* r16z: draw a list of n text lines (list[i], far strings; null entries skipped): first
   f_12d3_002f(g_89cd, 0, 0, "<g_5ce5>", 0); then for each line at y = 0x3c + 0x0e*i restore its
   background from image g_927c at video offset y*0x140 + 0xeb (f_12d3_002a), set the text
   position g_0430:g_042c:g_042e = a000 : 0xeb+6 : y+2 and print it with f_13f1_0039 (into a
   0x78-byte buffer, font g_8a19, width 0x45, 3) + f_12c4_0057(.., g_8a19, 0x13f, 0xf). A line
   starting with '%' is printed without that mark with g_02f2 = 2 (then 0), '@' without the mark.
   Finally f_4f37_0634(g_5cef) unless g_5cef is 0xff.
   Register mirror (src/regmirror.h): i in SI and y in DI as in the original (its callees see
   them), parameters volatile, locals one struct in the original's frame layout (buffer -7e,
   x -06, line pointer -04).
   The skip over null entries is a helper with the original's instructions per entry, so a
   mostly-null list costs the same (budget-border trials). */
#include "ghidra.h"
#include "regmirror.h"
extern void FAR * FAR g_89cd;
extern void FAR * FAR g_927c;
extern void FAR * FAR g_8a19;
extern volatile u16 FAR g_0430;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern volatile u8 FAR g_02f2;
extern char __near g_5ce5[];
extern u8 __near g_5cef;
extern int FN f_12d3_002f();
extern int FN f_12d3_002a();
extern char FAR * FN f_13f1_0039();
extern int FN f_12c4_0057();
extern int FN f_4f37_0634();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void add_di14(void);
#pragma aux add_di14 = 0x83 0xc7 0x0e modify exact [];
/* DI*0x140 + [bp-6] in DX, as the original computes it (mov ax,di; mov dx,140h; imul dx;
   mov dx,[bp-6]; add dx,ax) */
u16 yoff_dx(void);
#pragma aux yoff_dx = 0x8b 0xc7 0xba 0x40 0x01 0xf7 0xea 0x8b 0x56 0xfa 0x03 0xd0 value [dx] modify exact [ax dx];
/* list[SI]: non-zero test, L.s = list[SI] (stored as the original does), and the pointer itself;
   all read word by word like the original (offset wrap at ffff matters) */
u16 lnz_si(void);
#pragma aux lnz_si = 0x8b 0xc6 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x07 0x26 0x0b 0x47 0x02 value [ax] modify exact [ax bx es];
void ls_si(void);
#pragma aux ls_si = 0x8b 0xc6 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0x89 0x46 0xfe 0x89 0x56 0xfc modify exact [ax bx dx es];
char FAR *lp_si(void);
#pragma aux lp_si = 0x8b 0xc6 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x1f 0x8e 0xc0 value [es bx] modify exact [ax bx es];
/* The original's loop over the entries, as a helper with the same instructions per null entry
   (13): from the loop test, skip null entries (DI += 0x0e, SI++); returns 1 at a non-null entry
   SI < n, 0 at the end. */
u16 next_entry(void);
#pragma aux next_entry = 0xeb 0x19 \
  0x8b 0xc6 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x07 0x26 0x0b 0x47 0x02 \
  0x75 0x11 0xeb 0x00 \
  0x83 0xc7 0x0e 0x46 \
  0x3b 0x76 0x0a 0x7d 0x02 0xeb 0xe0 \
  0x33 0xc0 0xeb 0x03 \
  0xb8 0x01 0x00 value [ax] modify exact [ax bx es];
#define I rm_get_si()
#define Y rm_get_di()
void FN x_4f37_0456(char FAR * FAR * volatile list, volatile int n)
{
  volatile struct { char buf[0x78]; u16 x; char FAR *s; } L;
  rm_save_sidi();
  f_12d3_002f(g_89cd, 0, 0, (char FAR*)g_5ce5, 0);
  L.x = 0xeb;
  rm_set_di(0x3c);
  rm_set_si(0);
  while (next_entry()) {
    f_12d3_002a(g_927c, yoff_dx(), 0xa000);
    g_0430 = 0xa000;
    g_042c = L.x + 6;
    g_042e = Y + 2;
    ls_si();
    if (*L.s == '%') {
      g_02f2 = 2;
      f_12c4_0057(f_13f1_0039((char FAR*)L.buf, L.s + 1, g_8a19, 0x45, 3), g_8a19, 0x13f, 0xf);
      g_02f2 = 0;
    } else if (*L.s == '@')
      f_12c4_0057(f_13f1_0039((char FAR*)L.buf, L.s + 1, g_8a19, 0x45, 3), g_8a19, 0x13f, 0xf);
    else
      f_12c4_0057(f_13f1_0039((char FAR*)L.buf, lp_si(), g_8a19, 0x45, 3), g_8a19, 0x13f, 0xf);
    add_di14();
    inc_si();
  }
  if (g_5cef != 0xff) f_4f37_0634(g_5cef);
  rm_rest_sidi();
}
