/* sks: ret=dxax near=0 */
/* r16z: read one text line from handle fd into a 0x50-byte local buffer, one byte at a time
   with f_0000_0d07(fd, &buf[i], 1) (read), up to 0x4f bytes: stop at end of data (result != 1) or
   LF; CR is dropped (overwritten by the next byte). A first byte 0x1a (EOF mark) gives an empty
   line. Empty line -> NULL; else a copy: f_1337_0043(len + 1) (alloc) then f_0000_2d31(copy, buf)
   (strcpy), returning its result. Register mirror: fd in DI, i in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern int FN f_0000_0d07();
extern u32 FN f_1337_0043();
extern void FAR * FN f_0000_2d31();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
/* the original's argument pushes: push 1; push ss; lea ax,[bp-0x50]; mov dx,si; add dx,ax;
   push dx; push di  (read(fd, &buf[i], 1)) and push ss; lea ax,[bp-0x50]; push ax (buf) */
void push_read_args(void);
#pragma aux push_read_args = 0x6a 0x01 0x16 0x8d 0x46 0xb0 0x8b 0xd6 0x03 0xd0 0x52 0x57 modify exact [sp ax dx];
void push_buf(void);
#pragma aux push_buf = 0x16 0x8d 0x46 0xb0 0x50 modify exact [sp ax];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x04 modify exact [sp];
/* buf[i] with i in SI, as the original addresses it ([bp+si-0x50]) */
char rd_bi(void);
#pragma aux rd_bi = 0x8a 0x42 0xb0 value [al] modify exact [al];
void clr_bi(void);
#pragma aux clr_bi = 0xc6 0x42 0xb0 0x00 modify exact [];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x08 modify exact [sp];
#define SI rm_get_si()
void FAR * FN x_354f_1104(int fd)
{
  volatile struct { char buf[0x50]; } L;
  void FAR *r;
  rm_save_sidi();
  rm_set_di(fd);
  rm_set_si(0);
  while ((int)SI < 0x4f) {
    int n;
    push_read_args();
    n = f_0000_0d07();
    drop4();
    if (n != 1) break;
    if (rd_bi() == 0xa) break;
    if (rd_bi() == 0xd) continue;
    inc_si();
  }
  if (L.buf[0] == 0x1a) rm_set_si(0);
  clr_bi();
  if (SI == 0) r = 0;
  else {
    u32 m;
    push_buf();
    m = f_1337_0043((long)(int)(SI + 1));
    r = f_0000_2d31(m);   /* (copy, buf): buf already pushed */
    drop2();
  }
  rm_rest_sidi();
  return r;
}
