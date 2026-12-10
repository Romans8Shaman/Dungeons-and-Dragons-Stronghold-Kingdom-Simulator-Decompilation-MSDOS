/* PARKED (2026-12-08 continuation, part 65): the port below passes
   a 16-trial smoke (12 OK / 0 DIFF / 4 budget) after two fixes
   (rec[+0x1b] == 0 ends the function, 006e jmp to the epilogue -
   it is not a skip; and the regmirror volatile recipe - the
   parameter words must be re-read through volatile casts or
   Watcom caches TSEG in SI and rm_set_si destroys it). Full
   screens: default 260 OK / 3 DIFF / 137 budget, cov 98.6; deep
   246 OK / 1 DIFF / 153 budget, cov 98.3. All four DIFFs are
   mocked/wild trials of the pointer-alias family, not traced
   port divergences: trial 50 (mock) original dies with an
   invalid instruction at 4247:02c0 after 23 identical trace
   events while the candidate runs on (the mocked f_12d3_0039
   returns random node pointers; the node writes through them
   corrupt one side's execution), trial 106 (mock) is the mirror
   image (candidate dies at 83f0:1930, original runs 5759 trace
   events), trial 210 (mock) finishes with identical traces and
   registers but 2 memory bytes different (phys 0x25e5b, 0x37307 -
   second-order reads of alias-written bytes; not proven either
   way), and the deep DIFF (trial with args [58, 29, 3674, 34816,
   128]) diverges inside the real f_12ce_0020 under deep
   randomisation (5325 vs 201 trace events). Per the strict
   rule (park on first deep failure) and the 0-DIFF default bar,
   NOT counted. Retry only with a genuinely new idea for the
   mocked-pointer alias class in the default run. */
