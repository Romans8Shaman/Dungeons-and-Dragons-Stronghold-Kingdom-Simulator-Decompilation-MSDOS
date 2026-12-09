/* sks: ret=dxax near=0 */
/* x_5176_01cc true-C rewrite attempt - PARKED
   (PROGRESS part 79). The draft below replaces
   the push-sequence helpers with plain C calls and
   fails the smoke 20/20: first DIFF ('dx', 0, 65271) -
   Watcom forms the stack-buffer pointer with
   lea dx,[bp-1] / lea dx,[bp-2] and pushes DX, so DX at
   the call is the buffer offset where the original (which
   leas into AX) leaves entry DX untouched; on the
   callee's error path DX passes through into the returned
   DX:AX, so the poisoning is directly observable. Passing
   the pointer via a far-pointer local only moves the
   problem (the fd push then leaves AX = fd where the
   original has AX = 1, and this callee family leaks entry
   AL into its int-21h state - part 76). The two 10-byte
   push helpers are therefore load-bearing, and with them
   plus the exit primitives the helper share cannot fall
   under the 30% audit line. The hybrid stays
   official. Original draft header follows.
   x_5176_01cc true-C rewrite attempt: read one line from
   file fd with f_0000_0d07 (RTL read, 1 byte at a time):
   returns the first byte, after skipping to the '\n'
   (0x0a); 0 if a read fails. Register mirror: SI = fd for
   every call; the returned DX and AH are exactly the last
   read call's leftovers (the function never touches DX/AH
   itself), so the exits still set only AL via the
   2-3 byte exit primitives, and the buffers must sit at
   [bp-1] (first byte) and [bp-2] (skip byte) in a sub sp,2
   frame - the single volatile u16 local 'pair' occupies
   [bp-2], its high byte is the [bp-1] buffer, its low byte
   the [bp-2] buffer. What is new vs the hybrid: the
   calls themselves are plain C (his 10-byte push-sequence
   helpers are gone); the screens judge whether Watcom's
   call codegen keeps DX and AX as the original leaves
   them at each call. */
#include "ghidra.h"
#include "regmirror.h"
extern u32 FN f_0000_0d07();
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
  if ((u16)f_0000_0d07((u16)fd, (void FAR*)&((volatile u8 *)&pair)[1], 1) != 1) { rm_rest_si(); return exit_fail(); }
  do {
    if ((u16)f_0000_0d07((u16)fd, (void FAR*)&((volatile u8 *)&pair)[0], 1) != 1) { rm_rest_si(); return exit_fail(); }
  } while (((volatile u8 *)&pair)[0] != 0x0a);
  rm_rest_si();
  return exit_ok();
}
