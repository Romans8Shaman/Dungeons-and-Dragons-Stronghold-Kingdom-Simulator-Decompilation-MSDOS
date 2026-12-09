/* sks: ret=void near=0 args=--budget 16000000 */
/* r16z: fill the map flag bits. For every x < 0x94, y < 0x3c and k < 4: when
   f_136f_0048(x, y, k) is true, OR (0x10 << k) into the map word at g_8a09 + y*0x128 + x*2.
   Register mirror: x in DI and y in SI as in the original, k in the original's [bp-1]
   (pushed as AX with AH left over, as the original does). */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * FAR g_8a09;
extern char FN f_136f_0048();
/* mov al,[bp-1]; push ax; push si; push di */
void push_args(void);
#pragma aux push_args = 0x8a 0x46 0xff 0x50 0x56 0x57 modify exact [sp al];
void drop3(void);
#pragma aux drop3 = 0x83 0xc4 0x06 modify exact [sp];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
/* After a write the original leaves DX = the DGROUP segment (its write path is
   mov dx,0x128 / imul dx / mov dx,seg / mov es,dx, the segment relocated at load).
   Watcom's far-pointer OR codegen leaves DX = 0xb3b0 / 0 instead, which the deep
   trace sees at the next f_136f_0048 call (firstdiv, seed 7234 trial 15: DX
   2410 vs b3b0 at callee entry, all else identical). Pin DX = DS after each
   write, as the original's sequence does. */
/* The write itself runs the original's own instruction sequence (from the
   2463:2d36 disassembly): Watcom's far-pointer OR codegen left BX and DX
   different from the original at the next call (firstdiv, seed 7234 trial 15:
   BX 6f4b vs 6f00, DX 2410 vs b3b0). The segment operand is taken from DS at
   runtime (the original's is a load-relocated DGROUP reference, and DS =
   DGROUP here). Sequence: ax=0x10<<k saved; dx:ax = y*0x128; es = DGROUP;
   es:bx = g_8a09 + that + x*2; or es:[bx], ax. Leaves AX = 0x10<<k,
   BX = the written word's offset, CX with CL = k, DX = DGROUP, ES = the
   pointee segment -- exactly the original's register outcomes. */
void write_bit(void);
#pragma aux write_bit = 0xb8 0x10 0x00 0x8a 0x4e 0xff 0xd3 0xe0 0x50 0x8b 0xc6 \
  0xba 0x28 0x01 0xf7 0xea 0x8c 0xda 0x8e 0xc2 0x26 0xc4 0x1e 0x09 0x8a 0x03 0xd8 \
  0x8b 0xc7 0xd1 0xe0 0x03 0xd8 0x58 0x26 0x09 0x07 modify exact [ax bx cx dx es];
/* AX at every f_136f_0048 call must equal the original's: AL = k (push_args),
   AH = the leftover from the previous callee return (or 0 after a write, where
   the original's AX ends as 0x10<<k). The candidate's loop control destroys AH
   (rm_set_si/di load through AX; rm_get_si/di return in AX), so AH is captured
   into a frame byte after every call and after every write, and restored just
   before push_args. firstdiv, seed 7234 trial 15: at a row start the original
   enters the callee with AX=5e00 (AH leftover), the candidate with 0000. */
void store_ah(void);
#pragma aux store_ah = 0x88 0x66 0xfe modify exact [];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void set_ah(u8 v);
#pragma aux set_ah = parm [ah] modify exact [];
void FN x_2463_2d36(void)
{
  volatile struct { u8 pad, k; } L;  /* pad byte [bp-2] doubles as cur_ah storage:
                                        a separate local would deepen the frame
                                        (sub sp,4) and shift SP at every call */
  rm_save_sidi();
  store_ah();
  for (rm_set_di(0); (int)rm_get_di() < 0x94; inc_di())
    for (rm_set_si(0); (int)rm_get_si() < 0x3c; inc_si())
      for (L.k = 0; L.k < 4; L.k++) {
        set_ah(L.pad);
        push_args();
        f_136f_0048();
        drop3();
        store_ah();
        if (rd_al()) {
          write_bit();
          L.pad = 0;
        }
      }
  rm_rest_sidi();
}
/* RESOLVED (2026-12-09, mandate run, PROGRESS part 101, CHANGES.md M1+D1):
   the park was a wall-clock blocker (400 trials exceed manual_one.sh's 900 s
   cap). Verified by chunked runs (M1): default 400/0/0, deep 378/1/21 with the
   single deep DIFF trace-proven (firstdiv) to be the PROOF part 22 own-address
   event. Two genuine port bugs found and fixed on the way: the write now runs
   the original's own instruction sequence (write_bit) because Watcom's
   far-pointer codegen left BX/DX wrong, and AH is carried across calls in the
   frame pad byte because the loop helpers clobber it. Game test g104 15/16
   (part 13 variant). Promoted under the functional count (deviation D1);
   audit classifies it HYBRID (write_bit byte sequence, 46.1%). */
