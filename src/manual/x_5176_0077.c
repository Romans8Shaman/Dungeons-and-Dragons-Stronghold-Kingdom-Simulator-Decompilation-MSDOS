/* sks: ret=al near=0 */
/* r16x: open with f_5176_003b(name) (returns a handle, < 0 on failure); on success close it
   again (f_0000_2225 = RTL close) and return 1, else 0: an "exists" check. The DOS call in close sees
   the caller's registers: AX = SI = handle, CX = the name's segment word (popped by "pop cx");
   BX/DX/DI are left as f_5176_003b returned them. */
#include "ghidra.h"
extern u32 FN f_5176_003b();  /* AX = handle; DX kept for close */
extern void FN f_0000_2225(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void regs4(u16 a, u16 s, u16 c, u16 d);
#pragma aux regs4 = parm [ax] [si] [cx] [dx] modify exact [];
u8 FN x_5176_0077(char FAR *name)
{
  u32 r = f_5176_003b(name);
  int h = (int)r;
  if (h < 0) return 0;
  push_w((u16)h);
  regs4((u16)h, (u16)h, (u16)((u32)name >> 16), (u16)(r >> 16));
  f_0000_2225();
  pop_2();
  return 1;
}
