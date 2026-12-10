/* sks: ret=ax near=0 */
/* r15 hand draft, register-mirrored (mandate part 137). The C
   logic was already faithful. The deep DIFFs were the
   register-leftover class, wider than SI/DI: the original reaches
   its three f_1337_005c calls with the accumulated leftovers of the
   preceding loops (AX = DGROUP-high | g_90e6 after the unit scan,
   then the last search iteration's imul result or the last
   f_136f_0034 result; DX = s_117a's segment after the scan, then the
   imul high word or the callee's exit DX; BX = the last pointer
   loaded; ES = DGROUP for the first call, then the previous
   callee's exit ES), and reaches f_136f_0034 with AX = low word of
   i*0x37, DX = its high word, BX = record offset, ES = the g_908e
   segment, SI = i, DI = start. Every register is therefore carried
   in a volatile mirror variable (axc/bxc/cxc/dxc/esc/sic/dic),
   updated at exactly the points the original updates the register,
   staged arguments are pushed with aux helpers (Watcom's own pushes
   go via AX), and all registers are set immediately before each
   no-arg prototype call. The loop variable i is re-captured from SI
   after each f_136f_0034 call and the loop exit compares i against
   the live DI mirror, exactly as the original's inc si / cmp si,di
   operate on whatever the callee left. The i*0x37 product is
   carried incrementally in plo/phi so the walk costs about as many
   instructions per iteration as the original (a per-iteration
   32-bit multiply made the candidate overrun the instruction
   budget on long walks -- deep trial 1 walks 5,913 records). */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_117a[];
extern u8 FAR * FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90e6;
extern int FN f_1337_005c_na();
#pragma aux f_1337_005c_na "_f_1337_005c" modify exact [ax bx cx dx si di es];
extern int FN f_136f_0034_na();
#pragma aux f_136f_0034_na "_f_136f_0034" modify exact [ax bx cx dx si di es];
u16 rm_get_bx(void);
#pragma aux rm_get_bx = 0x8b 0xc3 value [ax] modify exact [ax];
void rm_set_bx(u16 v);
#pragma aux rm_set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
void rm_set_ax(u16 v);
#pragma aux rm_set_ax = parm [ax] modify exact [];
u16 rm_get_ax(void);
#pragma aux rm_get_ax = 0x90 value [ax] modify exact [];
u16 rm_get_cx(void);
#pragma aux rm_get_cx = 0x8b 0xc1 value [ax] modify exact [ax];
u16 rm_get_dx(void);
#pragma aux rm_get_dx = 0x8b 0xc2 value [ax] modify exact [ax];
u16 rm_get_es(void);
#pragma aux rm_get_es = 0x8c 0xc0 value [ax] modify exact [ax];
void rm_set_es(u16 v);
#pragma aux rm_set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void pushw(u16 v);
#pragma aux pushw = 0x50 parm [ax] modify exact [sp];
void push2args(u16 hi, u16 lo);
#pragma aux push2args = 0x50 0x51 parm [ax] [cx] modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];

