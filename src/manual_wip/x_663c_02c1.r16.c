/* sks: ret=al near=0 */
#include "ghidra.h"
extern char FAR s_095d[];
#define S095d(x) (((u8 FAR*)s_095d)[(u16)(x)])
extern u8 FAR g_74ac;               /* last chosen side */
extern u8 FAR * volatile FAR g_908e; /* far array of 0x37-byte records */
extern volatile u16 FAR g_9097;      /* record count */
extern int FN f_1379_0043();

/* Finds the record at map cell (key, y): prefers one owned by side 'want', then one owned
   by the last chosen side (g_74ac), else the last valid one; *idx gets its index and
   *mixed is set when several sides share the cell. Records whose kind has the 0x26d6 flag
   abort with 0. On success g_74ac takes the record's side and the result is the bit
   1 << (kind's 0x271c byte). */
u8 FN x_663c_02c1(int key, int y, uint FAR *idx, u8 FAR *mixed, char want)
{
  uint i, alt, last;
  uint prev;

  *mixed = 0;
  key = f_1379_0043(key);
  *idx = 0xffff;
  alt = 0xffff;
  last = 0xffff;
  prev = 0xffff;
  for (i = 0; i < g_9097; i++) {
    if (f_1379_0043(*(int FAR*)(g_908e + i * 0x37)) != key) continue;
    if (*(int FAR*)(g_908e + i * 0x37 + 2) != y) continue;
    if (S095d((uint)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6) != 0) return 0;
    if (S095d((uint)g_908e[i * 0x37 + 0xd] * 0x95 + 0x271c) == 0xff) continue;
    if (g_908e[i * 0x37 + 0x1a] == 0xff) continue;
    if ((char)g_908e[i * 0x37 + 0x1a] == want) *idx = i;
    else if (g_908e[i * 0x37 + 0x1a] == g_74ac) alt = i;
    last = i;
    if (prev != 0xffff && g_908e[last * 0x37 + 0x1a] != prev) *mixed = 1;
    prev = g_908e[last * 0x37 + 0x1a];
  }
  if (*idx == 0xffff) {
    if (alt != 0xffff) *idx = alt;
    else if (last != 0xffff) *idx = last;
    else return 0;
  }
  g_74ac = g_908e[*idx * 0x37 + 0x1a];
  return (u8)(1 << (S095d((uint)g_908e[*idx * 0x37 + 0xd] * 0x95 + 0x271c) & 0x1f));
}
