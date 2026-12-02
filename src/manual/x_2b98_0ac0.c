/* sks: ret=dxax near=0 */
/* r16z: display name of unit o: the type name n = *(b + 0x24) (b = *(o + 0x1d)), or
   sprintf(buf, fmt, n) (f_1337_007a, returns buf) with the first matching format by the flags
   word o+0x2b: 0x20 -> g_07f8, 4 -> g_0803, 0x800 -> g_080d, stats flag (*(o+0x17))+0x14 bit 1
   -> g_0817, 0x200 -> g_0823, 0x80 -> g_0830, 0x40 -> g_083c (DGROUP strings). */
#include "ghidra.h"
extern char __near g_07f8[];
extern char __near g_0803[];
extern char __near g_080d[];
extern char __near g_0817[];
extern char __near g_0823[];
extern char __near g_0830[];
extern char __near g_083c[];
extern char FAR * FN f_1337_007a();
#define FL (*(volatile u16 FAR*)(o + 0x2b))
#define B (*(u8 FAR * volatile FAR*)(o + 0x1d))
#define A (*(u8 FAR * volatile FAR*)(o + 0x17))
#define NAME (*(char FAR * volatile FAR*)(B + 0x24))
#define FMT(g) return f_1337_007a(buf, (char FAR*)g, NAME)
char FAR * FN x_2b98_0ac0(u8 FAR *o, char FAR *buf)
{
  if (FL & 0x20) FMT(g_07f8);
  if (FL & 4) FMT(g_0803);
  if (FL & 0x800) FMT(g_080d);
  if (*(volatile u16 FAR*)(A + 0x14) & 1) FMT(g_0817);
  if (FL & 0x200) FMT(g_0823);
  if (FL & 0x80) FMT(g_0830);
  if (FL & 0x40) FMT(g_083c);
  return NAME;
}
