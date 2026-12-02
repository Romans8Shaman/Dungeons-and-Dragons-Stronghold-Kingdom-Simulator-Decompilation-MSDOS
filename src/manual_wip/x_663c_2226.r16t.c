/* sks: ret=al near=0 */
/* r16t: unit k (byte; 0xff = none) has its byte 0x3f clear in the s_117a far-pointer
   table: returns 1, else 0 (also 0 for k = 0xff). Callers read AL only (retuse). */
#include "ghidra.h"
extern char FAR s_117a[];
u8 FN x_663c_2226(int k)
{
  u8 c = (u8)k;
  if (c == 0xff) return 0;
  return (((u8 FAR* FAR*)s_117a)[c])[0x3f] == 0;
}
