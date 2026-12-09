/* sks: ret=void near=0 */
/* sks:456d:1005 nargs=4 ret=void */
/* x_456d_1005: map-cell update with neighbour propagation.
 * Hand port from the disassembly, following the Ghidra auto
 * structure (verified against the disassembly at the prologue,
 * the f_1342_0034 call, every descriptor-flag gate, the
 * g_8a09 plane accesses and the tail). x = [bp+6] (SI),
 * y = [bp+8] (DI); nk = byte [bp+0xa], p4 = byte [bp+0xc].
 * id (word [bp-4]) = *(g_8a0d + x*0x78 + y*2); kind (byte
 * [bp-5]) = byte at g_8995 + id*9; res (word [bp-2]) =
 * f_1342_0034(x, y, nk, p4). Descriptors: D3 = s_095d +
 * nk*0x27 (the new kind), DB = s_095d + kind*0x27 (the
 * existing kind); byte +0x11e flags, byte +0x11a class, word
 * +0x121, byte +0x133, word +0x12e. The map plane is the far
 * pointer g_8a09, cells at y*0x128 + x*2 (+ neighbour
 * offsets). Descriptor bytes are re-read through the pointers
 * at every test, as the original reloads them. */
#include "ghidra.h"

extern char FAR s_095d[];
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern u16 FAR * volatile FAR g_8a09;
extern u8 FAR g_91e2;
extern u8 FAR g_92c6;
extern int FN f_1342_0034();
extern int FN f_13b6_0020();
extern int FN f_13f1_0025();
extern int FN f_456d_0aba();
extern int FN f_456d_0f39();
extern int FN f_456d_2e4c();

#define P32(v) ((u8 FAR*)MK_FP((u16)((v) >> 16), (u16)(v)))
#define DESC(k) ((u8 FAR*)(s_095d + (u16)((u16)(k) * 0x27)))
#define DB(off) (*(u8 FAR*)(db + (off)))
#define D3B(off) (*(u8 FAR*)(d3 + (off)))
#define DBW(off) (*(u16 FAR*)(db + (off)))
#define D3W(off) (*(u16 FAR*)(d3 + (off)))
#define PL(off) (*(u16 FAR*)((u8 FAR*)g_8a09 + (u16)(base + (off))))
#define REC3(i) (*(u8 FAR*)(P32(g_8995) + (u16)((i) * 9) + 3))

