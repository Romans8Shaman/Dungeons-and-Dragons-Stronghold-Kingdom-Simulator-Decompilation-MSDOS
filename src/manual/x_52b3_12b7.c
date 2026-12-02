/* sks: ret=void near=0 */
/* r16z: format record k's (0x34 bytes, s_0726) value: sprintf(buf, flag ? DS:0x63a2 :
   DS:0x638d, f_1322_0025(long at rec->obj(+0x1d) + 0x24)), flag = bit 0 of byte 0x33 of the object
   at rec+0x17. The record pointers are loaded as the original does (AX = k*0x34, DX = 0x726,
   ES:BX = the far pointer), because f_1322_0025 reaches an int 66h that sees those registers. */
#include "ghidra.h"
extern u32 FN f_1322_0025();
extern int FN f_1337_007a();          /* sprintf */
extern char FAR s_0726[];
/* mov al,[bp+6]; mov ah,0; mov dx,34h; imul dx */
u16 k34(void);
#pragma aux k34 = 0x8a 0x46 0x06 0xb4 0x00 0xba 0x34 0x00 0xf7 0xea value [ax] modify exact [ax dx];
/* mov bx,ax; mov es,dx; les bx,es:[bx+N] (DX = seg s_0726, loaded by the C so it is relocated) */
u8 FAR *rec_p17(u16 o, u16 sg);
#pragma aux rec_p17 = 0x8b 0xd8 0x8e 0xc2 0x26 0xc4 0x5f 0x17 parm [ax] [dx] value [es bx] modify exact [bx es];
u8 FAR *rec_p1d(u16 o, u16 sg);
#pragma aux rec_p1d = 0x8b 0xd8 0x8e 0xc2 0x26 0xc4 0x5f 0x1d parm [ax] [dx] value [es bx] modify exact [bx es];
#define P17 rec_p17(k34(), (u16)((u32)(void FAR*)s_0726 >> 16))
#define P1D rec_p1d(k34(), (u16)((u32)(void FAR*)s_0726 >> 16))
void FN x_52b3_12b7(volatile u8 k, char FAR *buf)
{
  if (!(P17[0x33] & 1))
    f_1337_007a(buf, MK_DG(0x638d), f_1322_0025(*(u32 FAR*)(P1D + 0x24)));
  else
    f_1337_007a(buf, MK_DG(0x63a2), f_1322_0025(*(u32 FAR*)(P1D + 0x24)));
}
