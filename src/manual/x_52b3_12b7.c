/* sks: ret=void near=0 */
/* x_52b3_12b7 true-C rewrite: format record k's (0x34
   bytes, s_0726) value: sprintf(buf, flag ? DS:0x63a2 :
   DS:0x638d, f_1322_0025(u32 at rec->obj(+0x1d) + 0x24)),
   flag = bit 0 of byte 0x33 of the object at rec+0x17.
   The logic is plain C. Two contracts, both exposed by
   the callees' interrupt traces: at the f_1322_0025 call
   (int 66h) AX = k*0x34, DX = the s_0726 segment, ES:BX
   = the +0x1d pointer, SI/DI/CX = their entry values;
   and the sprintf chain reads the caller's stack depth,
   so the function has NO frame locals. The +0x1d pointer
   is loaded by the rec_p1d primitive (value [es
   bx]) AFTER the flag test and the entry registers are
   popped back immediately after it, so the only code
   between the restore and the call is Watcom's own
   ES:BX argument pushes. The flag test and the sprintf
   sequencing are plain C. */
#include "ghidra.h"
extern u32 FN f_1322_0025();
extern int FN f_1337_007a();
extern char FAR s_0726[];
void save_regs(void);   /* push si; push di; push cx */
#pragma aux save_regs = 0x56 0x57 0x51 modify exact [sp];
void rest_regs(void);   /* pop cx; pop di; pop si */
#pragma aux rest_regs = 0x59 0x5f 0x5e modify exact [sp];
/* mov bx,ax; mov es,dx; les bx,es:[bx+1dh] */
u8 FAR *rec_p1d(u16 o, u16 sg);
#pragma aux rec_p1d = 0x8b 0xd8 0x8e 0xc2 0x26 0xc4 0x5f 0x1d parm [ax] [dx] value [es bx] modify exact [bx es];
/* the function may clobber the scratch registers (entry
   SI/DI/CX are preserved by save_regs/rest_regs), so
   Watcom must not add saves of its own above the frame */
#pragma aux x_52b3_12b7 "_*" modify [ax bx cx dx si di es];
#define SEGS7 ((u16)((u32)(void FAR *)s_0726 >> 16))
#define T ((u8 FAR *)(s_0726 + (u16)(k * 0x34)))
void FN x_52b3_12b7(u8 k, char FAR *buf)
{
  save_regs();
  if ((*(u8 FAR * FAR *)(T + 0x17))[0x33] & 1) {
    u8 FAR *p = rec_p1d((u16)(k * 0x34), SEGS7);
    rest_regs();
    f_1337_007a(buf, MK_DG(0x63a2), f_1322_0025(*(u32 FAR *)(p + 0x24)));
  } else {
    u8 FAR *p = rec_p1d((u16)(k * 0x34), SEGS7);
    rest_regs();
    f_1337_007a(buf, MK_DG(0x638d), f_1322_0025(*(u32 FAR *)(p + 0x24)));
  }
}
