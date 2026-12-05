/* sks: ret=al near=0 args=--plant r0=0-3,r1=0-93,r2=0-3b */
/* r16z: can a unit cross from map cell (x, y) in direction d? w = the word grid g_8a09
   (148 words per row). d == 1: v = w[y+1][x]; if v & 4 then v & 2 else v & 1 (-> 1/0). d == 2:
   all of w[y+1][x] & 1, w[y][x] & 1, w[y+1][x-1] & 2, w[y][x-1] & 2 -> 1, else 0. Other d: 0.
   CX = y and DX = the segment last loaded at each return, as the original. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile FAR g_8a09;
#define SEGW ((u16)((u32)(void FAR*)g_8a09 >> 16))
#define CELL(o) (*(u16 FAR*)(g_8a09 + (o)))
u8 FN x_663c_234a(volatile u8 d, volatile int x, volatile int y)
{
  rm_save_sidi();
  if (d != 1 && d != 2) { rm_set_cx(y); rm_rest_sidi(); return 0; }
  if (d == 1) {
    if (CELL(y * 0x128 + x * 2 + 0x128) & 4) {
      if (CELL(y * 0x128 + x * 2 + 0x128) & 2) { rm_set_dx(SEGW); rm_set_cx(y); rm_rest_sidi(); return 1; }
    } else {
      if (CELL(y * 0x128 + x * 2 + 0x128) & 1) { rm_set_dx(SEGW); rm_set_cx(y); rm_rest_sidi(); return 1; }
    }
    rm_set_dx(SEGW); rm_set_cx(y); rm_rest_sidi(); return 0;
  }
  if (!(CELL(y * 0x128 + x * 2 + 0x128) & 1)) { rm_set_dx(SEGW); rm_set_cx(y); rm_rest_sidi(); return 0; }
  if (!(CELL(y * 0x128 + x * 2) & 1)) { rm_set_dx(DGSEG); rm_set_cx(y); rm_rest_sidi(); return 0; }
  if (!(CELL(y * 0x128 + x * 2 + 0x126) & 2)) { rm_set_dx(SEGW); rm_set_cx(y); rm_rest_sidi(); return 0; }
  if (!(CELL(y * 0x128 + x * 2 - 2) & 2)) { rm_set_dx(DGSEG); rm_set_cx(y); rm_rest_sidi(); return 0; }
  rm_set_dx(DGSEG); rm_set_cx(y); rm_rest_sidi(); return 1;
}
