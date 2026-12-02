/* sks: ret=void near=0 */
/* r16z: show the status line for slot i (0..4): v = g_9082[i]; unless force, skip if it is
   already shown (g_9012). Clear (f_12c4_0048); slot kind c = g_90de[i] (0xff -> none). If the
   cursor cell (g_899f, g_899d) is off the map (f_136f_0061 < 0), print message g_08f6 and clear
   the slot. Else cap v at g_9014 = f_2f6d_0451(i) (stored back), and if the kind's item
   s = s_117a[c]->+0x2f is set, print sprintf(buf, g_0921, v, g_9014, g_013f[s], f_13d5_0039(v)). */
#include "ghidra.h"
extern char FAR s_117a[];
extern volatile u8 FAR g_9082[];
extern volatile u8 FAR g_90de[];
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern char FAR * volatile FAR g_013f[];
extern volatile u16 __near g_9012;
extern volatile u16 __near g_9014;
extern char __near g_08f6[];
extern char __near g_0921[];
extern int FN f_12c4_0048();
extern int FN f_12c4_005c();
extern int FN f_136f_0061();
extern u16 FN f_2f6d_0451();
extern char FAR * FN f_13d5_0039();
extern char FAR * FN f_1337_007a();
void FN x_2f6d_18fe(int i, int force)
{
  volatile u8 s;
  volatile u8 c;
  volatile u16 v;
  char buf[0x50];
  if (i > 4) return;
  v = g_9082[i];
  if (force == 0 && g_9012 == v) return;
  g_9012 = v;
  f_12c4_0048();
  c = g_90de[i];
  if (c == 0xff) return;
  if (f_136f_0061(g_899f, g_899d) < 0) {
    f_12c4_005c((char FAR*)g_08f6, 0xa000);
    g_9082[i] = 0;
    return;
  }
  g_9014 = f_2f6d_0451((u8)i);
  if (v > g_9014) {
    v = g_9014;
    g_9082[i] = (u8)v;
  }
  s = (*(u8 FAR* FAR*)(s_117a + (u16)c * 4))[0x2f];
  if (s == 0xff) return;
  f_12c4_005c(f_1337_007a((char FAR*)buf, (char FAR*)g_0921, v, g_9014, g_013f[s], f_13d5_0039(v)), 0xa000);
}
