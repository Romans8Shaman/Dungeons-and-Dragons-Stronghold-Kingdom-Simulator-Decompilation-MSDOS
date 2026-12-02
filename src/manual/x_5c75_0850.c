/* sks: ret=dxax near=0 */
/* r16z: draw picture n (byte arg) into p: sets DGROUP byte 0x2f2 while busy, 0x42e = n*13 + 0x9c,
   0x42c = 11, then f_12c4_0057(p, f_1337_0020(far pointer DS:937c), 0x13f, 0xe0); then copies the far
   pointer stored at *(DGROUP 0x15b) into 0x898a/0x898c and clears 0x2f2. Address taken: the original
   ends with AX = DGROUP's segment and DX = the copied low word, reproduced here. */
#include "ghidra.h"
extern u32 FN f_1337_0020();
extern void FN f_12c4_0057();
#define B(o) (*(u8 FAR*)MK_DG(o))
#define W(o) (*(u16 FAR*)MK_DG(o))
u32 FN x_5c75_0850(void FAR *p, u8 n)
{
  u16 FAR *q;
  u16 lo;
  volatile u32 t;   /* the original keeps it at bp-4 (frame 4 bytes deep) */
  B(0x2f2) = 1;
  W(0x42e) = (u16)(n * 0x0d + 0x9c);
  W(0x42c) = 0x0b;
  t = f_1337_0020(*(u32 FAR*)MK_DG(0x937c));
  f_12c4_0057(p, t, 0x13f, 0xe0);
  q = *(u16 FAR* FAR*)MK_DG(0x15b);
  lo = q[0];
  W(0x898c) = q[1];
  W(0x898a) = lo;
  B(0x2f2) = 0;
  return ((u32)lo << 16) | DGSEG;
}
