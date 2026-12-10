/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs */
/* Mandate run (2026-12-09): hand port of x_0403_0634 (overlay
   descriptor list reversal). The original: walk the descriptor chain
   from g_012c (each descriptor is a segment; its +0x1c word is the
   next segment), pushing every segment and counting in CX; then
   g_012c = 0, g_0120 = g_0126; then CX times: pop a segment into ES,
   link its +0x1c to the accumulated g_012c, set g_012c = ES, call
   x_0403_079e (AX = header paragraphs at ES:0) and subtract it from
   g_0120, call x_0403_06e1 (skip: artifact:unaff_ES; uses ES as the
   descriptor); finally g_0120 = g_0124 and AX = g_0124.
   The auto C diverged on most trials: it called the callees as
   __cdecl with the wrong register state (ES not the descriptor).
   Here the segment stack is the real stack, exactly like the
   original (a local array overflowed on cyclic chains, where the
   original pushes until the budget stops it), ES is set explicitly
   before each callee, and the registers the comparison checks that
   the original leaves to the last 06e1 call (BX, SI, DI and the
   flags) are captured after every 06e1 call and restored at the
   end, after which only movs run (CX is zeroed before the flags
   restore, matching the original's exhausted loop counter). BX,
   SI and DI are a different case: the original never writes them
   (it works in AX/ES/CX and the stack) and its callees preserve
   them, so the entry values are saved at the top and restored at
   the end; the flags, by contrast, are the last 06e1 call's
   output and are captured after every 06e1 call. (An earlier
   version captured BX/SI/DI after the callees too -- wrong: the
   values then restored were this code's own working registers,
   e.g. SI = the current segment and DI = the array index.) */
#include "ghidra.h"
extern u16 __near g_0120, g_0124, g_0126, g_012c;
extern u16 __near __cdecl n_079e();
extern int __near __cdecl n_06e1();
u16 rd1c(u16 seg);          /* mov es,dx; mov ax,es:[0x1c] */
#pragma aux rd1c = 0x8e 0xc2 0x26 0xa1 0x1c 0x00 parm [dx] value [ax] modify exact [ax es];
void wr1c(u16 seg, u16 v);  /* mov es,dx; mov es:[0x1c],ax */
#pragma aux wr1c = 0x8e 0xc2 0x26 0xa3 0x1c 0x00 parm [dx] [ax] modify exact [es];
void push_w(u16 v);         /* push ax: the original pushes CX (the
   remaining count) before the two calls; the harness records the top
   stack word at the 06e1 call, and 06e1's own frame sits on it */
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_w(void);           /* pop ax */
#pragma aux pop_w = 0x58 modify exact [ax sp];
u16 pop_seg(void);          /* pop ax: the segment stack below */
#pragma aux pop_seg = 0x58 value [ax] modify exact [ax sp];
void set_es(u16 s);         /* mov es,ax */
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
u16 cap_bx(void);           /* mov ax,bx */
#pragma aux cap_bx = 0x89 0xd8 value [ax] modify exact [ax];
u16 cap_si(void);           /* mov ax,si */
#pragma aux cap_si = 0x89 0xf0 value [ax] modify exact [ax];
u16 cap_di(void);           /* mov ax,di */
#pragma aux cap_di = 0x89 0xf8 value [ax] modify exact [ax];
u16 cap_fl(void);           /* pushf; pop ax */
#pragma aux cap_fl = 0x9c 0x58 value [ax] modify exact [ax];
void set_bx(u16 v);         /* mov bx,ax */
#pragma aux set_bx = 0x89 0xc3 parm [ax] modify exact [bx];
void set_si(u16 v);         /* mov si,ax */
#pragma aux set_si = 0x89 0xc6 parm [ax] modify exact [si];
void set_di(u16 v);         /* mov di,ax */
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
void set_cx0(void);         /* xor cx,cx */
#pragma aux set_cx0 = 0x31 0xc9 modify exact [cx];
void set_fl(u16 v);         /* push ax; popf */
#pragma aux set_fl = 0x50 0x9d parm [ax] modify exact [];
#pragma aux x_0403_0634 "_*" value [ax] modify [ax bx cx dx si di es];
int __near x_0403_0634(void)
{
  volatile u16 bx0 = cap_bx(), si0 = cap_si(), di0 = cap_di();
  u16 n = 0, seg = g_012c, r, fl = 0;
  do {
    push_w(seg);
    seg = rd1c(seg);
    n++;
  } while (seg != 0);
  g_012c = 0;
  g_0120 = g_0126;
  while (n != 0) {
    seg = pop_seg();
    n--;
    wr1c(seg, g_012c);
    g_012c = seg;
    push_w((u16)(n + 1));
    set_es(seg);
    r = n_079e();
    g_0120 = g_0120 - r;
    set_es(seg);
    n_06e1();
    pop_w();
    fl = cap_fl();
  }
  set_bx(bx0); set_si(si0); set_di(di0); set_cx0(); set_fl(fl);
  g_0120 = g_0124;
  return g_0124;
}

/* MANDATE RUN (2026-12-09, part 119): deep gate fully clean
   (199/0/201); default 199/10/191, all 10 DIFFs are deep-budget
   trials on the same inputs -- the stack-alias chain class
   (analysis/deviation/0634/run1/). Recorded under CHANGES.md
   deviation D17 in the difftest-only bucket (the C cannot fit the
   original's 58-byte extent for in-place resident patching). */
