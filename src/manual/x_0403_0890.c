/* sks: ret=void near=0 args=--cmp-dxcf --cmp-regs */
/* x_0403_0890 -- VROOMM overlay-manager internal (segment 0403).
   Far function, two stack words: a1 at [bp+6], a segment at
   [bp+8]; the result is written back into the [bp+8] slot.
   Original (0x890-0x8e7):
     push bp; mov bp,sp; push ds; mov ds, cs:[2]
     es = [bp+8]; cx = [0x110]
     if cx != es:[0] -> return (slot unchanged)
     if es:[0x10] != 0 and byte es:[0x20] != 0xcd -> slot = es:[0x10]
     else:
       slot = 0
       push si; push di; call 0x5a1 (near); pop di; pop si
       bx = [bp+6]; push es
       al = es:[0x1a] & 8; es:[0x1a] &= 0xf7; cwde
       mov ds, cs:[2]; call far [0x86]
       pop es
       slot = es:[0x10]        (re-read: 0x5a1 can change it)
     pop ds; pop bp; retf
   Port notes: as in x_0403_1152, helpers that need the manager
   DS switch it internally (Watcom forbids DS in an aux modify
   list, E1121/E1122). ES is loaded once from the argument and
   never restored, exactly like the original (final ES = the
   argument segment on every path; --cmp-regs observes it).
   The 0x5a1 near call is bracketed by the DS switch and the
   SI/DI saves, at the original's stack depth. The tail call
   sequence (flag extract, bit clear, cwde, far call [0x86])
   is one byte helper so AL flows into the call untouched. */

#include "ghidra.h"
extern int __near __cdecl n_05a1();

void push_si(void);    /* push si */
#pragma aux push_si = 0x56 modify exact [sp];
void pop_si(void);     /* pop si */
#pragma aux pop_si = 0x5e modify exact [si sp];
void push_di(void);    /* push di */
#pragma aux push_di = 0x57 modify exact [sp];
void pop_di(void);     /* pop di */
#pragma aux pop_di = 0x5f modify exact [di sp];
void push_es(void);    /* push es */
#pragma aux push_es = 0x06 modify exact [sp];
void pop_es(void);     /* pop es */
#pragma aux pop_es = 0x07 modify exact [es sp];
void ds_mgr_on(void);  /* push ds; mov ds, cs:[2] */
#pragma aux ds_mgr_on = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 modify exact [sp];
void ds_mgr_off(void); /* pop ds */
#pragma aux ds_mgr_off = 0x1f modify exact [sp];
void ld_es(u16 s);     /* mov es, ax */
#pragma aux ld_es parm [ax] = 0x8e 0xc0 modify exact [es];
u16 cmp110_es0(void);  /* push ds; mov ds,cs:[2]; mov cx,[0x110]; mov ax,cx; sub ax,es:[0]; pop ds (ax=0 iff equal; CX keeps [0x110] exactly as the original leaves it) */
#pragma aux cmp110_es0 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x8b 0x0e 0x10 0x01 0x89 0xc8 0x26 0x2b 0x06 0x00 0x00 0x1f value [ax] modify exact [ax cx];
void cmp110_f(void);   /* push ds; mov ds,cs:[2]; mov cx,[0x110]; cmp cx,es:[0]; pop ds -- refresh CF to the original's cmp before the early return (the C test on cmp110_es0's AX clears CF) */
#pragma aux cmp110_f = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x8b 0x0e 0x10 0x01 0x26 0x3b 0x0e 0x00 0x00 0x1f modify exact [cx];
u16 rd_es10(void);     /* mov ax, es:[0x10] */
#pragma aux rd_es10 = 0x26 0xa1 0x10 0x00 value [ax] modify exact [ax];
u8 rd_es20(void);      /* mov al, es:[0x20] */
#pragma aux rd_es20 = 0x26 0xa0 0x20 0x00 value [al] modify exact [ax];
void call86_tail(u16 bxv); /* mov al,es:[0x1a]; and al,8; and byte es:[0x1a],0xf7; cwde; push ds; mov ds,cs:[2]; call far [0x86]; pop ds */
#pragma aux call86_tail parm [bx] = 0x26 0xa0 0x1a 0x00 0x24 0x08 0x26 0x80 0x26 0x1a 0x00 0xf7 0x66 0x98 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xff 0x1e 0x86 0x00 0x1f modify exact [ax cx dx si di];
void wr_slot(u16 v);   /* mov [bp+8], ax -- the result slot (every register but AX is compared at return, so the slot is written through BP, never through a pointer register) */
#pragma aux wr_slot parm [ax] = 0x89 0x46 0x08 modify exact [];

void FN x_0403_0890(u16 a1, u16 aseg)
{
  /* the result goes into the aseg argument slot itself ([bp+8]),
     written via wr_slot; t is volatile so it stays in the frame
     (a register home for either would leak into the compared
     BX/CX/SI/DI at return) */
  volatile u16 t;

  ld_es(aseg);
  if (cmp110_es0() != 0) {
    cmp110_f();
    return;
  }
  t = rd_es10();
  if (t != 0) {
    if (rd_es20() != 0xcd) {
      wr_slot(t);
      return;
    }
  }
  wr_slot(0);
  push_si();
  push_di();
  ds_mgr_on();
  n_05a1();
  ds_mgr_off();
  pop_di();
  pop_si();
  push_es();
  call86_tail(a1);
  pop_es();
  wr_slot(rd_es10());
}
