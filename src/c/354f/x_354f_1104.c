/* sks: ret=dxax near=0 */
/* x_354f_1104 true-C rewrite: read one text line from
   handle fd into a 0x50-byte local buffer, one byte at a
   time with f_0000_0d07(fd, &buf[i], 1), up to 0x4f
   bytes: stop at end of data (result != 1) or LF; CR is
   dropped (overwritten by the next byte). A first byte
   0x1a (EOF mark) gives an empty line. Empty line ->
   NULL; else a copy: f_1337_0043(len + 1) (alloc) then
   f_0000_2d31(copy, buf) (strcpy), returning its result.
   Register mirror: fd in DI, the counter mirrored into
   SI before each read (regmirror pin). Frame contract:
   buf must sit at [bp-0x50] (the callee reads the offset
   back out of the pointer), so the counter is a field of
   the buffer struct BELOW buf, the result is returned
   straight from DX:AX, and no other frame local exists -
   a register counter made Watcom save SI above the
   buffer, and a counter read through rm_get_si() inside
   the address expression let Watcom use SI as its
   address vehicle. What is new vs the hybrid: the
   calls are plain C - his push_read_args / push_buf /
   rd_bi / clr_bi helpers are gone. */
#include "ghidra.h"
#include "regmirror.h"
extern int FN f_0000_0d07();
extern u32 FN f_1337_0043();
extern void FAR * FN f_0000_2d31();
u32 rd_dxax(void);    /* (reads DX:AX) */
#pragma aux rd_dxax = "" value [dx ax] modify exact [];
void set_ax(u16 v);   /* (loads AX: the original's lea
   ax,[bp-0x50] leaves AX = the buffer base at each read
   call, and the callee leaks entry AL into its int-21h
   state) */
#pragma aux set_ax = "" parm [ax] modify exact [ax];
/* the function itself may clobber SI/DI (they are managed
   by the regmirror save/pin/restore), so Watcom must not
   save them above the buffer */
#pragma aux x_354f_1104 "_*" value [dx ax] modify [ax bx cx dx si di];
void FAR * FN x_354f_1104(int fd)
{
  volatile struct { char buf[0x50]; } L;
  int i;
  rm_save_sidi();
  rm_set_di(fd);
  i = 0;
  while (i < 0x4f) {
    int n;
    rm_set_si((u16)i);
    set_ax((u16)(char NP *)L.buf);
    n = f_0000_0d07(fd, (void FAR*)&L.buf[i], 1);
    if (n != 1) break;
    if (L.buf[i] == 0xa) break;
    if (L.buf[i] == 0xd) continue;
    i = i + 1;
  }
  if (L.buf[0] == 0x1a) i = 0;
  L.buf[i] = 0;
  if (i == 0) {
    rm_rest_sidi();
    return 0;
  }
  f_0000_2d31(f_1337_0043((long)(i + 1)), (void FAR*)L.buf);
  rm_rest_sidi();
  return (void FAR *)rd_dxax();
}
