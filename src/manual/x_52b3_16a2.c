/* sks: ret=void near=0 */
/* r16z: twin of x_52b3_1837: put unit k (record s_0726 + k*0x34) at the cursor (object
   id at +0x1b gets position f_136f_0066(g_899f, g_899d), row g_899d, current = previous), set flag
   2 and clear flags 1 and 4 at +0x33; f_1315_007a(id, 0, 0, &tmp); print the type's value
   (f_1322_0025 of +0x24), f_1379_0043(g_899f) and g_899d with format g_6406 (f_52b3_24c2); then
   f_52b3_06cd(unit, 0, 0). The id is read once into SI, as in the original. Register mirror: see the helpers below; t is loaded as two words
   so Watcom needs no SI. */
#include "ghidra.h"
#include "regmirror.h"
/* Object record g_908e + SI*0x37 into ES:BX the way the original does it (mov ax,si; mov dx,0x37;
   imul dx; DX = DGROUP; les bx,[908e]; add bx,ax), and the stores on it; SI holds the object id
   as in the original, and Watcom never needs SI/DI/CX here (the callees' int 66h sees them). */
#define OBSI 0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x8c 0xda 0xc4 0x1e 0x8e 0x90 0x01 0xc3
void st0(u16 v);
#pragma aux st0 = 0x50 OBSI 0x58 0x26 0x89 0x07 parm [ax] modify exact [ax dx es bx];
void st2_899d(void);
#pragma aux st2_899d = OBSI 0xa1 0x9d 0x89 0x26 0x89 0x47 0x02 modify exact [ax dx es bx];
void st4_from0(void);
#pragma aux st4_from0 = OBSI 0x26 0x8b 0x07 0x26 0x89 0x47 0x04 modify exact [ax dx es bx];
void st6_899d(void);
#pragma aux st6_899d = OBSI 0xa1 0x9d 0x89 0x26 0x89 0x47 0x06 modify exact [ax dx es bx];
void and33_fd(void);
#pragma aux and33_fd = OBSI 0x26 0x80 0x67 0x33 0xfd modify exact [ax dx es bx];
void or33_02(void);
#pragma aux or33_02 = OBSI 0x26 0x80 0x4f 0x33 0x02 modify exact [ax dx es bx];
void and33_fa(void);
#pragma aux and33_fa = OBSI 0x26 0x80 0x67 0x33 0xfa modify exact [ax dx es bx];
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
void FN x_52b3_16a2(volatile u8 k)
{
  u8 tmp[6];
  u8 FAR * volatile t;
  char buf[0xc8];
  rm_save_si();
  rm_set_si(ID);
  ((volatile u16 *)&t)[0] = *(u16 FAR*)((u8 FAR*)s_0726 + (u16)k * 0x34 + 0x1d);
  ((volatile u16 *)&t)[1] = *(u16 FAR*)((u8 FAR*)s_0726 + (u16)k * 0x34 + 0x1f);
  st0(f_136f_0066(g_899f, g_899d));
  st2_899d();
  st4_from0();
  st6_899d();
  or33_02();
  and33_fa();
  f_1315_007a(rm_get_si(), 0, 0, (void FAR*)tmp);
  f_52b3_24c2(f_1337_007a((char FAR*)buf, (char FAR*)g_6406, f_1322_0025(*(u32 FAR*)(t + 0x24)), f_1379_0043(g_899f), g_899d));
  f_52b3_06cd((u8 FAR*)s_0726 + (u16)k * 0x34, 0, 0);
  rm_rest_si();
}
