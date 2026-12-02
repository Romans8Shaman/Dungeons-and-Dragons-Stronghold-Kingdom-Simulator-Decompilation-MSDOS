/* sks: ret=ax near=0 */
/* r16z: free the 8 cached blocks: for i < 8, when the far pointer DS:0x2a5b[i] is set,
   f_375a_0718(it); then clear it. As in the original, i is the byte local at bp-1, the table is
   DS-relative, and each access forms BX = AX = i * 4 (so AX ends as 0x1c). */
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
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
#pragma disable_message(202)
u16 FN x_375a_0a10(void)
{
  volatile u8 v[2];                   /* i = v[1] at bp-1 */
  for (v[1] = 0; v[1] < 8; inc_i()) {   /* inc byte [bp-1]: AX kept */
    if (is_set()) { push_ent(); f_375a_0718(); drop4(); }
    clr_ent();
  }
  return rd_ax();
}
