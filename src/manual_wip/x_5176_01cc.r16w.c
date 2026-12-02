/* sks: ret=dxax near=0 */
/* r16w: read one line from file fd with f_0000_0d07 (RTL read, 1 byte at a time): returns the
   first byte, after skipping to the '\n' (0x0a); 0 if a read fails. The address is taken, so AH/DX
   are reproduced: DX is the last read's DX; AH is 0 on success, else the failed read's AH. */
#include "ghidra.h"
extern u32 FN f_0000_0d07();
u32 FN x_5176_01cc(int fd)
{
  u8 first, c;
  u32 r = f_0000_0d07(fd, (u8 FAR*)&first, 1);
  if ((u16)r != 1) return r & 0xffffff00UL;
  do {
    r = f_0000_0d07(fd, (u8 FAR*)&c, 1);
    if ((u16)r != 1) return r & 0xffffff00UL;
  } while (c != 0x0a);
  return (r & 0xffff0000UL) | first;
}
