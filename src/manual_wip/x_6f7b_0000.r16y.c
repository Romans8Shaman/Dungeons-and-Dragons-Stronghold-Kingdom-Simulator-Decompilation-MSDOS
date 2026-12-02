/* sks: ret=dxax near=0 */
/* r16t/r16y: fills the 34-entry DGROUP far-pointer table at 0x9390. With flag set, entry i =
   f_134c_003e(name[i], 0), where name[] is a local copy (RTL f_0000_094f, CX = 0x88) of the 34 far
   pointers at DS:0x822c; else entry i = f_13ed_0020(). DX:AX is the last callee result.
   r16y: the callees' DOS calls see the caller's registers, so they are reproduced:
   - name[] sits at bp-0x8a as in the original; DI is not used; SI is reloaded from its saved
     entry value (bp-2) before each call (the frame is 2 bytes deeper than the original's: i);
   - the copy's 8 argument bytes stay on the stack, as in the original (it does not pop them);
   - before f_134c_003e: AX = BX = &name[i], DX = &name[0] (SS offsets); before f_13ed_0020:
     AX/DX = previous result (read back from the table), BX = previous i*4; CX/ES = DGROUP after the
     first entry. For the first entry they are what the copy (retf 8) leaves: CX = 0, ES = SS,
     AX = &name[0], BX/DX = the caller's (the copy keeps them, so they are not touched before it). */
#include "ghidra.h"
extern u32 FN f_134c_003e(void);
extern u32 FN f_13ed_0020(void);
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_6(void);
#pragma aux pop_6 = 0x83 0xc4 0x06 modify exact [sp];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void si_entry(void);
#pragma aux si_entry = 0x8b 0x76 0xfe modify exact [si];   /* mov si,[bp-2]: the saved entry SI */
void set_es_ss(void);
#pragma aux set_es_ss = 0x16 0x07 modify exact [es];
void set_ax(u16 a);
#pragma aux set_ax = parm [ax] modify exact [];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
void set_es(u16 v);
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void regs4(u16 a, u16 b, u16 c, u16 d);
#pragma aux regs4 = parm [ax] [bx] [cx] [dx] modify exact [];
u16 get_ax(void);
#pragma aux get_ax = value [ax] modify exact [];
u16 get_bx(void);
#pragma aux get_bx = 0x89 0xd8 value [ax] modify exact [ax];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
u16 get_es(void);
#pragma aux get_es = 0x8c 0xc0 value [ax] modify exact [ax];
struct fr6f { u8 i; u8 pad; u16 name[0x44]; };   /* name at bp-0x8a; saved SI at bp-2 */
#define TW(o) (*(u16 FAR*)MK_DG((u16)(0x9390 + (o))))
#define NW(o) (*(u16 FAR*)MK_FP(get_ss(), (u16)(void __near*)f.name + (o)))
u32 FN x_6f7b_0000(int flag)
{
  volatile struct fr6f f;
  push_w(get_ss()); push_w((u16)(void __near*)f.name);
  push_w(DGSEG); push_w(0x822c);
  set_cx(0x88);
  f_0000_094f();
  f.i = 0;
  if ((u8)flag == 0) {
    u32 r0;
    set_es_ss();
    set_ax((u16)(void __near*)f.name);
    r0 = f_13ed_0020();
    TW(0) = (u16)r0; TW(2) = (u16)(r0 >> 16);
    f.i = 1;
  }
  for (; f.i < 0x22; f.i++) {
    u32 r;
    if ((u8)flag) {
      push_w(0); push_w(NW(f.i * 4 + 2)); push_w(NW(f.i * 4));
      if (f.i == 0) set_es_ss(); else set_es(DGSEG);
      regs4((u16)(void __near*)f.name + f.i * 4, (u16)(void __near*)f.name + f.i * 4,
            f.i ? DGSEG : 0, (u16)(void __near*)f.name);
      si_entry();
      r = f_134c_003e();
      pop_6();
    } else {
      set_es(DGSEG);
      regs4(TW(f.i * 4 - 4), (u16)f.i * 4 - 4, DGSEG, TW(f.i * 4 - 2));
      si_entry();
      r = f_13ed_0020();
    }
    TW(f.i * 4) = (u16)r; TW(f.i * 4 + 2) = (u16)(r >> 16);
  }
  return ((u32)TW(0x86) << 16) | TW(0x84);
}
