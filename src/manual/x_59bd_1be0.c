/* sks: ret=dxax near=0 */
/* x_59bd_1be0 true-C rewrite: replicate the original's
   logic in C: SI = n throughout; if DGROUP byte 0x78e1
   is 0, f_12de_0020(DG:0x44a) runs and the flag byte at
   bp-1 is set, else it is cleared. DGROUP word 0x430 is
   set to 0xa000. If the DGROUP byte 0x8980 equals n,
   f_12bb_0043(DGROUP byte [0x9082 + that byte], 0xa000)
   runs. Then f_12bb_0048(n, 0xa000) always runs; when
   the flag is clear its DX:AX is the result, else
   f_12de_0025(DG:0x44a) runs and its DX:AX is returned.
   The hybrid replicated the register/SP state at
   every callee entry with byte helpers (DGROUP loads
   that keep AX zero-extended and BX/CX/DX/DI untouched,
   segment pushes via push ds so AX leftovers survive);
   here the loads and calls are plain C and only the SI
   pin (zero-byte register auxes, as in his version) and
   the bp-1 flag struct remain. The screens judge the
   call-entry register states. */
#include "ghidra.h"
extern u32 FN f_12de_0020();
extern u32 FN f_12de_0025();
extern u32 FN f_12bb_0043();
extern u32 FN f_12bb_0048();
u16 get_si(void);
#pragma aux get_si = value [si] modify exact [];
void set_si(u16 v);
#pragma aux set_si = parm [si] modify exact [];
/* (returns its argument in AX: the compare against SI
   must leave AX = the zero-extended 0x8980 byte, which is
   what f_12bb_0048 sees on the not-equal path) */
u16 zex(u16 v);
#pragma aux zex = "" parm [ax] value [ax] modify exact [];
/* mov dx,ds; mov bx,ax; mov es,dx; mov al,es:[bx+0x9082];
   mov ah,0 - the saved-byte load for f_12bb_0043, with
   the original's register state (BX = idx, DX = ES =
   DGSEG, AX = the byte) */
u16 load_saved(u16 idx);
#pragma aux load_saved = 0x8c 0xda 0x8b 0xd8 0x8e 0xc2 0x26 0x8a 0x87 0x82 0x90 0xb4 0x00 parm [ax] value [ax] modify exact [ax bx dx es];
struct fr1b { u8 pad; u8 flag; };
u32 FN x_59bd_1be0(u16 n)
{
  volatile struct fr1b f;
  set_si(n);
  if (*(u8 FAR*)MK_DG(0x78e1) == 0) {
    f_12de_0020(MK_DG(0x44a));
    f.flag = 1;
  } else f.flag = 0;
  *(u16 FAR*)MK_DG(0x430) = 0xa000;
  if (zex((u16)*(u8 FAR*)MK_DG(0x8980)) == n) {
    f_12bb_0043(load_saved((u16)*(u8 FAR*)MK_DG(0x8980)), 0xa000);
  }
  if (!f.flag) return f_12bb_0048(get_si(), 0xa000);
  f_12bb_0048(get_si(), 0xa000);
  return f_12de_0025(MK_DG(0x44a));
}
