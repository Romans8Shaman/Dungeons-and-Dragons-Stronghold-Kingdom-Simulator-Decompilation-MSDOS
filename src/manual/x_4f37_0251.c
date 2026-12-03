/* sks: ret=void near=0 args=--plant d0430=a000 */
/* r16z: redraw the side panel: f_1342_0043; draw image g_89cd at (0,0) with mask text 5ce5
   (f_12d3_002f); unless g_7144: images g_89f5 at offset 0x8fa4 and g_89c1 at 0xe249 of the screen
   (f_12d3_002a); for each of the 5 slots g_90de[i] != 0xff (a side): text position (0xea,
   0x87+13i); c = 'F' if the side's group s_117a[side][0x2f] is 0xff else the first char of the
   group name (far table DGROUP 0xeb); f_13f1_0039(buf1, s_117a[side], g_8a25, 0x2a, 3), then
   sprintf(buf2, "<5cff>", that, c) shown by f_12c4_002f(.., g_8a25, 0x13f, 0x0e); then
   f_4f37_007e and f_4f37_01af. The original pushes the outer call's arguments (and c) before the
   inner calls; mirrored with small push/drop helpers. Register mirror: SI = slot. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 __near g_7144;
extern volatile u8 __near g_90de[];
extern volatile u16 __near g_042c;
extern volatile u16 __near g_042e;
extern volatile u16 __near g_89cd, g_89cf, g_89f5, g_89f7, g_89c1, g_89c3, g_8a25, g_8a27;
extern u8 FAR * volatile FAR s_117a[];
extern u8 FAR * volatile __near g_00eb[];
extern char __near g_5ce5[];
extern char __near g_5cff[];
u8 rdb(u16 off, u16 seg);
#pragma aux rdb = 0x8e 0xc2 0x26 0x8a 0x07 parm [bx] [dx] value [al] modify exact [es al];
#define W117(k, h) (((volatile u16 FAR*)s_117a)[(k) * 2 + (h)])
#define WEB(k, h) (((volatile u16 __near*)g_00eb)[(k) * 2 + (h)])
extern int FN f_1342_0043();
extern int FN f_12d3_002f();
extern int FN f_12d3_002a();
extern char FAR * FN f_13f1_0039();
extern char FAR * FN f_1337_007a();
extern int FN f_12c4_002f();
extern int FN f_4f37_007e();
extern int FN f_4f37_01af();
void push4(u16 lo, u16 hi);
#pragma aux push4 = 0x6a 0x0e 0x68 0x3f 0x01 0x52 0x50 parm [ax] [dx] modify exact [sp];
void push_c(u8 c);
#pragma aux push_c = 0x98 0x50 parm [al] modify exact [ax sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x08 modify exact [sp];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define I rm_get_si()
void FN x_4f37_0251(void)
{
  volatile struct { char b2[0x80]; char b1[0x80]; u8 c, k; } L;
  rm_save_si();
  f_1342_0043();
  f_12d3_002f(g_89cd, g_89cf, 0, 0, (char FAR*)g_5ce5, 0);
  if (g_7144 != 0) goto out;
  f_12d3_002a(g_89f5, g_89f7, 0x8fa4, 0xa000);
  f_12d3_002a(g_89c1, g_89c3, 0xe249, 0xa000);
  for (rm_set_si(0); (int)I <= 4; inc_si()) {
    if (g_90de[I] == 0xff) continue;
    g_042c = 0xea;
    g_042e = I * 0xd + 0x87;
    L.k = rdb(W117(g_90de[I], 0) + 0x2f, W117(g_90de[I], 1));
    if (L.k == 0xff) L.c = 0x46;
    else L.c = rdb(WEB(L.k, 0), WEB(L.k, 1));
    push4(g_8a25, g_8a27);
    push_c(L.c);
    {
      char FAR *r1 = f_13f1_0039((char FAR*)L.b1, s_117a[g_90de[I]], g_8a25, g_8a27, 0x2a, 3);
      char FAR *r2 = f_1337_007a((char FAR*)L.b2, (char FAR*)g_5cff, r1);
      drop1();
      f_12c4_002f(r2);
      drop4();
    }
  }
  f_4f37_007e();
  f_4f37_01af();
out:
  rm_rest_si();
}
