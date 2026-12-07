/* sks: ret=dxax near=0 */
/* Hand-fix: read one line from file fd with f_0000_0d07 (RTL read, 1 byte at a time): returns the
   first byte, after skipping to the '\n' (0x0a); 0 if a read fails.
   Register mirror: the original loads SI = fd once, pushes SI as the fd argument at every call,
   and never touches DX/AH itself -- the returned DX and AH are exactly the last read call's
   leftovers (on the int-21 path the callee leaves DX = the buffer offset it loaded via lds, so
   the buffers must sit at [bp-1] (first byte) and [bp-2] (skip byte) in a sub sp,2 frame).
   Watcom's C codegen used DX for the buffer lea (poisoning DX on the callee's error path, where
   DX passes through) and zeroed AH on the success return, so the calls are made with byte
   helpers that replicate the original's exact push sequence (1, SS, buf, SI) in the caller's
   frame, and the exits set only AL. The single volatile u16 local 'pair' occupies [bp-2]:
   its high byte is the [bp-1] first-byte buffer, its low byte the [bp-2] skip buffer. */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FN f_0000_0d07();
/* mov ax,1; push ax; push ss; lea ax,[bp-1]; push ax; push si */
void push_first(void);
#pragma aux push_first = 0xb8 0x01 0x00 0x50 0x16 0x8d 0x46 0xff 0x50 0x56 modify exact [ax sp];
/* mov ax,1; push ax; push ss; lea ax,[bp-2]; push ax; push si */
void push_next(void);
#pragma aux push_next = 0xb8 0x01 0x00 0x50 0x16 0x8d 0x46 0xfe 0x50 0x56 modify exact [ax sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
/* mov al,0 -- AH/DX stay as the failed read left them */
u32 exit_fail(void);
#pragma aux exit_fail = 0xb0 0x00 value [dx ax] modify exact [ax];
/* mov al,[bp-1] -- AH/DX stay as the last read left them */
u32 exit_ok(void);
#pragma aux exit_ok = 0x8a 0x46 0xff value [dx ax] modify exact [ax];
u32 FN x_5176_01cc(volatile int fd)
{
  volatile u16 pair;
  rm_save_si();
  rm_set_si((u16)fd);
  push_first();
  if ((u16)f_0000_0d07() != 1) { drop8(); rm_rest_si(); return exit_fail(); }
  drop8();
  do {
    push_next();
    if ((u16)f_0000_0d07() != 1) { drop8(); rm_rest_si(); return exit_fail(); }
    drop8();
  } while (((volatile u8 *)&pair)[0] != 0x0a);
  rm_rest_si();
  return exit_ok();
}