/* sks: ret=dxax near=0 */
/* Manual port (2026-12-08 continuation) of x_3247_0000 (3247:0000),
   the node-list builder. Args: SRC far pointer [bp+6] (byte
   array), TBL far pointer [bp+0xa] (records, stride 0x1e), count
   n [bp+0xe]. Returns DX:AX = the array pointer ARR.
   ARR comes from the DG pool: if (u16)g_9088 >= 0x4f the error
   function f_12ce_0020(0x36) runs and ARR stays whatever the
   frame slots hold (the original reads them uninitialised; the
   slots below are likewise never written on that path); else
   ARR = f_12a6_0025(g_908c : g_908a + g_9088*0xb0) and g_9088++.
   ARR is then zero-filled by f_0000_2642(ARR, 0xb0, 0) (the
   segment-1000 RTL entry, called through its resident alias as
   in x_3247_2301).
   For each record rec = TBL + SI*0x1e (SI in the register
   mirror) until the first with rec byte[+0x1b] == 0, which ends
   the whole function (006e jmp to the epilogue): v = rec byte[0];
   slotA = ARR + v*4 receives the record pointer, slotB = slotA +
   0x58 receives the node chain. f2/f4/f6/f8 = rec words
   [+1]/[+3]/[+5]/[+7]; dc = f8 - f4 (error 0x33 if negative).
   The inner loop runs rec[+0x1b] times: node =
   f_12d3_0039(SRC, f2, f4, f6, f8, 0x15) (DX:AX); node[+6] = 2,
   node words [+7]/[+9] = rec words [+0xb]/[+0xd]; *slotB = node,
   then slotB = node + 1 (as a far pointer: seg = node seg, off =
   node off + 1). If rec[+0x1c] & 1, with wid = f8*0x140 + 0x140:
   on the first node, scan SRC[t18 + wid] for two 0xfe bytes
   starting at t18 = f2 (error 9 whenever t18 passes f6 + wid),
   recording t14 (first) and t16 (second), and set OUT = node+5;
   on later nodes, scan (pre-incrementing t18) for the next 0xfe,
   set node byte[+5] = (u8)(t16 - t18) and t16 = t18. If the bit
   is clear, node byte[+5] = rec byte[+0xf]. Then node[0] = 4,
   node words [+3] = [+1] = 0; f4 += rec[+0xa], f8 += rec[+0xa];
   if (u16)f8 >= 0xc8: f4 = the s32 idiv remainder of rec word[+3]
   by rec byte[+0xa] (a real idiv, so a zero divisor faults as in
   the original), f8 = f4 + dc; then f2, f6, t14, t16 all +=
   rec byte[+9]. After the inner loop, if OUT is nonzero,
   *OUT = (u8)(t16 - t14). Frame is the original's sub sp,0x26
   as one array, W(K) = word at [bp-K]; SI/DI are the mirror. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_9088;
extern u16 FAR g_908a;
extern u16 FAR g_908c;
extern s32 FN f_0000_2642();
extern s32 FN f_12a6_0025();
extern int FN f_12ce_0020();
extern s32 FN f_12d3_0039();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];
void st8(u16 seg, u16 off, u8 v);
#pragma aux st8 = "mov es,ax" "mov bx,dx" "mov byte ptr es:[bx],cl" parm [ax] [dx] [cx] modify exact [es bx];
void st16(u16 seg, u16 off, u16 v);
#pragma aux st16 = "mov es,ax" "mov bx,dx" "mov word ptr es:[bx],cx" parm [ax] [dx] [cx] modify exact [es bx];
s16 s32rem(s32 v, s16 d);
#pragma aux s32rem = "idiv bx" parm [dx ax] [bx] value [dx] modify exact [ax bx];

#define W(K) F[(0x26-(K))/2]
#define f2 W(0x02)
#define f4 W(0x04)
#define f6 W(0x06)
#define f8 W(0x08)
#define wid W(0x0a)
#define dc W(0x0c)
#define outseg W(0x0e)
#define outoff W(0x10)
#define cnt12 W(0x12)
#define t14 W(0x14)
#define t16 W(0x16)
#define t18 W(0x18)
#define vv W(0x1a)
#define nodeseg W(0x1c)
#define nodeoff W(0x1e)
#define slotBseg W(0x20)
#define slotBoff W(0x22)
#define arrseg W(0x24)
#define arroff W(0x26)
#define TSEG (*((volatile u16 *)&tbl + 1))
#define TOFF0 (*(volatile u16 *)&tbl)
#define RB(k) ld8(TSEG, (u16)(TOFF0 + (u16)(rm_get_si() * 0x1e) + (k)))
#define RW(k) ld16(TSEG, (u16)(TOFF0 + (u16)(rm_get_si() * 0x1e) + (k)))
#define SSEG (*((volatile u16 *)&src + 1))
#define SOFF0 (*(volatile u16 *)&src)
#define SB(k) ld8(SSEG, (u16)(SOFF0 + (k)))

#define PV (*(volatile s32 *)&F[6])
s32 FN x_3247_0000(u8 FAR * volatile src, u8 FAR * volatile tbl, volatile u16 n)
{
  volatile u16 F[0x13];

  rm_save_sidi();
  if ((u16)g_9088 >= 0x4f) {
    f_12ce_0020(0x36);
  } else {
    PV = (s32)(((u32)g_908c << 16) | (u16)(g_908a + g_9088 * 0xb0));
    g_9088 = (u16)(g_9088 + 1);
    PV = f_12a6_0025((u8 FAR *)PV);
    arrseg = W(0x18);
    arroff = W(0x1a);
  }
  f_0000_2642(MK_FP(arrseg, arroff), 0xb0, 0);
  rm_set_si(0);
  while ((u16)rm_get_si() < n) {
    if (RB(0x1b) == 0) break;
    {
      vv = RB(0);
      st16(arrseg, (u16)(arroff + vv * 4), (u16)(TOFF0 + (u16)(rm_get_si() * 0x1e)));
      st16(arrseg, (u16)(arroff + vv * 4 + 2), TSEG);
      slotBseg = arrseg;
      slotBoff = (u16)(arroff + vv * 4 + 0x58);
      f2 = RW(1);
      f4 = RW(3);
      f6 = RW(5);
      f8 = RW(7);
      dc = (u16)((s16)f8 - (s16)f4);
      if ((s16)dc < 0) f_12ce_0020(0x33);
      outseg = 0;
      outoff = 0;
      cnt12 = 0;
      while ((u16)cnt12 < RB(0x1b)) {
        PV = f_12d3_0039(src, (s16)f2, (s16)f4, (s16)f6, (s16)f8, 0x15);
        nodeseg = W(0x18);
        nodeoff = W(0x1a);
        st8(nodeseg, nodeoff + 6, 2);
        st16(nodeseg, nodeoff + 7, RW(0xb));
        st16(nodeseg, nodeoff + 9, RW(0xd));
        st16(slotBseg, slotBoff, nodeoff);
        st16(slotBseg, (u16)(slotBoff + 2), nodeseg);
        slotBseg = nodeseg;
        slotBoff = (u16)(nodeoff + 1);
        if (RB(0x1c) & 1) {
          wid = (u16)((s16)f8 * 0x140 + 0x140);
          if (cnt12 == 0) {
            rm_set_di(0);
            t18 = f2;
            for (;;) {
              if ((u16)((s16)f6 + (s16)wid) < (u16)t18) f_12ce_0020(9);
              if (SB((u16)(t18 + wid)) == 0xfe) {
                if (rm_get_di() == 0) t14 = t18; else t16 = t18;
                rm_set_di(rm_get_di() + 1);
              }
              t18++;
              if (rm_get_di() >= 2) break;
            }
            outseg = nodeseg;
            outoff = (u16)(nodeoff + 5);
          } else {
            rm_set_di(0);
            t18 = f2;
            for (;;) {
              if ((u16)((s16)f6 + (s16)wid) < (u16)t18) f_12ce_0020(9);
              t18++;
              if (SB((u16)(t18 + wid)) == 0xfe) break;
            }
            st8(nodeseg, nodeoff + 5, (u8)((u8)t16 - (u8)t18));
            t16 = t18;
          }
        } else {
          st8(nodeseg, nodeoff + 5, RB(0xf));
        }
        st8(nodeseg, nodeoff, 4);
        st16(nodeseg, (u16)(nodeoff + 3), 0);
        st16(nodeseg, (u16)(nodeoff + 1), 0);
        f4 = (u16)(f4 + RB(0xa));
        f8 = (u16)(f8 + RB(0xa));
        if ((u16)f8 >= 0xc8) {
          f4 = (u16)s32rem((s32)(s16)RW(3), (s16)RB(0xa));
          f8 = (u16)((s16)f4 + (s16)dc);
        }
        f2 = (u16)(f2 + RB(9));
        f6 = (u16)(f6 + RB(9));
        t14 = (u16)(t14 + RB(9));
        t16 = (u16)(t16 + RB(9));
        cnt12++;
      }
      if ((outseg | outoff) != 0) {
        st8(outseg, outoff, (u8)((u8)t16 - (u8)t14));
      }
    }
    rm_set_si(rm_get_si() + 1);
  }
  rm_rest_sidi();
  return (s32)(((u32)arrseg << 16) | arroff);
}

/* MANDATE RUN (2026-12-09, part 112): gates reproduced exactly (default
   260/3/137, deep 246/1/153). All 4 DIFF trials traced: the default
   DIFFs split at trace event 3, immediately after the mocked
   f_12d3_0039 returns a random node pointer and the function writes
   through it; the deep DIFF differs at event 0 in the harness-planted
   entry AX (analysis/deviation/32470000/run1/). Promoted under
   CHANGES.md deviation D12 into the FUNCTIONAL count only. */
