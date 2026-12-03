/* sks: ret=void near=0 args=--plant r0=0-3,!d9097=1-4,!d908e=0|1,!d9090=9000|9100,f900000800=0|1|2|7,f910000800=0|1|3|6,a90018=0|0|1,a90014=1|3|0,a9004f=0|0|1,a9004b=1|3|0,a90086=0|0|1,a90082=1|3|0,a900bd=0|0|1,a900b9=1|3|0,a900f4=0|0|1,a900f0=1|3|0,a91018=0|0|1,a91014=1|3|0,a9104f=0|0|1,a9104b=1|3|0,a91086=0|0|1,a91082=1|3|0,a910bd=0|0|1,a910b9=1|3|0,a910f4=0|0|1,a910f0=1|3|0 */
/* r16z: per-unit status check for record n (0x37 bytes at g_908e). Only when rec[0x14] bit 0
   is set: fx = f_456d_3200(rec[0]), y = rec[2]. Unless rec[0x18] is set, look for a reason to clear
   the bit: any record whose kind (s_095d:2712 + 0x95*kind) has bit 0 and rec[0xf] >= 6, else any of
   the 4 tiles f_13f1_0025(fx-2+i, y) whose terrain word (s_095d:121 + 0x27*t) has bit 0x100. If
   found: clear the bit and show message 5841 (f_1337_004d with the kind's name dword at 26fa,
   f_456d_3200(rec[0]), rec[2]) via f_12c4_0039. Otherwise (or rec[0x18] set): unless
   f_1337_005c(0x28), find the first record whose kind word 2714 has bit 4; if any, message 5879 the
   same way and f_1322_007a(n, that record's kind, its byte 0x1a) (bytes passed as words with the
   original's leftover AH). The 0xa000 pushed before f_456d_3200 stays on the stack as an extra
   argument of both message calls. Register mirror: DI = n, SI = loop index; frame as the
   original (b -6, flag -5, y -4, fx -2). */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile __near g_908e;
extern volatile u16 __near g_9097;
extern char FAR s_095d[];
extern char __near g_5841[];
extern char __near g_5879[];
extern int FN f_456d_3200();
extern u8 FN f_13f1_0025();
extern u8 FN f_1337_005c();
extern char FAR * FN f_1337_004d();
extern int FN f_12c4_0039();
extern int FN f_1322_007a();
/* the original pushes 0xa000 and rec[2] before calling f_456d_3200, so that callee (and its ints)
   run 4 bytes deeper; the two words then serve as the extra arguments of f_1337_004d (y) and
   f_12c4_0039 (0xa000) */
void push_a000_y(u16 y);
#pragma aux push_a000_y = 0x68 0x00 0xa0 0x50 parm [ax] modify exact [sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
#define MSG(fmt) do { u16 r_; push_a000_y(*(volatile u16 FAR*)(REC(N) + 2)); r_ = f_456d_3200(*(volatile u16 FAR*)REC(N)); \
    { char FAR *m_ = f_1337_004d((char FAR*)fmt, *(volatile u32 FAR*)(s_095d + 0x26fa + *(volatile u8 FAR*)(REC(N) + 0xd) * 0x95), r_); \
      drop1(); f_12c4_0039(m_); drop1(); } } while (0)
#define N rm_get_di()
#define I rm_get_si()
#define REC(k) (g_908e + (k) * 0x37)
#define KW(k, o) (*(volatile u16 FAR*)(s_095d + (o) + (k) * 0x95))
#define AHW(k, b) ((u16)((((k) * 0x37) & 0xff00) | (b)))
void FN x_488d_1bff(volatile int n)
{
  volatile struct { u8 b, flag; int y, fx; } L;
  rm_save_sidi();
  rm_set_di(n);
  if (!(*(volatile u16 FAR*)(REC(N) + 0x14) & 1)) goto out;
  L.fx = f_456d_3200(*(volatile u16 FAR*)REC(N));
  L.y = *(volatile int FAR*)(REC(N) + 2);
  if (*(volatile u8 FAR*)(REC(N) + 0x18) == 0) {
    L.flag = 0;
    for (rm_set_si(0); I < g_9097; rm_set_si(I + 1))
      if ((KW(*(volatile u8 FAR*)(REC(I) + 0xd), 0x2712) & 1) && *(volatile u8 FAR*)(REC(I) + 0xf) >= 6) {
        L.flag = 1; break;
      }
    if (L.flag == 0)
      for (rm_set_si(0); (int)I < 4; rm_set_si(I + 1)) {
        L.b = f_13f1_0025(L.fx + I - 2, L.y);
        if (*(volatile u16 FAR*)(s_095d + 0x121 + L.b * 0x27) & 0x100) { L.flag = 1; break; }
      }
    if (L.flag != 0) {
      *(volatile u16 FAR*)(REC(N) + 0x14) &= 0xfffe;
      MSG(g_5841);
      goto out;
    }
  }
  if (f_1337_005c(0x28)) goto out;
  for (rm_set_si(0); I < g_9097; rm_set_si(I + 1))
    if (KW(*(volatile u8 FAR*)(REC(I) + 0xd), 0x2714) & 4) break;
  if (I >= g_9097) goto out;
  MSG(g_5879);
  f_1322_007a(N, AHW(I, *(volatile u8 FAR*)(REC(I) + 0xd)), AHW(I, *(volatile u8 FAR*)(REC(I) + 0x1a)));
out:
  rm_rest_sidi();
}
