/* sks: ret=ax near=0 args=--cmp-dxcf --cmp-regs */
/* x_0403_08e8 -- VROOMM overlay-manager internal (segment 0403).
   Far function, three stack words a6=[bp+6], a8=[bp+8],
   aA=[bp+0xa]; returns AX (0xffff = reject, 0 = success, or
   the 0xe3a callee's nonzero result). Original (0x8e8-0x9c7):
     push bp; mov bp,sp; push ds; mov ds, cs:[2]
     if ([0x10] & 1) -> reject
     if (a6 != 0) {
       cx = aA; if (cx == 0) -> reject; if (cx <= a8) -> reject;
       [0x38] |= 1;
     } else {
       push cs; call 0xd88; if (ax == 0) -> reject;
       bx = a8; if (bx >= ax) -> reject; ax -= bx;
       cx = aA; if (cx == 0 || cx >= ax) cx = ax;
     }
     main: es = cs:[4]; bx = 0x4000;
       ax = (es:[0x8514]:es:[0x8512] + 0x3fff) / 0x4000 (div bx);
       if (cx > ax) cx = ax;
       if (cx < 4) { ax = 0x400 * cx; if (ax < [0x11a]) -> reject; }
     alloc: push a6; push a8; [bp+0xa] = cx; push cx;
       push cs; call 0xe3a; if (ax != 0) -> return ax;
       fill the 6-word record at manager 0x140 (stosw chain);
       [0x14c]=0xa48; [0x14e]=0; [0x112]=1; [0x10]|=2;
       [0x84]=0xe9f; [0x80]=0xd0e; ax = 0;
     ret: pop ds; pop bp; retf
   Port notes: manager accesses go through helpers that switch
   DS to cs:[2] internally (Watcom forbids DS in an aux modify
   list). Entry AX is captured in a stack local first thing --
   it is still live at the 0xd88 call -- and reloaded just
   before that call. All condition values flow through AX and
   volatile locals so BX/CX/DX/SI/DI/ES keep the original's
   values on every path (the div/mul helpers write BX/CX/DX
   exactly where the original's do). The function's own aux
   pragma declares the register set clobbered so Watcom's
   epilogue cannot restore entry SI/DI over the results. */

#include "ghidra.h"
extern int FN f_0403_0d88();
extern int FN f_0403_0e3a(u16, u16, u16);

