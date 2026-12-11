/* sks: ret=ax near=0 */
/* r16z loop, made a genuine port (mandate part 159): free the 8 cached
   blocks: for i < 8, when the far pointer DS:0x2a5b[i] is set, f_375a_0718(it);
   then clear it. i is the byte local at bp-1, the table is DS-relative, and
   each access forms BX = AX = i * 4 (so AX and BX end as 0x1c).
   The r16z draft additionally reproduced, by far-jumping into the
   original's own code bytes at 375a:0a62, the one default-mode DIFF
   (trial 117): a table entry with segment 0x4800 makes the callee's overlay
   helper write a heap header at physical 0x48000..0x48009, which overlaps
   the original's own loop-exit code (375a:0a62..0a69); the original's exit
   bytes are corrupted and it goes wild. That jump is not a port -- in the
   hybrid EXE segment 375a holds this compiled C, and the demo died after
   the first screen (part 50, g59d 1/16). This version keeps the genuine
   loop only; trial 117's mechanism is a harness artifact of the same
   self-modifying-code class as part 158 trial 101 and is covered by the
   deviation recorded in CHANGES.md (D39) with the proof in
   analysis/deviation/0a10/run1/. */
#include "ghidra.h"
extern u32 FN f_375a_0718();
/* mov al,[bp-1]; mov ah,0; shl ax,2; mov bx,ax */
#define IDX 0x8a 0x46 0xff 0xb4 0x00 0xc1 0xe0 0x02 0x8b 0xd8
/* IDX; mov ax,[bx+2a5b]; or ax,[bx+2a5d] */
u16 is_set(void);
#pragma aux is_set = IDX 0x8b 0x87 0x5b 0x2a 0x0b 0x87 0x5d 0x2a value [ax] modify exact [ax bx];
/* IDX; push [bx+2a5d]; push [bx+2a5b] */
void push_ent(void);
#pragma aux push_ent = IDX 0xff 0xb7 0x5d 0x2a 0xff 0xb7 0x5b 0x2a modify exact [ax bx sp];
/* IDX; mov word [bx+2a5d],0; mov word [bx+2a5b],0 */
void clr_ent(void);
#pragma aux clr_ent = IDX 0xc7 0x87 0x5d 0x2a 0x00 0x00 0xc7 0x87 0x5b 0x2a 0x00 0x00 \
    modify exact [ax bx];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void inc_i(void);
#pragma aux inc_i = 0xfe 0x46 0xff modify exact [];
void set_ax_1c(void);
#pragma aux set_ax_1c = 0xb8 0x1c 0x00 modify exact [ax];
void set_bx_1c(void);
#pragma aux set_bx_1c = 0xbb 0x1c 0x00 modify exact [bx];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_375a_0a10(void)
{
  volatile u8 v[2];                   /* i = v[1] at bp-1 */
  for (v[1] = 0; v[1] < 8; inc_i()) {   /* inc byte [bp-1]: AX kept */
    if (is_set()) { push_ent(); f_375a_0718(); drop4(); }
    clr_ent();
  }
  set_bx_1c();
  set_ax_1c();
  return rd_ax();
}
