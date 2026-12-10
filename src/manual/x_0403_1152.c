/* sks: ret=void near=0 args=--cmp-dxcf --cmp-regs */
/* Mandate run (2026-12-10): hand port of x_0403_1152 (VROOMM overlay
   manager housekeeping). Taken instruction by instruction from the
   original: push bp; mov bp,sp; push ds; mov ds, cs:[2] (the manager
   data segment, s_125d relocated); then
     if byte [0x42] != 0:
       if word [0x47] != 0: call far [0x43] with AH=0x0d, DX=[0x47],
          then again with AH=0x0a (AL is the entry AL at the first
          call and the first callee's leftover at the second);
       else: ES=0; if word es:[0x66] == 0x2272, copy the words at
          [0x2f]/[0x31] (read under DS=0x2272) to es:[0x64]/es:[0x66]
          and clear byte [0x42] (under the manager DS again);
     pop ds; pop bp; retf.
   Watcom forbids DS in an aux modify list, so every helper that
   needs the manager DS switches it internally (push ds; mov ds,
   cs:[2]; ...; pop ds -- cs:[2] holds the same relocated word in
   the harness scratch window), which also reproduces the original's
   stack depth at the manager calls. call_mgr_d/call_mgr_a reproduce
   mov ah / mov dx,[0x47] / call far [0x43] byte for byte; entry AX
   is stack-saved across the condition reads and restored before the
   branch bodies so AL at the first manager call is the entry AL,
   exactly as in the original (which never writes AX before the
   calls). */
#include "ghidra.h"

void push_ax(void);    /* push ax */
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);     /* pop ax */
#pragma aux pop_ax = 0x58 modify exact [ax sp];
u16 rd_b42(void);      /* push ds; mov ds,cs:[2]; mov al,[0x42]; mov ah,0; pop ds */
#pragma aux rd_b42 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xa0 0x42 0x00 0xb4 0x00 0x1f value [ax] modify exact [ax];
u16 rd_w47(void);      /* push ds; mov ds,cs:[2]; mov ax,[0x47]; pop ds */
#pragma aux rd_w47 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xa1 0x47 0x00 0x1f value [ax] modify exact [ax];
void call_mgr_d(void); /* push ds; mov ds,cs:[2]; mov ah,0x0d; mov dx,[0x47]; call far [0x43]; pop ds */
#pragma aux call_mgr_d = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xb4 0x0d 0x8b 0x16 0x47 0x00 0xff 0x1e 0x43 0x00 0x1f modify exact [ax bx cx dx si di es];
void call_mgr_a(void); /* push ds; mov ds,cs:[2]; mov ah,0x0a; mov dx,[0x47]; call far [0x43]; pop ds */
#pragma aux call_mgr_a = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xb4 0x0a 0x8b 0x16 0x47 0x00 0xff 0x1e 0x43 0x00 0x1f modify exact [ax bx cx dx si di es];
u16 rd_es66(void);     /* xor ax,ax; mov es,ax; mov ax, es:[0x66] */
#pragma aux rd_es66 = 0x33 0xc0 0x8e 0xc0 0x26 0xa1 0x66 0x00 value [ax] modify exact [ax es];
void copy_vec(void);   /* push ds; mov ds,ax; mov ax,[0x2f]; mov es:[0x64],ax; mov ax,[0x31]; mov es:[0x66],ax; pop ds */
#pragma aux copy_vec = 0x1e 0x8e 0xd8 0xa1 0x2f 0x00 0x26 0xa3 0x64 0x00 0xa1 0x31 0x00 0x26 0xa3 0x66 0x00 0x1f parm [ax] modify exact [ax];
void wr_b42_0(void);   /* push ds; mov ds,cs:[2]; mov byte ptr [0x42],0; pop ds */
#pragma aux wr_b42_0 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xc6 0x06 0x42 0x00 0x00 0x1f modify exact [];
#pragma aux x_0403_1152 "_*" modify [ax bx cx dx si di es];
void FN x_0403_1152(void)
{
  push_ax();
  if (rd_b42() != 0) {
    if (rd_w47() != 0) {
      pop_ax();
      call_mgr_d();
      call_mgr_a();
    } else {
      pop_ax();
      if (rd_es66() == 0x2272) {
        copy_vec();
        wr_b42_0();
      }
    }
  } else {
    pop_ax();
  }
}
