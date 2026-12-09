/* sks: ret=dxax near=0 */
/* x_39f8_0863 true-C rewrite: run f_39f8_01da on the
   data file: use the open handle in the s_0ef4 word at
   0x2420 when it is >= 0, else open the file named by
   the s_0ef4 far pointer at 0 (f_1337_0066); seek it to
   the 32-bit position at byte 1 of the DGROUP far
   pointer 0x90b0 (f_0000_0c57, from the start); call
   f_39f8_01da(h); close the handle again if the slot
   still reads < 0; return f_39f8_01da's AL with the
   original's AH (s_0ef4's segment high byte on the
   cached path, the close call's AH on the opened path)
   and the last callee's DX. The branch logic, the
   re-read of the handle slot for the close decision
   (the hybrid cached it in a flag the original
   does not have) and the return composition are plain
   C. What stays from his hybrid: the seek-argument
   pushes (they leave DX and the caller's AX untouched,
   which a C argument list would not), the manual
   pushes around the three calls whose arguments the
   original pushes from SI, and the SI pins - the DOS
   calls in the callees see SI = h throughout. */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern int FN f_1337_0066(void);
extern void FN f_0000_0c57(void);
extern u32 FN f_39f8_01da(void);
extern u32 FN f_0000_2225(void);
#define SEG0EF4 ((u16)((u32)(void FAR*)s_0ef4 >> 16))
#define T(o) (*(u16 FAR*)(s_0ef4 + (o)))
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
void pop_8(void);
#pragma aux pop_8 = 0x83 0xc4 0x08 modify exact [sp];
void set_ax(u16 a);
#pragma aux set_ax = parm [ax] modify exact [];
u16 get_si_(void);
#pragma aux get_si_ = 0x89 0xf0 value [ax] modify exact [ax];
void push_seekpos(void);   /* push 0; les bx,[0x90b0]; push es:[bx+3]; push es:[bx+1] (DS = DGROUP) */
#pragma aux push_seekpos = 0x6a 0x00 0xc4 0x1e 0xb0 0x90 0x26 0xff 0x77 0x03 0x26 0xff 0x77 0x01 modify exact [bx es sp];
void si_from_slot(void);   /* mov si, es:[0x2420] */
#pragma aux si_from_slot = 0x26 0x8b 0x36 0x20 0x24 modify exact [si];
void si_from_ax(void);
#pragma aux si_from_ax = 0x89 0xc6 modify exact [si];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void pop_si(void);
#pragma aux pop_si = 0x5e modify exact [sp];
struct fr39 { u8 pad; u8 res; };   /* res at bp-1 */
u32 FN x_39f8_0863(void)
{
  volatile struct fr39 f;
  u32 r;
  push_si();
  if ((int)T(0x2420) < 0) {
    push_w(T(2)); push_w(T(0));
    f_1337_0066();
    si_from_ax();
    pop_4();
    push_seekpos();
    set_ax(get_si_());
  } else {
    si_from_slot();
    push_seekpos();
    set_ax(SEG0EF4);
  }
  push_si();
  f_0000_0c57();
  pop_8();
  push_si();
  r = f_39f8_01da();
  pop_2();
  f.res = (u8)r;
  if ((int)T(0x2420) >= 0) {
    pop_si();
    return (r & 0xffff0000UL) | (SEG0EF4 & 0xff00) | f.res;
  }
  push_si();
  r = f_0000_2225();
  pop_2();
  pop_si();
  return (r & 0xffffff00UL) | f.res;
}
