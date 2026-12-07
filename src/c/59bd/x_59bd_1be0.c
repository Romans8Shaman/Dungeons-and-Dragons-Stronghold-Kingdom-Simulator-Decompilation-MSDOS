/* sks: ret=dxax near=0 */
/* Hand fix: replicate original register/SP state at every callee entry.
   Original frame: sub sp,2 + push si (flag byte at bp-1, n kept in SI).
   All DGROUP byte loads go through aux helpers that set ES=DS and leave
   AX zero-extended, BX/CX/DX/DI untouched, exactly as the original's
   mov ax,DGSEG / mov es,ax / mov al,es:[...] / mov ah,0 sequences.
   Segment arguments are pushed with push ds (DS==DGSEG) instead of via AX,
   so AX leftovers from the preceding code/callee survive to the next call. */
#include "ghidra.h"
extern u32 FN f_12de_0020();
extern u32 FN f_12de_0025();
extern u32 FN f_12bb_0043();
extern u32 FN f_12bb_0048();
#define B(o) (*(u8 FAR*)MK_DG(o))
u16 get_si(void);
#pragma aux get_si = value [si] modify exact [];
void set_si(u16 v);
#pragma aux set_si = parm [si] modify exact [];
void push_ds(void);
#pragma aux push_ds = 0x1e modify exact [sp];
void push_imm44a(void);
#pragma aux push_imm44a = 0x68 0x4a 0x04 modify exact [sp];
void push_imm_a000(void);
#pragma aux push_imm_a000 = 0x68 0x00 0xa0 modify exact [sp];
void push_ax(void);
#pragma aux push_ax = 0x50 modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
u16 eq_si(u16 v);
#pragma aux eq_si = 0x3b 0xc6 0xb8 0x00 0x00 0x75 0x01 0x40 parm [ax] value [ax] modify exact [ax];
u16 load78e1(void);
#pragma aux load78e1 = 0x1e 0x07 0x26 0xa0 0xe1 0x78 0xb4 0x00 value [ax] modify exact [ax es];
u16 load8980(void);
#pragma aux load8980 = 0x1e 0x07 0x26 0xa0 0x80 0x89 0xb4 0x00 value [ax] modify exact [ax es];
u16 load_saved(u16 idx);
#pragma aux load_saved = 0x8c 0xda 0x8b 0xd8 0x8e 0xc2 0x26 0x8a 0x87 0x82 0x90 0xb4 0x00 parm [ax] value [ax] modify exact [ax bx dx es];
struct fr1b { u8 pad; u8 flag; };
u32 FN x_59bd_1be0(u16 n)
{
  volatile struct fr1b f;
  set_si(n);
  if (load78e1() == 0) {
    push_ds();
    push_imm44a();
    f_12de_0020();
    drop4();
    f.flag = 1;
  } else f.flag = 0;
  *(u16 FAR*)MK_DG(0x430) = 0xa000;
  if (eq_si(load8980())) {
    push_imm_a000();
    load_saved(load8980());
    push_ax();
    f_12bb_0043();
    drop4();
  } else {
    load8980();   /* eq_si clobbered AX: restore zero-extended 0x8980 byte for f_12bb_0048 */
  }
  if (!f.flag) return f_12bb_0048(get_si(), 0xa000);
  f_12bb_0048(get_si(), 0xa000);
  push_ds();
  push_imm44a();
  return f_12de_0025();
}
