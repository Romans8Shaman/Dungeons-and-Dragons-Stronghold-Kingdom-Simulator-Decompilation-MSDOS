/* sks: ret=void near=0 args= */
/* r16z: random age step for record i (0x37 bytes, far g_908e): with chance 1/8
   (((long)rand() << 3) / 0x8000 == 0; rand = 0000:0ce1, long shift 0000:0a72, long divide
   0000:09c4, which pops its 8 argument bytes), if the record's type (+0x0d) has flag 0x2000 in the
   type table word s_095d:(type*0x95 + 0x2712) and c = f_12ff_0048(rec) is not negative, byte +0x36
   becomes (b - b % 6) + f_1363_0034(c - 1). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern char FAR s_095d[];
extern int FN f_0000_0ce1(void);
#pragma aux LSHC "*" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LSHC) f_0000_0a72;
extern long __far f_0000_0a72(long, u16);
#pragma aux LDIVP "*" parm routine [] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LDIVP) f_0000_09c4;
extern long __far f_0000_09c4(long a, long b);
extern char FN f_12ff_0048();
extern char FN f_1363_0034();
void FN x_488d_181d(int i)
{
  volatile char c;
  u8 b;
  if ((int)f_0000_09c4(f_0000_0a72((long)f_0000_0ce1(), 3), 0x8000L) != 0) return;
  if (!(*(u16 FAR*)(s_095d + (u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x2712) & 0x2000)) return;
  c = f_12ff_0048(g_908e + i * 0x37);
  if (c < 0) return;
  c--;
  b = g_908e[i * 0x37 + 0x36];
  b -= b % 6;
  g_908e[i * 0x37 + 0x36] = b + f_1363_0034(c);
}
