/* sks: ret=void near=0 args=--plant r0=0|101|202|505|3|11|27,r1=0|101|303|5|1d,!d9097=1-6,!d908e=0-20,!d9090=9000|9100,f900000800=0|1|2|5,f910000800=0|1|3,!d8a09=0-100,!d8a0b=8820|8900 */
/* r16z: mark map cell (x, y) (far table g_8a09, row 0x128, +0x128) with bits 3, then for
   every record i (0x37 bytes at g_908e) from the last down to 0 standing on (x, y): r =
   f_456d_2da3(x, y); r >= 0 -> rec[0] = r (moved off); else unless the kind's flag s_095d:26d6 +
   0x95*kind is set, show a message: sprintf(buf2, "<5665>", f_1322_002a(buf1, kind name dword
   26fa), x, y) via f_12c4_0039; then f_1322_0034(i). The original pushes 0xa000, y, x before
   f_1322_002a (extra stack words of the message calls; mirrored with inline push/drop helpers).
   Register mirror: DI = x, SI = i; frame as the original (buf1 -0xa4, buf2 -0x54, r -4, kind -1). */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile __near g_908e;
extern volatile u16 __near g_9097;
extern u8 FAR * volatile __near g_8a09;
extern char FAR s_095d[];
extern char __near g_5665[];
extern int FN f_456d_2da3();
extern char FAR * FN f_1322_002a();
extern char FAR * FN f_1337_007a();
extern int FN f_12c4_0039();
extern int FN f_1322_0034();
void push3(u16 y, u16 x);
#pragma aux push3 = 0x68 0x00 0xa0 0x50 0x52 parm [ax] [dx] modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x04 modify exact [sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
void dec_si(void);
#pragma aux dec_si = 0x4e modify exact [];
#define I rm_get_si()
#define X rm_get_di()
#define REC (g_908e + I * 0x37)
void FN x_456d_2e4c(volatile int x, volatile int y)
{
  volatile struct { char b1[0x50]; char b2[0x50]; int r; u8 pad, kind; } L;
  rm_save_sidi();
  rm_set_di(x);
  *(volatile u16 FAR*)(g_8a09 + y * 0x128 + X * 2 + 0x128) |= 3;
  for (rm_set_si(g_9097 - 1); (int)I >= 0; dec_si()) {
    if (*(volatile int FAR*)REC != (int)X) continue;
    if (*(volatile int FAR*)(REC + 2) != y) continue;
    L.r = f_456d_2da3(X, y);
    if (L.r >= 0) { *(volatile int FAR*)REC = L.r; continue; }
    L.kind = *(volatile u8 FAR*)(REC + 0xd);
    if (*(volatile u8 FAR*)(s_095d + 0x26d6 + L.kind * 0x95) == 0) {
      char FAR *n_, FAR *m_;
      push3(y, X);
      n_ = f_1322_002a((char FAR*)L.b1, *(volatile u32 FAR*)(s_095d + 0x26fa + L.kind * 0x95));
      m_ = f_1337_007a((char FAR*)L.b2, (char FAR*)g_5665, n_);
      drop2();
      f_12c4_0039(m_);
      drop1();
    }
    f_1322_0034(I);
  }
  rm_rest_sidi();
}
