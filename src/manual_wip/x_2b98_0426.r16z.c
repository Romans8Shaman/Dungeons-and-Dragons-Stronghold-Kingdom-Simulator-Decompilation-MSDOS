/* sks: ret=al near=0 */
/* Hand port (2026-12-09 continuation) of x_2b98_0426 (2b98:0426,
   1304 B): search for a usable item for the record at rec.
   Fast path: if rec byte +0x21 < rec byte +0x22 (unsigned),
   (rec word +0x2b & 0x820) == 0 and (word at (far ptr at rec+0x1d)
   + 0x3c & 0x20) == 0, then *out = p3 + 1 and return 1.
   Otherwise sweep a coordinate di from a to c (step dir = +1 when
   rec byte +0xf == 0, else -1), where a and c are computed from
   the sub-record Q = far ptr at rec+0x1d, E = far ptr at
   (far ptr at rec+0x13) + rec byte +0x12 * 4, and rec words +0/+2:
     base = clamp(rec word +2 >> 1, 0, 9) (arithmetic shift);
     dir>0: a = ((Q byte +0x1b sext + E word +0x17 + rec word +0)
                 >> 1) - 1;  c = a + ((Q+0x1c sext - Q+0x1b sext) >> 1);
     dir<0: a = ((-Q+0x1b sext - E word +0x17 + rec word +0) >> 1) + 1;
            c = a - ((Q+0x1c sext - Q+0x1b sext) >> 1);
     a and c are clamped to [0, 0x68].
   For each di, for j = 0..(Q byte +0x1d sext >> 1), for e in
   {-1} (j == 0) or {-1, +1} (j > 0): cand = base + j*e; skip
   unless 0 <= cand < 10. Table A cell = s_0726[cand*0x69 + di +
   0x8fa], table B cell = s_0726[cand*0x69 + di + 0x4e0]; a cell k
   passes when k != 0, k <= g_8ffe, s_0726[k*0x34-0x13] <
   s_0726[k*0x34-0x12] (unsigned), s_0726[k*0x34-5] == rec byte
   +0x2f, the far ptr at s_0726 + k*0x34 - 0x17 points at a byte
   equal to rec byte +0x2f, and (its word +0x3c & 0x20) == 0.
   Table A first: on a pass, *out = cell, and if f_2b98_00b7(out)
   returns nonzero and the (possibly changed) *out kind still has
   s_0726[k2*0x34-0x13] < s_0726[k2*0x34-0x12] and (word at
   s_0726 + k2*0x34 - 9 & 0x820) == 0, return the A cell. Table B:
   on a pass, *out = cell and return it. Nothing found: *out = 0,
   return 0. The Ghidra auto attempt scored 374/26 default; its
   fast-path far-pointer handling was mangled (it conflated the
   record pointer with the s_0726 base), so this port is written
   from the disassembly with real far pointers throughout. */
#include "ghidra.h"
extern char FAR s_0726[];
extern u8 FAR g_8ffe;
extern u8 FN f_2b98_00b7(u8 FAR *out);
#define SB(o) (*(u8 FAR*)(s_0726 + (u16)(o)))
#define RECB(p, o) (*(u8 FAR*)((u8 FAR*)(p) + (o)))
#define RECW(p, o) (*(s16 FAR*)((u8 FAR*)(p) + (o)))
#define PTRAT(p, o) (*(u8 FAR * FAR*)((u8 FAR*)(p) + (o)))

u8 FN x_2b98_0426(u8 FAR *rec, u8 FAR *out, u8 p3)
{
  u8 FAR *Q, FAR *T1, FAR *E, FAR *P;
  int base, a, c, j, di, cand;
  s8 dir, e;
  u8 c1, cell, k2;
  Q = PTRAT(rec, 0x1d);
  if (RECB(rec, 0x21) < RECB(rec, 0x22)
      && (RECW(rec, 0x2b) & 0x820) == 0
      && (*(u16 FAR*)(Q + 0x3c) & 0x20) == 0) {
    *out = (u8)(p3 + 1);
    return 1;
  }
  c1 = RECB(rec, 0x2f);
  T1 = PTRAT(rec, 0x13);
  E = *(u8 FAR * FAR*)(T1 + (u16)(RECB(rec, 0x12) * 4));
  base = RECW(rec, 2) >> 1;
  if (base < 0) base = 0;
  if (base > 9) base = 9;
  if ((s8)RECB(rec, 0xf) == 0) {
    dir = 1;
    a = (((int)(s8)RECB(Q, 0x1b) + RECW(E, 0x17) + RECW(rec, 0)) >> 1) - 1;
    c = a + (((int)(s8)RECB(Q, 0x1c) - (int)(s8)RECB(Q, 0x1b)) >> 1);
  } else {
    dir = -1;
    a = ((-(int)(s8)RECB(Q, 0x1b) - RECW(E, 0x17) + RECW(rec, 0)) >> 1) + 1;
    c = a - (((int)(s8)RECB(Q, 0x1c) - (int)(s8)RECB(Q, 0x1b)) >> 1);
  }
  if (a < 0) a = 0;
  if (c < 0) c = 0;
  if (a >= 0x69) a = 0x68;
  if (c >= 0x69) c = 0x68;
  di = a;
  while (di != c) {
    j = 0;
    while (j <= ((int)(s8)RECB(Q, 0x1d) >> 1)) {
      e = -1;
      for (;;) {
        cand = base + j * (int)e;
        if (0 <= cand && cand < 10) {
          cell = SB(cand * 0x69 + di + 0x8fa);
          if (cell != 0 && cell <= g_8ffe
              && SB(cell * 0x34 - 0x13) < SB(cell * 0x34 - 0x12)
              && SB(cell * 0x34 - 5) == c1) {
            P = *(u8 FAR * FAR*)(s_0726 + (u16)(cell * 0x34 - 0x17));
            if (P[0] == c1 && (*(u16 FAR*)(P + 0x3c) & 0x20) == 0) {
              *out = cell;
              if (f_2b98_00b7(out) != 0) {
                k2 = *out;
                if (SB(k2 * 0x34 - 0x13) < SB(k2 * 0x34 - 0x12)
                    && (*(u16 FAR*)(s_0726 + (u16)(k2 * 0x34 - 9)) & 0x820) == 0)
                  return cell;
              }
            }
          }
          cell = SB(cand * 0x69 + di + 0x4e0);
          if (cell != 0 && cell <= g_8ffe
              && SB(cell * 0x34 - 0x13) < SB(cell * 0x34 - 0x12)
              && SB(cell * 0x34 - 5) == c1) {
            P = *(u8 FAR * FAR*)(s_0726 + (u16)(cell * 0x34 - 0x17));
            if (P[0] == c1 && (*(u16 FAR*)(P + 0x3c) & 0x20) == 0) {
              *out = cell;
              return cell;
            }
          }
        }
        e = (s8)(e + 2);
        if (!((e <= 1 && j != 0) || (e == -1 && j == 0))) break;
      }
      j++;
    }
    di += (int)dir;
  }
  *out = 0;
  return 0;
}
