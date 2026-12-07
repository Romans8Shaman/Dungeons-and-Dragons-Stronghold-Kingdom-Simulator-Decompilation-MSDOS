/* sks: ret=void near=0 */
/* Hand fix: walk blocks from f_5236_0121(prev) (segment, 0=end). For each block with word2==0,
   call f_0000_2747 (printf, DS:61d9, seg, word0, word2, word8) then f_12a6_0057.
   The original never touches BX/CX/DX in its own code and leaves AX=word8, DI=word2, ES=seg
   after the block reads, so callees see exactly the previous callee's leftover registers
   (plus those). All calls are made through aux helpers that push the args and load the
   full register state as the last step before the call; leftovers are captured into
   volatile locals after every call. [bp offsets: s=-24 w0=-22 w2=-20 w8=-18 sAX=-16 sBX=-14 sCX=-12 sDX=-10 sDI=-8 sES=-6] */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FN f_5236_0121();
extern void FN f_0000_2747();
extern void FN f_12a6_0057();

/* mov [bp+AXo],ax; mov [bp+BXo],bx; mov [bp+CXo],cx; mov [bp+DXo],dx; mov [bp+DIo],di; mov [bp+ESo],es */
void capture_all(void);
#pragma aux capture_all = 0x89 0x46 0xf0 0x89 0x5e 0xf2 0x89 0x4e 0xf4 0x89 0x56 0xf6 0x89 0x7e 0xf8 0x8c 0x46 0xfa modify exact [];
/* mov [bp+BXo],bx; mov [bp+CXo],cx; mov [bp+DXo],dx */
void capture_bcd(void);
#pragma aux capture_bcd = 0x89 0x5e 0xf2 0x89 0x4e 0xf4 0x89 0x56 0xf6 modify exact [];
/* mov [bp+So],ax */
void store_s(void);
#pragma aux store_s = 0x89 0x46 0xe8 modify exact [];
/* push [bp+So]; mov si,[bp+So]; mov di,[bp+DIo]; mov ax,[bp+AXo]; mov bx,[bp+BXo];
   mov cx,[bp+CXo]; mov dx,[bp+DXo]; mov es,[bp+ESo] */
void call0121_pre(void);
#pragma aux call0121_pre = 0xff 0x76 0xe8 0x8b 0x76 0xe8 0x8b 0x7e 0xf8 0x8b 0x46 0xf0 0x8b 0x5e 0xf2 0x8b 0x4e 0xf4 0x8b 0x56 0xf6 0x8e 0x46 0xfa modify exact [ax bx cx dx si di es sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
/* mov es,si; mov ax,es:[0]; mov [bp+W0o],ax; mov es,si; mov di,es:[2]; mov [bp+W2o],di;
   mov es,si; mov ax,es:[8]; mov [bp+W8o],ax */
void read_block(void);
#pragma aux read_block = 0x8e 0xc6 0x26 0xa1 0x00 0x00 0x89 0x46 0xea 0x8e 0xc6 0x26 0x8b 0x3e 0x02 0x00 0x89 0x7e 0xec 0x8e 0xc6 0x26 0xa1 0x08 0x00 0x89 0x46 0xee modify exact [ax di es];
/* push [bp+W8o]; push di; push [bp+W0o]; push si; push ds; push 61d9;
   mov ax,[bp+W8o]; mov bx,[bp+BXo]; mov cx,[bp+CXo]; mov dx,[bp+DXo]; mov es,[bp+So] */
void printf_pre(void);
#pragma aux printf_pre = 0xff 0x76 0xee 0x57 0xff 0x76 0xea 0x56 0x1e 0x68 0xd9 0x61 0x8b 0x46 0xee 0x8b 0x5e 0xf2 0x8b 0x4e 0xf4 0x8b 0x56 0xf6 0x8e 0x46 0xe8 modify exact [ax bx cx dx es sp];
void drop12(void);
#pragma aux drop12 = 0x83 0xc4 0x0c modify exact [sp];

void FN x_5236_05aa(void)
{
  volatile u16 s, w0, w2, w8, sAX, sBX, sCX, sDX, sDI, sES;
  capture_all();
  s = 0; w0 = 0; w2 = 0; w8 = 0;
  sAX = sAX; sBX = sBX; sCX = sCX; sDX = sDX; sDI = sDI; sES = sES;
  for (;;) {
    call0121_pre();
    f_5236_0121();
    drop2();
    capture_bcd();
    store_s();
    if (s == 0) return;
    rm_set_si(s);
    read_block();
    if (w2 != 0) {
      sAX = w8; sDI = sBX; sDI = sCX; sDI = sDX; sDI = w2; sES = s;
    } else {
      printf_pre();
      f_0000_2747();
      drop12();
      f_12a6_0057();
      capture_all();
    }
  }
}