u16 FN x_3247_2d75(void)
{
  volatile u16 best0, best1, res, roff, w0, w2;
  volatile u16 axc, bxc, cxc, dxc, esc, seg117a, dgseg0;
  volatile u8 who0, who1, k, b33;
  /* Hot walk state is kept in plain locals so Watcom can hold it in
     registers on the call-free mismatch path (the volatile version
     cost ~3x the original's instructions per record and overran the
     150k budget on long walks). The mirror variables stay volatile;
     the plain values are only consumed at call sites, where every
     register is explicitly set from the mirrors/plain values and
     every live plain value is re-captured or reloaded afterwards. */
  u16 i, start, sic, dic, g9097v;
  u8 whoc, rb, called;
  u8 FAR *u, FAR *r, FAR *basep;

  best0 = 0; best1 = 0; who0 = 0xff; who1 = 0xff;
  seg117a = (u16)((u32)(void FAR*)s_117a >> 16);
  dgseg0 = DGSEG;
  sic = rm_get_si(); dic = rm_get_di(); cxc = rm_get_cx();
  bxc = rm_get_bx();
  dxc = rm_get_dx();
  axc = (dgseg0 & 0xff00) | (u8)g_90e6;
  esc = dgseg0;
  rm_save_sidi();
  for (k = 0; k < g_90e6; k++) {
    u = ((u8 FAR* FAR*)s_117a)[k];
    if (u[0x3f] == 0 && *(u16 FAR*)(u + 0x45) > best0) { who0 = k; best0 = *(u16 FAR*)(u + 0x45); }
    u = ((u8 FAR* FAR*)s_117a)[k];
    bxc = (u16)(u32)u;
    if (u[0x3f] != 0 && *(u16 FAR*)(u + 0x45) > best1) { who1 = k; best1 = *(u16 FAR*)(u + 0x45); }
  }
  if (g_90e6 != 0) dxc = seg117a;
  if (who1 != 0xff && best1 >= 0xf) {
    pushw(g_9097);
    rm_set_es(esc); rm_set_di(dic); rm_set_si(sic); rm_set_bx(bxc);
    rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(axc);
    f_1337_005c_na();
    drop2();
    res = rm_get_ax(); esc = rm_get_es(); cxc = rm_get_cx();
    start = (u8)res; i = start; sic = start; dic = start;
    g9097v = g_9097; whoc = who1; basep = g_908e;
    r = basep + (u16)(i * 0x37);
    for (;;) {
      rb = r[0x1a];
      called = 0;
      if (rb == whoc) {
        w0 = *(u16 FAR*)r; w2 = *(u16 FAR*)(r + 2); roff = (u16)(u32)r;
        axc = (u16)((u16)(u32)r - (u16)(u32)basep);
        dxc = (u16)(((u32)i * 0x37) >> 16);
        push2args(w2, w0);
        rm_set_es((u16)((u32)r >> 16));
        rm_set_di(dic); rm_set_bx(roff); rm_set_cx(cxc);
        rm_set_dx(dxc); rm_set_si(i); rm_set_ax(axc);
        f_136f_0034_na();
        drop4();
        res = rm_get_ax(); dic = rm_get_di(); cxc = rm_get_cx();
        esc = rm_get_es(); dxc = rm_get_dx(); bxc = rm_get_bx();
        i = rm_get_si();
        axc = (u8)res; called = 1;
        if ((u8)res == 0) { rm_rest_sidi(); return i; }
        g9097v = g_9097; basep = g_908e;   /* the original re-reads [0x908e] every iteration (les bx,[0x908e]); f_136f_0034 may move the table */
        r = basep + (u16)(i * 0x37);
      }
      /* A mismatch iteration leaves the original's ES holding the
         record table's segment (its per-iteration les bx,[0x908e]);
         the candidate's own far read leaves the same value in the
         real register, but the mirror must carry it too, or the next
         call site would restore the stale captured ES instead
         (maptrace trial 23, part 151). */
      if (!called) esc = (u16)((u32)basep >> 16);
      if (++i >= g9097v) { i = 0; r = basep; }
      else r += 0x37;
      if (i == dic) break;
    }
    if (!called) {
      /* Reconstruct the last iteration's leftover registers from its
         index (the original's imul byproducts and record offset);
         computed once here instead of captured on every iteration. */
      u16 ilast = (i == 0) ? (u16)(g9097v - 1) : (u16)(i - 1);
      u16 plo_l = (u16)(ilast * 0x37);
      u8 FAR *rl = basep + plo_l;
      axc = (plo_l & 0xff00) | rl[0x1a];
      dxc = (u16)(((u32)ilast * 0x37) >> 16);
      bxc = (u16)(u32)rl;
    }
    sic = i;
  }
  if (who0 != 0xff && best0 >= 0x1e) {
    pushw(g_9097);
    rm_set_es(esc); rm_set_di(dic); rm_set_si(sic); rm_set_bx(bxc);
    rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(axc);
    f_1337_005c_na();
    drop2();
    res = rm_get_ax(); esc = rm_get_es(); cxc = rm_get_cx();
    start = (u8)res; i = start; sic = start; dic = start;
    g9097v = g_9097; whoc = who0; basep = g_908e;
    r = basep + (u16)(i * 0x37);
    for (;;) {
      rb = r[0x1a];
      called = 0;
      if (rb == whoc) {
        w0 = *(u16 FAR*)r; w2 = *(u16 FAR*)(r + 2); roff = (u16)(u32)r;
        axc = (u16)((u16)(u32)r - (u16)(u32)basep);
        dxc = (u16)(((u32)i * 0x37) >> 16);
        push2args(w2, w0);
        rm_set_es((u16)((u32)r >> 16));
        rm_set_di(dic); rm_set_bx(roff); rm_set_cx(cxc);
        rm_set_dx(dxc); rm_set_si(i); rm_set_ax(axc);
        f_136f_0034_na();
        drop4();
        res = rm_get_ax(); dic = rm_get_di(); cxc = rm_get_cx();
        esc = rm_get_es(); dxc = rm_get_dx(); bxc = rm_get_bx();
        i = rm_get_si();
        axc = (u8)res; called = 1;
        g9097v = g_9097; basep = g_908e;   /* the original re-reads [0x908e] every iteration (les bx,[0x908e]); f_136f_0034 may move the table */
        r = basep + (u16)(i * 0x37);
        if ((u8)res == 0) {
          b33 = r[0x33];   /* == (g_908e + i*0x37)[0x33] via the reloaded table pointer */
          axc = b33;
          /* the original's b33 read reloads its record pointer
             (les), so its ES is the table segment afterwards, not
             the callee's exit ES */
          esc = (u16)((u32)basep >> 16);
          if ((b33 & 3) == 0) { rm_rest_sidi(); return i; }
        }
      }
      if (!called) esc = (u16)((u32)basep >> 16);
      if (++i >= g9097v) { i = 0; r = basep; }
      else r += 0x37;
      if (i == dic) break;
    }
    if (!called) {
      u16 ilast = (i == 0) ? (u16)(g9097v - 1) : (u16)(i - 1);
      u16 plo_l = (u16)(ilast * 0x37);
      u8 FAR *rl = basep + plo_l;
      axc = (plo_l & 0xff00) | rl[0x1a];
      dxc = (u16)(((u32)ilast * 0x37) >> 16);
      bxc = (u16)(u32)rl;
    }
    sic = i;
  }
  pushw(g_9097);
  rm_set_es(esc); rm_set_di(dic); rm_set_si(sic); rm_set_bx(bxc);
  rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(axc);
  f_1337_005c_na();
  drop2();
  res = rm_get_ax();
  rm_rest_sidi();
  return (u8)res;
}
