/* sks: ret=dxax near=0 args=--plant d47fa=0-ff0,d47fc=2410 */
/* r16z: free some memory: returns 1 when f_12f8_0039(0) succeeds; else walks the node list
   from DGROUP 0x47fa (next at +9) for the first node holding a cache block (far pointer at +0x11):
   frees it (f_375a_0718), clears the pointer, and when the block's segment is DGROUP 0x9266 calls
   f_375a_1133; returns 1. With no such node: 1 when f_12f8_0039(1) succeeds, 0 when DGROUP byte
   0x2a4e is set, else the fatal f_12ce_0020(0x15) and 1. DX and AH are what the original leaves:
   the last callee's DX (and AH, or DGROUP's segment high byte after the list free).
   Test header: --plant points the list head at a random DGROUP offset 0..0xff0 (segment 0x2410 in
   the harness) per trial so the
   walk is covered. */
#include "ghidra.h"
extern u32 FN f_12f8_0039();
extern u32 FN f_375a_0718();
extern u32 FN f_375a_1133();
extern u32 FN f_12ce_0020();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
void set_ax(u16 v);
#pragma aux set_ax = parm [ax] modify exact [];
/* p = next of p: les bx,[bp-4]; mov ax,es:[bx+0b]; mov dx,es:[bx+9]; mov [bp-2],ax; mov [bp-4],dx */
void next_p(void);
#pragma aux next_p = 0xc4 0x5e 0xfc 0x26 0x8b 0x47 0x0b 0x26 0x8b 0x57 0x09 0x89 0x46 0xfe \
    0x89 0x56 0xfc modify exact [ax bx dx es];
/* mov es,ax; mov ax,es:[47fc]; mov dx,es:[47fa]; mov [bp-2],ax; mov [bp-4],dx */
void init_p(u16 dg);
#pragma aux init_p = 0x8e 0xc0 0x26 0xa1 0xfc 0x47 0x26 0x8b 0x16 0xfa 0x47 0x89 0x46 0xfe \
    0x89 0x56 0xfc parm [ax] modify exact [ax dx es];
/* mov ax,[bp-4]; or ax,[bp-2] */
u16 p_nz(void);
#pragma aux p_nz = 0x8b 0x46 0xfc 0x0b 0x46 0xfe value [ax] modify exact [ax];
void push_dx(void);
#pragma aux push_dx = 0x52 modify exact [sp];
void pop_dx(void);
#pragma aux pop_dx = 0x5a modify exact [sp dx];
u32 rd_dxax(void);
#pragma aux rd_dxax = value [dx ax] modify exact [];
/* As in the original: the node pointer is the only local (bp-4), SI is saved below it and holds
   the freed block's segment; DX:AX are left as the original leaves them (callees' DX, AL result). */
extern u8 __near g_2a4e;
#pragma disable_message(200)   /* p is written by init_p/next_p */
u32 FN x_375a_1196(void)
{
  u8 FAR * volatile p;
  save_si();
  f_12f8_0039(0);
  if (rd_al()) { set_al(1); goto out; }
  for (init_p(DGSEG); p_nz(); next_p()) {   /* BX untouched, as the original */
    if (*(u32 FAR*)(p + 0x11) == 0) continue;
    f_375a_0718(*(u32 FAR*)(p + 0x11));
    set_si(*(u16 FAR*)(p + 0x13));
    *(u32 FAR*)(p + 0x11) = 0;
    push_dx();
    if (*(u16 FAR*)MK_DG(0x9266) == get_si()) { pop_dx(); f_375a_1133(); set_al(1); goto out; }
    pop_dx();
    set_ax(DGSEG);
    set_al(1);
    goto out;
  }
  f_12f8_0039(1);
  if (rd_al()) { set_al(1); goto out; }
  if (g_2a4e) { set_al(0); goto out; }   /* DS-relative near global, as the original (BX kept) */
  f_12ce_0020(0x15);
  set_al(1);
out:
  rest_si();
  return rd_dxax();
}
