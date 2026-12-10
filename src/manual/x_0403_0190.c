/* sks: ret=void near=0 args=--cmp-dxcf --cmp-regs */
/* Mandate run (2026-12-10): hand port of x_0403_0190 (VROOMM overlay
   manager: close-out / release hooks). Taken instruction by
   instruction from the original: push bp; mov bp,sp; push ds;
   mov ds, cs:[2] (the manager data segment, s_125d relocated); then
     if word [0x128] != 0: push cs; call 0x13d   (far call to the
        near callee x_0403_013d);
     push cs; call word ptr [0x84]   (far call to cs:(word at
        manager DS:0x84) -- in the file image a retf stub);
     push cs; call word ptr [0x82]   (same, word at 0x82);
     pop ds; pop bp; retf.
   No stack arguments are passed to any callee (the auto C's 0x1000
   argument is a Ghidra artifact; the original sets no argument
   registers for the [0x84]/[0x82] calls either). Watcom forbids DS
   in an aux modify list, so each call helper switches DS to the
   manager segment internally (push ds; mov ds, cs:[2]; ...; pop ds
   -- cs:[2] holds the same relocated word in the harness scratch
   window). call_84/call_82 are the original's own instruction pairs
   wrapped in the DS switch. The 0x13d far call uses the
   x_0403_01b2 idiom (push cs + bare near call to n_013d), bracketed
   by ds_mgr_on/ds_mgr_off so the callee runs under the manager DS
   and sees the original's stack depth; nothing but the call itself
   is emitted between the two helpers. Entry AX is stack-saved
   across the [0x128] test and restored before the calls, so every
   callee sees the entry registers the original presents (its cmp
   writes no register). */
#include "ghidra.h"
extern int __near __cdecl n_013d();

void push_ax(void);    /* push ax */
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);     /* pop ax */
#pragma aux pop_ax = 0x58 modify exact [ax sp];
void push_cs(void);    /* push cs */
#pragma aux push_cs = 0x0e modify exact [sp];
void ds_mgr_on(void);  /* push ds; mov ds, cs:[2] */
#pragma aux ds_mgr_on = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 modify exact [sp];
void ds_mgr_off(void); /* pop ds */
#pragma aux ds_mgr_off = 0x1f modify exact [sp];
u16 rd_w128(void);     /* push ds; mov ds,cs:[2]; mov ax,[0x128]; pop ds */
#pragma aux rd_w128 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xa1 0x28 0x01 0x1f value [ax] modify exact [ax];
void call_84(void);    /* push ds; mov ds,cs:[2]; push cs; call word ptr [0x84]; pop ds */
#pragma aux call_84 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x0e 0xff 0x16 0x84 0x00 0x1f modify exact [ax bx cx dx si di es];
void call_82(void);    /* push ds; mov ds,cs:[2]; push cs; call word ptr [0x82]; pop ds */
#pragma aux call_82 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x0e 0xff 0x16 0x82 0x00 0x1f modify exact [ax bx cx dx si di es];
#pragma aux x_0403_0190 "_*" modify [ax bx cx dx si di es];
void FN x_0403_0190(void)
{
  volatile u16 t;
  push_ax();
  t = rd_w128();
  pop_ax();
  if (t != 0) {
    ds_mgr_on();
    push_cs();
    n_013d();
    ds_mgr_off();
  }
  call_84();
  call_82();
}
