/* sks: ret=al near=0 */
/* Hand-written: text entry k (byte arg) of the far-pointer table at DGROUP 0x9390.
   p = f_1337_0020(entry) (DX:AX); n = word at entry+5; if n != 0, byte p[n-1] = 0 and
   x_77fd_0000(p) is called. AL at exit: x_77fd_0000's AL when called, else low byte of
   p's segment (original leaves AX = p segment on that path).
   Register/stack mirror: the original never touches CX/DI (they flow from the caller
   into call 1 and from call 1's leftovers into call 2), keeps n in SI, and at each call
   has exactly 10 bytes below BP before the 4 argument bytes are pushed (8 locals +
   saved SI). Deep callees leak stack addresses (lea of their locals, passed to DOS),
   so the candidate's SP at the calls must match the original's exactly: all state is
   kept in one 4-byte volatile union (k4, then p as two words; k4 is recomputed into a
   pad word after call 1), n goes in SI via regmirror, CX/DI are never named, and the set-reg helpers take the segment from DS
   (pegged to DGROUP) so no DGSEG temporary is needed. Call 1 regs: AX = BX = k*4,
   DX = ES = DGROUP, SI/CX/DI = caller's. Call 2 regs: AX = ES = p segment,
   DX = BX = p offset, SI = n, CX/DI = call 1's leftovers. Arguments are pushed by
   one-instruction pragmas in the original's order (segment word first, then offset). */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FN f_1337_0020(void);
extern u8 FN f_77fd_0000(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
/* call 1 regs: AX = BX = k4, DX = DS, ES = DX */
void set1(u16 k4);
#pragma aux set1 = 0x89 0xc3 0x8c 0xda 0x8e 0xc2 parm [ax] modify exact [bx dx es];
/* call 2 regs: AX = ES = seg, BX = DX = off */
void set2(u16 sg, u16 of);
#pragma aux set2 = 0x89 0xd3 0x8e 0xc0 parm [ax] [dx] modify exact [bx es];

u8 FN x_77fd_0083(int kk)
{
  volatile union { u16 k4; u32 vr; u16 rr[2]; } L;
  volatile u16 pad;
  u16 eoff, eseg, n;
  pad = (u16)kk;
  L.k4 = (u16)((u8)kk) << 2;
  push_w(*(u16 FAR*)MK_DG(0x9392 + L.k4));
  push_w(*(u16 FAR*)MK_DG(0x9390 + L.k4));
  set1(L.k4);
  L.vr = f_1337_0020();
  pop_4();
  pad = (u16)((u8)kk) << 2;
  eoff = *(u16 FAR*)MK_DG(0x9390 + pad);
  eseg = *(u16 FAR*)MK_DG(0x9392 + pad);
  n = *(u16 FAR*)MK_FP(eseg, (u16)(eoff + 5));
  rm_set_si(n);
  if (n == 0) return (u8)L.rr[1];
  *(u8 FAR*)MK_FP(L.rr[1], (u16)(L.rr[0] + rm_get_si() - 1)) = 0;
  push_w(L.rr[1]);
  push_w(L.rr[0]);
  set2(L.rr[1], L.rr[0]);
  {
    u8 v = f_77fd_0000();
    pop_4();
    return v;
  }
}