void FN x_456d_1005(int x, int y, int nk, int p4)
{
  int id;
  int res;
  u8 kind;
  u8 FAR *d3;
  u8 FAR *db;
  u16 base;

  nk = (u8)nk; p4 = (u8)p4;
  id = *(s16 FAR*)(P32(g_8a0d) + (u16)(x * 0x78 + y * 2));
  kind = *(u8 FAR*)(P32(g_8995) + (u16)(id * 9));
  d3 = DESC(nk);
  db = DESC(kind);
  base = (u16)(y * 0x128 + x * 2);
  if ((DBW(0x121) & 4) != 0)
    g_91e2 = 1;
  res = f_1342_0034(x, y, nk, p4);
  if ((D3B(0x11e) & 2) == 2)
    f_456d_0aba(x, y);
  if ((D3B(0x11e) & 0xf) != 0 || (DB(0x11e) & 0xf) != 0)
    f_456d_0f39(x, y);
  if ((DB(0x11e) & 1) != 0 || (D3B(0x11e) & 1) != 0)
    f_456d_0f39(x, y + 1);
  if ((D3B(0x11e) & 2) != 0 || (DB(0x11e) & 2) != 0)
    f_456d_0f39(x - 1, y);
  if ((D3B(0x11e) & 3) == 3 || (DB(0x11e) & 3) == 3) {
    f_456d_0f39(x + 1, y);
    f_456d_0f39(x, y + 1);
  }
  if (D3B(0x11a) == 2) {
    if ((PL(0x128) & 3) != 0) {
      REC3(res) |= 4;
      PL(0x128) &= 0xfffc;
    }
    if ((D3B(0x11e) & 4) != 0) {
      if ((PL(0x126) & 3) != 0) {
        REC3(res) |= 8;
        PL(0x126) &= 0xfffc;
        f_456d_0f39(x - 2, y);
        f_456d_0f39(x - 1, y - 1);
        f_456d_0f39(x - 1, y + 1);
      }
      if ((PL(0x12a) & 3) != 0) {
        REC3(res) |= 0x10;
        PL(0x12a) &= 0xfffc;
        f_456d_0f39(x + 1, y - 1);
        f_456d_0f39(x + 1, y + 1);
        f_456d_0f39(x + 2, y);
      }
    }
    if ((D3B(0x11e) & 8) != 0) {
      if ((PL(0) & 3) != 0) {
        REC3(res) |= 8;
        PL(0) &= 0xfffc;
        f_456d_0f39(x - 1, y - 1);
        f_456d_0f39(x + 1, y - 1);
        f_456d_0f39(x, y - 2);
      }
      if ((PL(0x250) & 3) != 0) {
        REC3(res) |= 0x10;
        PL(0x250) &= 0xfffc;
        f_456d_0f39(x - 1, y + 1);
        f_456d_0f39(x + 1, y + 1);
        f_456d_0f39(x, y + 2);
      }
    }
    f_456d_0f39(x, y);
    f_456d_0f39(x + 1, y);
    f_456d_0f39(x - 1, y);
    f_456d_0f39(x, y - 1);
    f_456d_0f39(x, y + 1);
  }
  if (DB(0x11a) == 2) {
    f_456d_0aba(x, y);
    if ((REC3(id) & 4) != 0)
      f_456d_2e4c(x, y);
    if (DB(0x11e) == 4) {
      if (f_13f1_0025(x - 1, y) == 0 && (REC3(id) & 8) != 0) {
        f_456d_0aba(x - 1, y);
        f_456d_2e4c(x - 1, y);
        f_456d_0f39(x - 1, y - 1);
        f_456d_0f39(x - 1, y + 1);
        f_456d_0f39(x - 2, y);
      }
      if (f_13f1_0025(x + 1, y) == 0 && (REC3(id) & 0x10) != 0) {
        f_456d_0aba(x + 1, y);
        f_456d_2e4c(x + 1, y);
        f_456d_0f39(x + 1, y - 1);
        f_456d_0f39(x + 1, y + 1);
        f_456d_0f39(x + 2, y);
      }
    } else if (DB(0x11e) == 8) {
      if (f_13f1_0025(x, y - 1) == 0 && (REC3(id) & 8) != 0) {
        f_456d_0aba(x, y - 1);
        f_456d_2e4c(x, y - 1);
        f_456d_0f39(x - 1, y - 1);
        f_456d_0f39(x + 1, y - 1);
        f_456d_0f39(x, y - 2);
      }
      if (f_13f1_0025(x, y + 1) == 0 && (REC3(id) & 0x10) != 0) {
        f_456d_0aba(x, y + 1);
        f_456d_2e4c(x, y + 1);
        f_456d_0f39(x - 1, y + 1);
        f_456d_0f39(x + 1, y + 1);
        f_456d_0f39(x, y + 2);
      }
    }
    f_456d_0f39(x, y);
    f_456d_0f39(x + 1, y);
    f_456d_0f39(x - 1, y);
    f_456d_0f39(x, y - 1);
    f_456d_0f39(x, y + 1);
  }
  if (D3B(0x133) == 0x12 && g_92c6 < 5) {
    *(u16 FAR*)MK_FP(DGSEG, (u16)(0x92bc + (u16)g_92c6 * 2)) =
        (u16)res;
    g_92c6 = (u8)(g_92c6 + 1);
  }
  if (D3W(0x12e) != 0 || DBW(0x12e) != 0)
    f_13b6_0020();
}
