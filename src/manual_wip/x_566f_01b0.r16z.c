/* sks: ret=void near=0 */
/* r16z: sort a build menu of n entries (item ids `ids`, names `names`) by cost: the cost
   of an id is word +0x125 of its type record s_095d + f_566f_05ac(id) * 0x27; whenever a later
   entry costs less than entry i, swap the two (id and name) and take the new cost. Then mark each
   name's first char: 0x40 (can build) if its cost <= f_13f1_002f(side) (the side's money, 32-bit
   signed) and f_566f_003d(type, side), else 0x25.
   Register mirror (src/regmirror.h): i and j live in SI and DI as in the original, and the
   locals are one struct laid out like the original's 0x0c-byte frame (key, name, temp name,
   temp id), so a write through a stray pointer into the stack hits the same thing; the swap of two entries
   (ids through L.tw, names through L.tp) is a helper. */
#include "ghidra.h"
#include "regmirror.h"
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
extern char FAR s_095d[];
extern u8 FN f_566f_05ac();
extern u8 FN f_566f_003d();
extern s32 FN f_13f1_002f();
#define COST(id) (*(u16 FAR*)(s_095d + (u16)f_566f_05ac((u8)(id)) * 0x27 + 0x125))
/* Swap entries SI and DI of ids (via the temp word at [bp-2]) and of names (via the temp pointer
   at [bp-6]), as the original does; leaves AX:DX = the temp pointer like it. */
void swap_si_di(void);
#pragma aux swap_si_di = 0x8b 0xc7 0xd1 0xe0 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x07 0x89 0x46 0xfe \
  0x8b 0xc6 0xd1 0xe0 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x07 0x8b 0xd7 0xd1 0xe2 0xc4 0x5e 0x06 0x03 0xda 0x26 0x89 0x07 \
  0x8b 0xc6 0xd1 0xe0 0xc4 0x5e 0x06 0x03 0xd8 0x8b 0x46 0xfe 0x26 0x89 0x07 \
  0x8b 0xc7 0xd1 0xe0 0xd1 0xe0 0xc4 0x5e 0x0a 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0x89 0x46 0xfc 0x89 0x56 0xfa \
  0x8b 0xc6 0xd1 0xe0 0xd1 0xe0 0xc4 0x5e 0x0a 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0x52 0x50 0x8b 0xc7 0xd1 0xe0 0xd1 0xe0 0xc4 0x5e 0x0a 0x03 0xd8 0x58 0x5a 0x26 0x89 0x47 0x02 0x26 0x89 0x17 \
  0x8b 0xc6 0xd1 0xe0 0xd1 0xe0 0xc4 0x5e 0x0a 0x03 0xd8 0x8b 0x46 0xfc 0x8b 0x56 0xfa 0x26 0x89 0x47 0x02 0x26 0x89 0x17 modify exact [ax bx dx es];
/* L.nm = names[SI] (L.nm is at [bp-0ah]) */
void nm_si(void);
#pragma aux nm_si = 0x8b 0xc6 0xd1 0xe0 0xd1 0xe0 0xc4 0x5e 0x0a 0x03 0xd8 0x26 0x8b 0x47 0x02 \
  0x26 0x8b 0x17 0x89 0x46 0xf8 0x89 0x56 0xf6 modify exact [ax bx dx es];
#define I rm_get_si()
#define J rm_get_di()
void FN x_566f_01b0(u16 FAR * volatile ids, char FAR * FAR * volatile names, volatile int n, volatile u8 side)
{
  volatile struct { u16 key; char FAR *nm; char FAR *tp; u16 tw; } L;
  s32 m;
  rm_save_sidi();
  for (rm_set_si(0); (int)I < n - 1; inc_si()) {
    L.key = COST(ids[I]);
    for (rm_set_di(I + 1); (int)J < n; inc_di()) {
      if (COST(ids[J]) < L.key) {
        swap_si_di();
        L.key = COST(ids[I]);
      }
    }
  }
  for (rm_set_si(0); (int)I < n; inc_si()) {
    L.key = COST(ids[I]);
    nm_si();
    m = f_13f1_002f(side);
    if ((s32)(u32)L.key <= m && f_566f_003d(f_566f_05ac((u8)ids[I]), side) != 0)
      *L.nm = 0x40;
    else
      *L.nm = 0x25;
  }
  rm_rest_sidi();
}

/* PARKED r16z (2nd try): register mirror (i/j in SI/DI) and the original's 0x0c-byte frame
   layout (key -0c, name -0a, temp name -06, temp id -02; checked with wdis); swap is a helper.
   Deep 229/0 (cov 98.6), but default 267/1: args ids=000a:0e73, names=8000:8800, n=56 - the
   original returns with SI=27, DI=56 (its saved SI/DI overwritten?) and stops its second loop
   early, ours runs on and returns the entry SI/DI. Looks like a write through a random name
   pointer into the stack that lands differently, but the frames now match; not explained. */
