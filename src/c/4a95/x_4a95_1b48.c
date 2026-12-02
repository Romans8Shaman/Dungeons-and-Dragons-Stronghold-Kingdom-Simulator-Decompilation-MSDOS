/* sks: ret=void near=0 */
/* r16: counts down unit k's timer (word 0x5e) if the unit is active (byte 0x3f); when it
   reaches 0 with flag 1 of byte 0x5d set, reloads it with 10 and clears the flag. */
#include "ghidra.h"
extern char FAR s_117a[];
#define U (((u8 FAR* volatile FAR*)s_117a)[k])
void FN x_4a95_1b48(int k)
{
  if (U[0x3f] == 0 || *(int FAR*)(U + 0x5e) == 0) return;
  (*(int FAR*)(U + 0x5e))--;
  if ((U[0x5d] & 1) && *(int FAR*)(U + 0x5e) == 0) {
    *(int FAR*)(U + 0x5e) = 10;
    U[0x5d] &= 0xfe;
  }
}
