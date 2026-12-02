/* sks: ret=dxax near=0 */
/* r16y: run f_39f8_01da on the data file: use the open handle in the s_0ef4 word at 0x2420 when
   it is >= 0, else open the file named by the s_0ef4 far pointer at 0 (f_1337_0066); seek it to the
   32-bit position at byte 1 of the DGROUP far pointer 0x90b0 (f_0000_0c57, from the start); call
   f_39f8_01da(h); close the handle again if it was opened here; return f_39f8_01da's AL.
   The address is taken, so DX:AX is reproduced (AH = high byte of s_0ef4's segment, or close's AH;
   DX = the last callee's). The DOS calls in the callees see the caller's registers, so the code is
   arranged to leave them as the original does: SI = h, DI untouched, BX/CX/DX only changed by the
   callees, AX/ES pinned where the original loads them; the frame is 2 bytes (opened flag, AL). */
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
void set_es(u16 v);
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void pin_as(u16 a, u16 s);
#pragma aux pin_as = parm [ax] [si] modify exact [];
u16 get_si_(void);
#pragma aux get_si_ = 0x89 0xf0 value [ax] modify exact [ax];
void push_seekpos(void);   /* push 0; les bx,[0x90b0]; push es:[bx+3]; push es:[bx+1] (DS = DGROUP) */
#pragma aux push_seekpos = 0x6a 0x00 0xc4 0x1e 0xb0 0x90 0x26 0xff 0x77 0x03 0x26 0xff 0x77 0x01 modify exact [bx es sp];
void si_from_slot(void);   /* mov si, es:[0x2420] */
#pragma aux si_from_slot = 0x26 0x8b 0x36 0x20 0x24 modify exact [si];
void si_from_ax(void);
#pragma aux si_from_ax = 0x89 0xc6 modify exact [si];
void set_ax(u16 a);
#pragma aux set_ax = parm [ax] modify exact [];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
struct fr39 { u8 opened; u8 res; };
u32 FN x_39f8_0863(void)
{
  volatile struct fr39 f;
  u32 r;
  f.opened = (int)T(0x2420) < 0;
  if (!f.opened) {
    set_es(SEG0EF4);
    si_from_slot();
    push_seekpos();
    set_ax(SEG0EF4);
  } else {
    push_w(T(2)); push_w(T(0));
    set_es(SEG0EF4);
    set_ax(SEG0EF4);
    f_1337_0066();
    si_from_ax();
    pop_4();
    push_seekpos();
    set_ax(get_si_());
  }
  push_si();
  f_0000_0c57();
  pop_8();
  push_si();
  r = f_39f8_01da();
  pop_2();
  if (!f.opened) return (r & 0xffff0000UL) | (SEG0EF4 & 0xff00) | (u8)r;
  f.res = (u8)r;
  push_si();
  set_es(SEG0EF4);
  set_ax(SEG0EF4);
  r = f_0000_2225();
  pop_2();
  return (r & 0xffffff00UL) | f.res;
}
