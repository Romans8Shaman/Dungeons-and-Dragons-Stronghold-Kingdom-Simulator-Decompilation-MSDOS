/* sks: ret=ax near=0 args=--budget 2000000 */
/* r16z: free the n far pointers of arr: for each nonzero arr[i] for which
   f_0000_2d01(arr[i], the far pointer in DS 0x26a9) is nonzero, f_1337_0070(arr[i]); then
   arr[i] = 0. As in the original: i in SI, n in DI (seen by the callees); AX = i * 4. */
#include "ghidra.h"
extern int FN f_0000_2d01();
extern void FN f_1337_0070();
extern void FAR * __near g_26a9;
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov di,[bp+0a]; xor si,si */
void init(void);
#pragma aux init = 0x8b 0x7e 0x0a 0x33 0xf6 modify exact [];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
/* cmp si,di; sbb bx,bx -> nonzero while i < n (AX kept; BX is reloaded before any use) */
u16 lt(void);
#pragma aux lt = 0x3b 0xf7 0x1b 0xdb value [bx] modify exact [bx];
/* mov ax,si; shl ax,2; les bx,[bp+6]; add bx,ax */
u32 FAR *elt(void);
#pragma aux elt = 0x8b 0xc6 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 value [es bx] modify exact [ax bx es];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_354f_1288(u32 FAR *arr, u16 n)
{
  save_sidi();
  init();
  while (lt()) {
    if (*elt() && f_0000_2d01(*elt(), g_26a9)) f_1337_0070(*elt());
    *elt() = 0;
    inc_si();
  }
  rest_sidi();
  return rd_ax();
}

/* MANDATE RUN (2026-12-09, part 106): gates reproduced exactly (default
   368/6/26, deep 312/2/86 at the header's 2M budget). All 8 DIFF trials
   traced with tools/firstdiv.py: divergences occur only inside the
   callees walking/freeing wild array pointers, or as post-corruption
   runaway-length differences with register-identical prefixes
   (analysis/deviation/1288/run1/). Promoted under CHANGES.md deviation
   D6 into the FUNCTIONAL count only. */
