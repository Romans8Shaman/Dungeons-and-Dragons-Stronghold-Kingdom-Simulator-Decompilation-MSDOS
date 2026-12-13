/* sks: ret=dxax near=0 */
/* x_4f37_1398 partial true-C rewrite of the
   hand-written hybrid: the page byte reads and
   increments (rdb_pg / dec_pg / inc_pg), the two
   arr header stores (dg_at, as plain word stores
   with the DS word from a mov ax,ds pin) and the
   r-to-AX/DX loads (set_ax_r / set_dx_r / zero_ax,
   as parm-only auxes) are C now. The frame, the
   copy helper and the manual-push call discipline
   are the, unchanged - see his notes below.
   Hand-written (the export style): paged menu over a far-pointer array. The frame
   is EXACTLY the original's 0x34 bytes (arr[10] at bp-0x34, p3/p4 copies at
   bp-0xc/-0xa, total/mode/i/start/cnt/has/r at bp-7..bp-1, no other locals):
   for an out-of-range page the copy loop runs past arr and overwrites those
   locals, the saved bp and the args in the original, and deep trials also leak
   absolute stack addresses through the callee tree, so SP/BP must match too.
   Every field is read back from memory each use so the same corruption drives
   the loop identically. The list/pagep far pointers are only touched through
   [bp+slot] aux helpers (the original's les bx,[bp+..] pattern), SI/DI/CX/DX
   are never clobbered outside the spots where the original sets them, and the
   f_4f37_0f29 calls are fed by aux pushes in the original's order with AX/DX
   left exactly as the original leaves them (DX is carried in the register
   itself: p3 at entry, last copied entry's low word after the copy loop,
   the callee's DX after a call, r after the result checks).
   Logic: n < 10 -> single call f(list, n, p3, p4, 0), DX:AX passes through.
   Else page = *pagep: page 0 -> has=0,start=0,cnt=9,mode=2,total=10; full page
   -> has=1,start=page*8+1,cnt=8,mode=3,total=10; partial -> has=1,cnt=(u8)n-
   start,mode=1,total=cnt+1; arr[0]=DGROUP:0x5db9, arr[9]=DGROUP:0x5dc2, entries
   has..has+cnt-1 copied from list[start..]. Call f(arr,total,p3,p4,mode):
   r==0 -> DX:0, r==0xfe -> DX:0xfe, has+1<=r<has+cnt+1 -> DX=r and
   AX=(u8)(start+r-has) with AH=(has+cnt+1)>>8 left over from the range check;
   else r==1 -> (*pagep)--, else (*pagep)++, and loop.
   FIX (hunt2 W6 root cause, port bug): the arr[0]/arr[9] segment words are
   DS in the original (8c 5e ce / 8c 5e f2 at 4f37:13d1/13d9); an earlier
   reconstruction pinned them to SS (mov ax,ss). SS != DS in this program
   (the stack is not in DGROUP), so the port's header/footer entries pointed
   into the stack/overlay segment and the list renderer ellipsized whatever
   bytes lived there -- the timing-dependent "Error 4" trap in the property
   browser. Corrected to get_ds (8c d8). See CHANGES.md. */