u16 get_ax(void);      /* mov ax, ax */
#pragma aux get_ax = 0x89 0xc0 value [ax] modify exact [];
void push_ax(void);    /* push ax */
#pragma aux push_ax = 0x50 modify exact [sp];
u16 id_ax(u16 v);      /* mov ax, ax -- materialise v in AX */
#pragma aux id_ax parm [ax] = 0x89 0xc0 value [ax] modify exact [];
void push_cs(void);    /* push cs */
#pragma aux push_cs = 0x0e modify exact [sp];
void ds_mgr_on(void);  /* push ds; mov ds, cs:[2] */
#pragma aux ds_mgr_on = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 modify exact [sp];
void ds_mgr_off(void); /* pop ds */
#pragma aux ds_mgr_off = 0x1f modify exact [sp];
u8 rd_mgr10b(void);    /* push ds; mov ds,cs:[2]; mov al,[0x10]; pop ds */
#pragma aux rd_mgr10b = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xa0 0x10 0x00 0x1f value [al] modify exact [ax];
u16 rd_arg6(void);     /* mov ax, [bp+6] */
#pragma aux rd_arg6 = 0x8b 0x46 0x06 value [ax] modify exact [ax];
u16 rd_arg8(void);     /* mov ax, [bp+8] */
#pragma aux rd_arg8 = 0x8b 0x46 0x08 value [ax] modify exact [ax];
u16 rd_argA(void);     /* mov ax, [bp+0xa] */
#pragma aux rd_argA = 0x8b 0x46 0x0a value [ax] modify exact [ax];
u16 rd_argA_cx(void);  /* mov cx, [bp+0xa]; mov ax, cx */
#pragma aux rd_argA_cx = 0x8b 0x4e 0x0a 0x89 0xc8 value [ax] modify exact [ax cx];
void or_mgr38_1(void); /* push ds; mov ds,cs:[2]; or byte [0x38],1; pop ds */
#pragma aux or_mgr38_1 = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x80 0x0e 0x38 0x00 0x01 0x1f modify exact [];
void set_bx(u16 v);    /* mov bx, ax */
#pragma aux set_bx parm [ax] = 0x89 0xc3 modify exact [bx];
void set_cx(u16 v);    /* mov cx, ax */
#pragma aux set_cx parm [ax] = 0x89 0xc1 modify exact [cx];
void ld_es_cs4(void);  /* mov es, cs:[4] */
#pragma aux ld_es_cs4 = 0x2e 0x8e 0x06 0x04 0x00 modify exact [es];
u16 rd_es8512(void);   /* mov ax, es:[0x8512] */
#pragma aux rd_es8512 = 0x26 0xa1 0x12 0x85 value [ax] modify exact [ax];
u16 rd_es8514_dx(void);/* mov dx, es:[0x8514] */
#pragma aux rd_es8514_dx = 0x26 0x8b 0x16 0x14 0x85 value [dx] modify exact [dx];
u16 div4000(u16 hi, u16 lo); /* add ax,0x3fff; adc dx,0; mov bx,0x4000; div bx */
#pragma aux div4000 parm [dx] [ax] = 0x05 0xff 0x3f 0x83 0xd2 0x00 0xbb 0x00 0x40 0xf7 0xf3 value [ax] modify exact [ax bx dx];
void min_cx(u16 v);    /* cmp cx, ax; jbe +2; mov cx, ax */
#pragma aux min_cx parm [ax] = 0x39 0xc1 0x76 0x02 0x89 0xc1 modify exact [cx];
u16 cx_ge4(void);      /* mov ax, 0; cmp cx, 4; jb +2; inc ax */
#pragma aux cx_ge4 = 0x31 0xc0 0x83 0xf9 0x04 0x72 0x01 0x40 value [ax] modify exact [ax];
u16 mul400_cx(void);   /* mov ax, 0x400; mul cx */
#pragma aux mul400_cx = 0xb8 0x00 0x04 0xf7 0xe1 value [ax] modify exact [ax dx];
u16 rd_mgr11a(void);   /* push ds; mov ds,cs:[2]; mov ax,[0x11a]; pop ds */
#pragma aux rd_mgr11a = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xa1 0x1a 0x01 0x1f value [ax] modify exact [ax];
void wr_argA_cx(void); /* mov [bp+0xa], cx */
#pragma aux wr_argA_cx = 0x89 0x4e 0x0a modify exact [];
void fill_rec(void);   /* the manager 0x140 record (see header): push ds; mov ds,cs:[2]; push di; mov di,0x140; push ds; pop es; cld; mul/stosw chain; pop di; pop ds */
#pragma aux fill_rec = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0x57 0xbf 0x40 0x01 0x1e 0x07 0xfc 0xb8 0x00 0x40 0xf7 0x66 0x08 0x89 0xc3 0xab 0x89 0xd1 0x89 0xd0 0xab 0xb8 0x00 0x40 0xf7 0x66 0x0a 0x01 0xd8 0x11 0xca 0xab 0x89 0xd0 0xab 0x89 0xd8 0xab 0x89 0xc8 0xab 0x5f 0x1f modify exact [ax bx cx dx di es];
void wr_globals(void); /* push ds; mov ds,cs:[2]; mov word [0x14c],0xa48; mov word [0x14e],0; mov word [0x112],1; or byte [0x10],2; mov word [0x84],0xe9f; mov word [0x80],0xd0e; pop ds */
#pragma aux wr_globals = 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xc7 0x06 0x4c 0x01 0x48 0x0a 0xc7 0x06 0x4e 0x01 0x00 0x00 0xc7 0x06 0x12 0x01 0x01 0x00 0x80 0x0e 0x10 0x00 0x02 0xc7 0x06 0x84 0x00 0x9f 0x0e 0xc7 0x06 0x80 0x00 0x0e 0x0d 0x1f modify exact [];

#pragma aux x_0403_08e8 "_*" value [ax] modify [ax bx cx dx si di es];
u16 FN x_0403_08e8(u16 a6, u16 a8, u16 aA)
{
  volatile u16 eax0, a8v, retv, axv, cxv, q;

  eax0 = get_ax();
  a8v = rd_arg8();
  if ((rd_mgr10b() & 1) != 0) {
    retv = 0xffff;
    goto out;
  }
  if (rd_arg6() != 0) {
    cxv = rd_argA_cx();
    if (cxv == 0 || cxv <= a8v) {
      retv = 0xffff;
      goto out;
    }
    or_mgr38_1();
  } else {
    id_ax(eax0);
    ds_mgr_on();
    axv = f_0403_0d88();
    ds_mgr_off();
    if (axv == 0) {
      retv = 0xffff;
      goto out;
    }
    set_bx(a8v);
    if (a8v >= axv) {
      retv = 0xffff;
      goto out;
    }
    axv = axv - a8v;
    cxv = rd_argA_cx();
    if (cxv == 0 || cxv >= axv) {
      set_cx(axv);
      cxv = axv;
    }
  }
  /* main */
  ld_es_cs4();
  q = div4000(rd_es8514_dx(), rd_es8512());
  min_cx(q);
  if (cx_ge4() == 0) {
    if (mul400_cx() < rd_mgr11a()) {
      retv = 0xffff;
      goto out;
    }
  }
  /* alloc: [bp+0xa] = cx, then the call (the original's
     push cs + near call builds the same far frame the C far
     call builds; the callee's stack words are, in order,
     cx, a8, a6). The callee ends retf 6 -- it cleans its own
     args -- while the C __cdecl call also cleans up (add
     sp, 6); three dummy pushes inside the bracket absorb
     the double cleanup so the DS restore pops the right
     word. */
  wr_argA_cx();
  ds_mgr_on();
  push_ax();
  push_ax();
  push_ax();
  axv = f_0403_0e3a(rd_argA(), a8v, rd_arg6());
  ds_mgr_off();
  if (axv != 0) {
    retv = axv;
    goto out;
  }
  fill_rec();
  wr_globals();
  retv = 0;
out:
  return retv;
}
