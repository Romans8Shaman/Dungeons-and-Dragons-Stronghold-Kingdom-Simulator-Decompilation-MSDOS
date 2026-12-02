/* sks: ret=dxax near=0 */
/* r16z: draw text t (far) at segment g: f_20bf_072b((long)(DGROUP byte 0x2f3 * 2)), copy the
   far pointer *(DGROUP 0x15b) into 0x898a/0x898c, set the target segment 0x470 = g, hide the cursor
   object at DGROUP 0x468 when byte 0x78e1 is 0 (f_12de_0020 ... f_12de_0025 around the drawing),
   draw with f_20bf_08ef(t, g); when g is not the VGA segment 0xa000 the object is redrawn
   (f_12ef_003e(&obj), f_12de_0043). 0x470 = 0xa000 at the end. Address taken: AX = DGROUP's segment,
   DX as the last callee leaves it. The original keeps g in SI (saved below its 2-byte local). */
#include "ghidra.h"
extern void FN f_20bf_072b();
extern void FN f_20bf_08ef();
extern void FN f_12de_0020();
extern void FN f_12de_0025();
extern void FN f_12ef_003e();
extern void FN f_12de_0043();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* pop si; mov ax,DGROUP is done in C; DX read without code */
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
u16 get_dx(void);
#pragma aux get_dx = value [dx] modify exact [];
#define B(o) (*(u8 FAR*)MK_DG(o))
#define W(o) (*(u16 FAR*)MK_DG(o))
u32 FN x_20bf_0a41(char FAR *t, u16 g)
{
  volatile u8 fl[2];                           /* flag at bp-1 */
  u16 FAR *q;
  save_si();
  set_si(g);
  f_20bf_072b((long)(int)((u16)B(0x2f3) * 2));
  q = *(u16 FAR* FAR*)MK_DG(0x15b);
  W(0x898c) = q[1];
  W(0x898a) = q[0];
  W(0x470) = get_si();
  if (B(0x78e1) == 0) { fl[1] = 1; f_12de_0020(MK_DG(0x468)); } else fl[1] = 0;
  f_20bf_08ef(t, get_si());
  if (fl[1]) f_12de_0025(MK_DG(0x468));
  if (get_si() != 0xa000) { f_12ef_003e(MK_DG(0x468)); f_12de_0043(); }
  W(0x470) = 0xa000;
  rest_si();
  return ((u32)get_dx() << 16) | DGSEG;
}
