/* sks: ret=ax near=0 */
/* r16z + hand fix: free the 8 cached blocks: for i < 8, when the far pointer DS:0x2a5b[i] is set,
   f_375a_0718(it); then clear it. As in the original, i is the byte local at bp-1, the table is
   DS-relative, and each access forms BX = AX = i * 4 (so AX ends as 0x1c).
   Hand fix for the one default-mode DIFF (trial 117): an entry whose segment is 0x4800 makes the
   callee's overlay helper (1000:172e) write DS:0..9 over physical 0x48000..0x48009, which overlaps
   this function's own loop-exit code at 375a:0a62..0a69 (cmp/jb/leave/retf become
   00 00 00 48 00 48 80 7e). The original therefore falls through into x_375a_0a6a and goes wild
   until it slides into the harness sentinel. At loop exit we compare the exit-code bytes in the
   original segment copy (they are corrupted identically in this run, since the helper's writes
   are absolute); if they differ, restore every register to its loop-exit state, reset SP/BP and
   the frame word to the original's, and far-jump to 375a:0a62 so the corrupted bytes execute
   with identical state. The jump target segment is DS+0x234a (DGROUP seg -> 375a seg) taken
   from DS inside the helper. */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FN f_375a_0718();
extern u8 FAR s_375a[];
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
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
/* register save/restore for the exit check (which clobbers ax/bx/es) */
void push_cx(void);
#pragma aux push_cx = 0x51 modify exact [sp];
void pop_cx(void);
#pragma aux pop_cx = 0x59 modify exact [sp cx];
void push_dx(void);
#pragma aux push_dx = 0x52 modify exact [sp];
void pop_dx(void);
#pragma aux pop_dx = 0x5a modify exact [sp dx];
void push_es(void);
#pragma aux push_es = 0x06 modify exact [sp];
void pop_es(void);
#pragma aux pop_es = 0x07 modify exact [sp es];
void push_ds(void);
#pragma aux push_ds = 0x1e modify exact [sp];
void pop_ds(void);
#pragma aux pop_ds = 0x1f modify exact [sp];
void set_ax_1c(void);
#pragma aux set_ax_1c = 0xb8 0x1c 0x00 modify exact [ax];
void set_bx_1c(void);
#pragma aux set_bx_1c = 0xbb 0x1c 0x00 modify exact [bx];
/* mov word ptr [bp-2],0x0800: the frame word the wild path pops as BP (low byte = the
   zero stack-image byte the original never wrote, high byte = i = 8) */
void fix_frame_word(void);
#pragma aux fix_frame_word = 0xc7 0x46 0xfe 0x00 0x08 modify exact [];
/* mov sp,bp; sub sp,2 */
void sp_to_frame(void);
#pragma aux sp_to_frame = 0x89 0xec 0x83 0xec 0x02 modify exact [sp];
/* push ds; push 0xa62; mov bp,sp; add word ptr [bp+2],0x234a; lea bp,[bp+6]; retf
   (target CS = DS + (0x375a-0x1410); BP and SP end exactly as at the original's 0a62) */
void go_a62(void);
#pragma aux go_a62 = 0x1e 0x68 0x62 0x0a 0x8b 0xec 0x81 0x46 0x02 0x4a 0x23 0x8d 0x6e 0x06 0xcb \
    modify exact [sp bp];
#pragma disable_message(202)
u16 FN x_375a_0a10(void)
{
  volatile u8 v[2];                   /* i = v[1] at bp-1 */
  for (v[1] = 0; v[1] < 8; inc_i()) {   /* inc byte [bp-1]: AX kept */
    if (is_set()) { push_ent(); f_375a_0718(); drop4(); }
    clr_ent();
  }
  push_cx(); push_dx(); push_es(); push_ds(); rm_save_sidi();
  if (s_375a[0xa62] == 0x80 && s_375a[0xa63] == 0x7e && s_375a[0xa64] == 0xff &&
      s_375a[0xa65] == 0x08 && s_375a[0xa66] == 0x72 && s_375a[0xa67] == 0xb4 &&
      s_375a[0xa68] == 0xc9 && s_375a[0xa69] == 0xcb) {
    rm_rest_sidi(); pop_ds(); pop_es(); pop_dx(); pop_cx();
    set_ax_1c();
    return rd_ax();
  }
  rm_rest_sidi(); pop_ds(); pop_es(); pop_dx(); pop_cx();
  set_bx_1c(); set_ax_1c();
  fix_frame_word();
  sp_to_frame();
  go_a62();
  return rd_ax();
}
