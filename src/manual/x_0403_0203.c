/* sks: ret=ax near=1 args=--cmp-dxcf --cmp-regs --budget 300000 */
/* Mandate run (2026-12-09): hand port of x_0403_0203 (VROOMM overlay
   locate+open), state machine taken instruction by instruction from
   the original. DS is set to the word at DGROUP:0x77 (the path-list
   segment). Each list entry is compared (5 bytes, repe cmpsb
   semantics) against the token at CS:0006; on a mismatch the entry
   is skipped (scan to its NUL; a second NUL ends the list -> stc,
   ret). On a match the remainder is copied to s_125d:0x8c, a '\\'
   is appended unless the copy ended in ':' or '\\', and
   x_0403_0260 is called (with DS and SI pushed, as the original
   does) to append the caller's filename and open the result; an
   open failure re-enters the match test with SI at the entry
   terminator, so a ';'-terminated entry falls through to the next
   entry's text while a NUL-terminated one fails (stc, ret).
   Register discipline (the --cmp-dxcf --cmp-regs convention): BX is
   never written by the original or by 0260, so the entry BX is
   restored at the exits; CX is the cmpsb leftover (compare paths)
   or the 0260 leftover (call paths, re-captured); SI/DI are
   mirrored in C variables and pinned at the exits; ES is CS
   (compare paths) or the s_125d segment (call paths); AX is the
   entry AX with AL zeroed (end-of-list), the entry AX (empty
   remainder), or the 0260 result; CF is stc on failure or the
   0260 call's own flags (captured and restored) on success. */
#include "ghidra.h"
extern char FAR s_0403[];
extern char FAR s_125d[];
extern u16 FAR g_0077;
extern int __near __cdecl n_0260();
#define FP_SEG_(p) ((u16)((u32)(void FAR*)(p)>>16))
u16 cap_ax(void);           /* mov ax,ax */
#pragma aux cap_ax = 0x89 0xc0 value [ax] modify exact [];
u16 cap_dx(void);           /* mov ax,dx */
#pragma aux cap_dx = 0x89 0xd0 value [ax] modify exact [ax];
void set_dx(u16 v);         /* mov dx,ax */
#pragma aux set_dx = 0x89 0xc2 parm [ax] modify exact [dx];
u16 cap_bx(void);           /* mov ax,bx */
#pragma aux cap_bx = 0x89 0xd8 value [ax] modify exact [ax];
u16 cap_cx(void);           /* mov ax,cx */
#pragma aux cap_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 cap_di(void);           /* mov ax,di */
#pragma aux cap_di = 0x89 0xf8 value [ax] modify exact [ax];
u16 cap_fl(void);           /* pushf; pop ax */
#pragma aux cap_fl = 0x9c 0x58 value [ax] modify exact [ax];
void set_bx(u16 v);         /* mov bx,ax */
#pragma aux set_bx = 0x89 0xc3 parm [ax] modify exact [bx];
void set_cx(u16 v);         /* mov cx,ax */
#pragma aux set_cx = 0x89 0xc1 parm [ax] modify exact [cx];
void set_si(u16 v);         /* mov si,ax */
#pragma aux set_si = 0x89 0xc6 parm [ax] modify exact [si];
void set_di(u16 v);         /* mov di,ax */
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
void set_es(u16 v);         /* mov es,ax */
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void set_fl(u16 v);         /* push ax; popf */
#pragma aux set_fl = 0x50 0x9d parm [ax] modify exact [];
void do_stc(void);          /* stc */
#pragma aux do_stc = 0xf9 modify exact [];
void push_val(u16 v);       /* push ax */
#pragma aux push_val = 0x50 parm [ax] modify exact [sp];
u16 pop_val(void);          /* pop ax */
#pragma aux pop_val = 0x58 value [ax] modify exact [ax sp];
#pragma aux x_0403_0203 "_*" value [ax] modify [ax bx cx dx si di es];
int __near x_0403_0203(void)
{
  volatile u16 ax0, bx0, dx0;
  u16 lseg;
  u16 si = 0, di = 6, cx = 0;
  u8 FAR *list, *tok, *buf;
  int eq, r;
  u8 al, ah;
  u16 fl, cx_out, di_out, ax_out;
  ax0 = cap_ax(); bx0 = cap_bx(); dx0 = cap_dx();
  lseg = g_0077;
  list = (u8 FAR *)MK_FP(lseg, 0);
  tok = (u8 FAR *)(s_0403 + 6);
  buf = (u8 FAR *)(s_125d + 0x8c);
  for (;;) {
    di = 6; cx = 5;
    do {
      eq = (list[si] == tok[di - 6]);
      si++; di++; cx--;
    } while (eq && cx != 0);
    if (!eq) {
      si--;
      do { al = list[si]; si++; } while (al != 0);
      if (list[si] != 0) continue;
      /* end of list: the original's AX here is its DS-load
         constant (0x1410, relocated) with AL zeroed by the final
         lodsb of the skip scan -- not the entry AX */
      ax_out = (u16)(FP_SEG_(&g_0077) & 0xff00);
      set_bx(bx0); set_cx(cx); set_si(si); set_di(di);
      set_dx(dx0); set_es(FP_SEG_(s_0403)); do_stc();
      return ax_out;
    }
    /* empty-remainder exit: AX = the DS-load constant, whole */
    ax_out = FP_SEG_(&g_0077);
    for (;;) {
      if (list[si] == 0) {
        if (ax_out == FP_SEG_(&g_0077)) {  /* never called 0260 */
          set_bx(bx0); set_cx(cx); set_si(si); set_di(di);
          set_dx(dx0); set_es(FP_SEG_(s_0403)); do_stc();
        } else {              /* a 0260 call failed at a NUL entry */
          set_bx(bx0); set_cx(cx); set_si(si); set_di(di);
          set_dx(0x8c); set_es(FP_SEG_(s_125d)); do_stc();
        }
        return ax_out;
      }
      di = 0x8c; al = 0;
      for (;;) {
        ah = al;
        al = list[si]; si++;
        if (al == 0) { si--; break; }
        if (al == 0x3b) break;
        buf[di++] = al;
      }
      if (ah != 0x3a && ah != 0x5c) buf[di++] = 0x5c;
      push_val(lseg); push_val(si);
      r = n_0260();
      fl = cap_fl(); di_out = cap_di(); cx_out = cap_cx();
      si = pop_val(); (void)pop_val();
      ax_out = (u16)r;
      if (!(fl & 1)) {        /* opened: CF = the call's own */
        set_bx(bx0); set_cx(cx_out); set_si(si); set_di(di_out);
        set_dx(0x8c); set_es(FP_SEG_(s_125d)); set_fl(fl);
        return ax_out;
      }
      cx = cx_out; di = di_out;
    }
  }
}
