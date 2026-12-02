/* sks: ret=void near=0 */
/* r16z: twin of x_52b3_1837: put unit k (record s_0726 + k*0x34) at the cursor (object
   id at +0x1b gets position f_136f_0066(g_899f, g_899d), row g_899d, current = previous), set flag
   2 and clear flags 1 and 4 at +0x33; f_1315_007a(id, 0, 0, &tmp); print the type's value
   (f_1322_0025 of +0x24), f_1379_0043(g_899f) and g_899d with format g_6406 (f_52b3_24c2); then
   f_52b3_06cd(unit, 0, 0). The id is re-read from the unit record each use (same result unless
   something rewrites that field meanwhile) so the frame matches the original (deep test checks
   stack depth inside callees). */
#include "ghidra.h"
extern char FAR s_0726[];
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern char __near g_6406[];
extern u16 FN f_136f_0066();
extern u16 FN f_1379_0043();
extern int FN f_1315_007a();
extern u32 FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern int FN f_52b3_24c2();
extern int FN f_52b3_06cd();
#define ID (*(u16 FAR*)((u8 FAR*)s_0726 + (u16)k * 0x34 + 0x1b))
#define OB(id) (g_908e + (id) * 0x37)
void FN x_52b3_16a2(u8 k)
{
  u8 tmp[4];
  u8 FAR * volatile t;
  char buf[0xc8];
  t = *(u8 FAR* FAR*)((u8 FAR*)s_0726 + (u16)k * 0x34 + 0x1d);
  *(u16 FAR*)OB(ID) = f_136f_0066(g_899f, g_899d);
  *(u16 FAR*)(OB(ID) + 2) = g_899d;
  *(u16 FAR*)(OB(ID) + 4) = *(u16 FAR*)OB(ID);
  *(u16 FAR*)(OB(ID) + 6) = g_899d;
  OB(ID)[0x33] |= 2;
  OB(ID)[0x33] &= 0xfa;
  f_1315_007a(id, 0, 0, (void FAR*)tmp);
  f_52b3_24c2(f_1337_007a((char FAR*)buf, (char FAR*)g_6406, f_1322_0025(*(u32 FAR*)(t + 0x24)), f_1379_0043(g_899f), g_899d));
  f_52b3_06cd((u8 FAR*)s_0726 + (u16)k * 0x34, 0, 0);
}
/* PARKED r16z: default 200/0/200; deep 192/10/198: a callee's int 66h sees our CX/SI/DI (Watcom keeps the record pointer in SI/DI; the original has id in SI, DI untouched); same class as x_375a_075a. Frame size was matched (0xd4) first. */
