/* sks: ret=void near=0 */
/* r16z: sort a build menu of n entries (item ids `ids`, names `names`) by cost: the cost
   of an id is word +0x125 of its type record s_095d + f_566f_05ac(id) * 0x27; whenever a later
   entry costs less than entry i, swap the two (id and name) and take the new cost. Then mark each
   name's first char: 0x40 (can build) if its cost <= f_13f1_002f(side) (the side's money, 32-bit
   signed) and f_566f_003d(type, side), else 0x25. */
#include "ghidra.h"
extern char FAR s_095d[];
extern u8 FN f_566f_05ac();
extern u8 FN f_566f_003d();
extern s32 FN f_13f1_002f();
#define COST(id) (*(u16 FAR*)(s_095d + (u16)f_566f_05ac((u8)(id)) * 0x27 + 0x125))
void FN x_566f_01b0(u16 FAR *ids, char FAR * FAR *names, int n, u8 side)
{
  volatile u16 key;
  char FAR * volatile nm;
  char FAR * volatile tp;
  volatile u16 tw;
  int i, j;
  for (i = 0; i < n - 1; i++) {
    key = COST(ids[i]);
    for (j = i + 1; j < n; j++) {
      if (COST(ids[j]) < key) {
        tw = ids[j];
        ids[j] = ids[i];
        ids[i] = tw;
        tp = names[j];
        names[j] = names[i];
        names[i] = tp;
        key = COST(ids[i]);
      }
    }
  }
  for (i = 0; i < n; i++) {
    key = COST(ids[i]);
    nm = names[i];
    if ((s32)(u32)key <= f_13f1_002f(side) && f_566f_003d(f_566f_05ac((u8)ids[i]), side) != 0)
      *nm = 0x40;
    else
      *nm = 0x25;
  }
}
/* PARKED r16z: deep 229/0/171; default 267/1/132: the one DIFF is a name-mark write through a random pointer into the stack (the original's run ends early, ours goes on); Watcom's frame is 0x18 bytes vs the original's 0x0c, so the aliased write lands differently. Next: shrink the frame to 0x0c. */
