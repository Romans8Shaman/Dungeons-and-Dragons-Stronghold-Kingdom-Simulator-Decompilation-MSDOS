/* sks: ret=ax near=0 */
/* Hand fix: opens slot i: f_375a_0b70(name[i]) (file open with retry) stores the handle in the
   word table at s_0ef4:2420, and clears the slot's far pointer at s_0ef4:1320. Returns i.
   The callee (and its DOS calls) observe the caller's registers: at the call the original has
   SI=i, BX=i*4, AX=ES=0x0ef4, CX/DX/DI untouched, and pushes the name far pointer from memory
   (es:[bx+2] then es:[bx]). Watcom's own call setup clobbers SI/BX, so the pushes and the
   register pinning are done in an aux byte helper and the callee is called with no C args. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0ef4[];
extern int FN f_375a_0b70();
void set_es_seg(u16 seg);
#pragma aux set_es_seg = 0x8e 0xc0 parm [ax] modify exact [es];
void push_name2(u16 i);
#pragma aux push_name2 = 0x8b 0xf0 0x8b 0xde 0xc1 0xe3 0x02 \
  0x26 0xff 0x77 0x02 0x26 0xff 0x37 parm [ax] modify exact [ax bx si sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
int FN x_375a_0000(int i)
{
  volatile int vi = i;
  volatile int h;
  rm_save_si();
  set_es_seg((u16)((u32)(void FAR*)s_0ef4 >> 16));
  push_name2((u16)vi);
  set_es_seg((u16)((u32)(void FAR*)s_0ef4 >> 16));
  h = f_375a_0b70();
  drop4();
  ((int FAR*)(s_0ef4 + 0x2420))[vi] = h;
  ((void FAR* FAR*)(s_0ef4 + 0x1320))[vi] = 0;
  rm_rest_si();
  return vi;
}
