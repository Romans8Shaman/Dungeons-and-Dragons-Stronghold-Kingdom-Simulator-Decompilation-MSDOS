/* sks: ret=ax near=0 args=--plant p0=3a00-3aff */
/* r16z: change drive: when f_0000_0865(path) returns 0 and path starts with a letter and
   ':', select drive toupper(letter) - 'A' (f_0000_09a2). toupper is f_0000_0e30 (sign-extended
   char); the upper-cased letter is the byte local at bp-1, as in the original.
   Test: the path's first word is planted as a random character followed by ':'. */
#include "ghidra.h"
extern int FN f_0000_0865();
extern int FN f_0000_0e30();
extern void FN f_0000_09a2();
/* les bx,[bp+6]; mov al,es:[bx] */
char p0(void);
#pragma aux p0 = 0xc4 0x5e 0x06 0x26 0x8a 0x07 value [al] modify exact [al bx es];
/* les bx,[bp+6]; mov bl,es:[bx+1]  (AX kept: it is the return value on the early-out path) */
char p1(void);
#pragma aux p1 = 0xc4 0x5e 0x06 0x26 0x8a 0x5f 0x01 value [bl] modify exact [bx es];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
#pragma disable_message(202)
u16 FN x_2463_016c(char FAR *path)
{
  volatile char v[2];                 /* c = v[1] at bp-1 */
  if (f_0000_0865(path)) goto out;
  v[1] = (char)f_0000_0e30((int)p0());
  if (p1() != ':' || v[1] < 'A' || v[1] > 'Z') goto out;
  f_0000_09a2(f_0000_0e30((int)v[1]) - 'A');
out:
  return rd_ax();
}