#include "ghidra.h"
#include "regmirror.h"
extern void FN f_4f37_0f29(void);
u16 get_ds(void);
#pragma aux get_ds = 0x8c 0xd8 value [ax] modify exact [ax];
void set_ax_v(u16 v);
#pragma aux set_ax_v = "" parm [ax] modify exact [];
void set_dx_v(u16 v);
#pragma aux set_dx_v = "" parm [dx] modify exact [];
u32 rdl_list(u16 byteoff);
#pragma aux rdl_list = 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x07 0x26 0x8b 0x57 0x02 parm [ax] value [dx ax] modify exact [ax bx dx es];
void ss_copy_one(u16 srcbyteoff);
#pragma aux ss_copy_one = 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0x8a 0x5e 0xfe 0xb7 0x00 0x8a 0x4e 0xfb 0xb5 0x00 0x03 0xd9 0xc1 0xe3 0x02 0x8d 0x4e 0xcc 0x03 0xd9 0x36 0x89 0x47 0x02 0x36 0x89 0x17 parm [ax] modify exact [ax bx cx dx es];
void push_imm0(void);
#pragma aux push_imm0 = 0x6a 0x00 modify exact [sp];
void push_p4c(void);
#pragma aux push_p4c = 0xff 0x76 0xf6 modify exact [sp];
void push_p3c(void);
#pragma aux push_p3c = 0xff 0x76 0xf4 modify exact [sp];
void push_n(void);
#pragma aux push_n = 0xff 0x76 0x0a modify exact [sp];
void push_listseg(void);
#pragma aux push_listseg = 0xff 0x76 0x08 modify exact [sp];
void push_listoff(void);
#pragma aux push_listoff = 0xff 0x76 0x06 modify exact [sp];
void push_mode_ax(void);
#pragma aux push_mode_ax = 0x8a 0x46 0xfa 0xb4 0x00 0x50 modify exact [ax sp];
void push_total_ax(void);
#pragma aux push_total_ax = 0x8a 0x46 0xf9 0xb4 0x00 0x50 modify exact [ax sp];
void push_ss_base(void);
#pragma aux push_ss_base = 0x16 0x8d 0x46 0xcc 0x50 modify exact [ax sp];
void ld_ax_p4c(void);
#pragma aux ld_ax_p4c = 0x8b 0x46 0xf6 modify exact [ax];
u32 get_dxax(void);
#pragma aux get_dxax = value [dx ax] modify exact [];
u8 get_al(void);
#pragma aux get_al = value [al] modify exact [];
void cleanup12(void);
#pragma aux cleanup12 = 0x83 0xc4 0x0c modify exact [sp];
void set_es_list(void);
#pragma aux set_es_list = 0x8e 0x46 0x08 modify exact [];
void set_es_pg(void);
#pragma aux set_es_pg = 0x8e 0x46 0x12 modify exact [];
void set_bx_pg(void);
#pragma aux set_bx_pg = 0x8b 0x5e 0x10 modify exact [];
void set_bx_last(void);
#pragma aux set_bx_last = 0x8a 0x46 0xfe 0xb4 0x00 0x8a 0x4e 0xfd 0xb5 0x00 0x03 0xc1 0x48 0xc1 0xe0 0x02 0x8d 0x5e 0xcc 0x03 0xd8 modify exact [ax bx cx];
void set_cx_base(void);
#pragma aux set_cx_base = 0x8d 0x4e 0xcc modify exact [cx];
void set_ax_result(void);
#pragma aux set_ax_result = 0x8a 0x46 0xfc 0x02 0x46 0xff 0x2a 0x46 0xfe 0x8a 0x5e 0xfe 0xb7 0x00 0x02 0x5e 0xfd 0x80 0xd7 0x00 0x43 0x8a 0xe7 modify exact [ax bx];
struct frame {
  u32 arr[10];   /* bp-0x34..bp-0xd */
  u16 p3c;       /* bp-0xc */
  u16 p4c;       /* bp-0xa */
  u8 unused;     /* bp-8 */
  u8 total;      /* bp-7 */
  u8 mode;       /* bp-6 */
  u8 i;          /* bp-5 */
  u8 start;      /* bp-4 */
  u8 cnt;        /* bp-3 */
  u8 has;        /* bp-2 */
  u8 r;          /* bp-1 */
};
u32 FN x_4f37_1398(volatile void FAR * FAR *list, volatile int n, volatile int p3, volatile int p4, volatile u8 FAR * volatile pagep)
{
  volatile struct frame L;
  (void)list;
  L.p4c = (u16)p4; L.p3c = (u16)p3;
  rm_set_dx(L.p3c);
  if (n < 10) {
    push_imm0(); push_p4c(); push_p3c(); push_n(); push_listseg(); push_listoff();
    ld_ax_p4c();
    f_4f37_0f29();
    cleanup12();
    return get_dxax();
  }
  for (;;) {
    ((volatile u16 *)&L.arr[0])[0] = 0x5db9;
    ((volatile u16 *)&L.arr[0])[1] = get_ds();
    ((volatile u16 *)&L.arr[9])[0] = 0x5dc2;
    ((volatile u16 *)&L.arr[9])[1] = get_ds();
    if (*pagep == 0) {
      L.has = 0; L.start = 0; L.cnt = 9; L.mode = 2; L.total = 10;
    } else if ((int)(*pagep * 8 + 8) < n) {
      L.has = 1; L.start = (u8)((u8)(*pagep * 8) + 1); L.cnt = 8; L.mode = 3; L.total = 10;
    } else {
      L.has = 1; L.start = (u8)((u8)(*pagep * 8) + 1);
      L.cnt = (u8)((u8)n - L.start); L.mode = 1; L.total = (u8)(L.cnt + 1);
    }
    for (L.i = 0; L.i < L.cnt; L.i++)
      ss_copy_one((u16)((L.start + L.i) * 4));
    if (L.cnt) set_es_list();
    else { set_es_pg(); set_bx_pg(); }
    push_mode_ax(); push_p4c(); push_p3c(); push_total_ax(); push_ss_base();
    f_4f37_0f29();
    cleanup12();
    L.r = get_al();
    if (L.r == 0) { set_ax_v(0); return get_dxax(); }
    if (L.r == 0xfe) { set_ax_v(L.r); return get_dxax(); }
    if ((L.has + 1 <= L.r) && (L.r < L.has + L.cnt + 1)) {
      set_dx_v(L.r); set_ax_result();
      return get_dxax();
    }
    set_dx_v(L.r);
    if (L.r == 1) (*pagep)--;
    else (*pagep)++;
  }
}
