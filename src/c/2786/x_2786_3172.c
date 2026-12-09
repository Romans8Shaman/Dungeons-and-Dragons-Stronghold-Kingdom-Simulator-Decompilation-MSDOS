/* sks: ret=al near=0 */
/* Manual port (2026-12-08 continuation) of x_2786_3172 (2786:3172),
   a map-cell classification. Args x (SI), y (DI); returns AL:
   c = word-plane cell W[y][x] (plane g_8a0b:g_8a09, row stride
   0x128 words off g_8a09 + y*0x128 + x*2); if (c & 3) return 0.
   acc = OR of the eight neighbour words; if (acc & 3) return 1.
   Otherwise take the four byte-plane bytes (plane g_8a07:g_8a05,
   row stride 0x94): b5 = B[y][x], b6 = B[y][x+1], b3 = B[y+1][x],
   b4 = B[y+1][x+1], and blend them with f_12a6_0039:
   if (c & 4): r1 = blend(b5, b6, b3), r2 = blend(b3, b4, b6);
   else:       r1 = blend(b5, b6, b4), r2 = blend(b3, b4, b5).
   If either result >= 0xfa return 4; elif either >= 0xf5
   return 3; else return 2. Frame is the original's sub sp,0xa
   as one array: W(K) = word at [bp-K] (0x08 c, 0x0a acc); the
   bytes r1, r2, b3, b4, b5, b6 sit at [bp-1] .. [bp-6]. SI/DI
   are the argument registers, held in the register mirror; all
   plane reads go through the ld8/ld16 aux helpers with the
   original's 16-bit offset wrapping. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern int FN f_12a6_0039();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];

#define W(K) F[(0xa-(K))/2]
#define cc W(0x08)
#define acc W(0x0a)
#define r1 (((u8 *)F)[9])
#define r2 (((u8 *)F)[8])
#define b3 (((u8 *)F)[7])
#define b4 (((u8 *)F)[6])
#define b5 (((u8 *)F)[5])
#define b6 (((u8 *)F)[4])
#define CW(d) ld16(g_8a0b, (u16)(g_8a09 + (u16)(rm_get_di() * 0x128) + (u16)(rm_get_si() * 2) + (d)))
#define CB(d) ld8(g_8a07, (u16)(g_8a05 + (u16)(rm_get_di() * 0x94) + rm_get_si() + (d)))

u8 FN x_2786_3172(volatile u16 a1, volatile u16 a2)
{
  volatile u16 F[5];

  rm_save_sidi();
  rm_set_si(a1);
  rm_set_di(a2);
  cc = CW(0);
  if (cc & 3) {
    rm_rest_sidi();
    return 0;
  }
  acc = CW(-0x12a) | CW(-0x128) | CW(-0x126) | CW(-2) | CW(2)
      | CW(0x126) | CW(0x128) | CW(0x12a);
  if (acc & 3) {
    rm_rest_sidi();
    return 1;
  }
  b3 = CB(0x94);
  b4 = CB(0x95);
  b5 = CB(0);
  b6 = CB(1);
  if (cc & 4) {
    r1 = (u8)f_12a6_0039(b5, b6, b3);
    r2 = (u8)f_12a6_0039(b3, b4, b6);
  } else {
    r1 = (u8)f_12a6_0039(b5, b6, b4);
    r2 = (u8)f_12a6_0039(b3, b4, b5);
  }
  rm_rest_sidi();
  if (r1 >= 0xfa || r2 >= 0xfa) return 4;
  if (r1 >= 0xf5 || r2 >= 0xf5) return 3;
  return 2;
}
