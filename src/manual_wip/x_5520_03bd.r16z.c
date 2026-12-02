/* sks: ret=al near=0 */
/* r16z: keyboard step for a cursor at (*px, *py): f_130c_004d; no key waiting
   (f_12a6_0061) -> 0. Else read keys (f_12bb_007a) until none is left and act on the last:
   Enter -> *res = 1; arrows move by 8 (x) / 3 (y), Home/End/PgUp/PgDn by 0x20 / 0x18, keeping x on
   the 8-grid 0x0c.. and below 0xde and y on the 3-grid 7.. and below 0x96 (with or without
   NumLock codes); R -> *res = 3, H -> 4, U -> 2; returns 0, or 1 for any other key.
   Register mirror: the key in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern int FN f_130c_004d();
extern u8 FN f_12a6_0061();
extern u16 FN f_12bb_007a();
void rm_save_si_(void);
#pragma aux rm_save_si_ = 0x56 modify exact [sp];
void rm_rest_si_(void);
#pragma aux rm_rest_si_ = 0x5e modify exact [sp];
#define up(p, lim, d) do { if (*(p) > (lim)) *(p) -= (d); else *(p) = (u16)(*(p) - 7) % 3 + 7; } while (0)
#define dn(p, d) do { if (*(p) + (d) < 0x96) *(p) += (d); else *(p) = 0x96 - (u16)(0x96 - *(p)) % 3; } while (0)
#define lf(p, lim, d) do { if (*(p) > (lim)) *(p) -= (d); else *(p) = ((*(p) - 0xc) & 7) + 0xc; } while (0)
#define rt(p, d) do { if (*(p) + (d) < 0xde) *(p) += (d); else *(p) = 0xde - ((0xde - *(p)) & 7); } while (0)
u8 FN x_5520_03bd(int FAR * volatile px, int FAR * volatile py, u8 FAR * volatile res)
{
  u8 r = 0;
  rm_save_si_();
  f_130c_004d();
  if (f_12a6_0061() == 0) goto out;
  rm_set_si(f_12bb_007a());
  while (f_12a6_0061() != 0) rm_set_si(f_12bb_007a());
  switch (rm_get_si()) {
  case 0x1c0d: *res = 1; break;
  case 0x4800: case 0x4838: up(py, 0xa, 3); break;
  case 0x4900: case 0x4939: up(py, 0x1f, 0x18); break;
  case 0x5000: case 0x5032: dn(py, 3); break;
  case 0x5100: case 0x5133: dn(py, 0x18); break;
  case 0x4b00: case 0x4b34: lf(px, 0x14, 8); break;
  case 0x4700: case 0x4737: lf(px, 0x2c, 0x20); break;
  case 0x4d00: case 0x4d36: rt(px, 8); break;
  case 0x4f00: case 0x4f31: rt(px, 0x20); break;
  case 0x1352: case 0x1372: *res = 3; break;
  case 0x2348: case 0x2368: *res = 4; break;
  case 0x1655: case 0x1675: *res = 2; break;
  default: r = 1; break;
  }
out:
  rm_rest_si_();
  return r;
}
/* PARKED r16z: screen b29 default 400/0/0, deep 314/0/86, but coverage only 22%: no trial gets a
   cursor key (key-waiting and key-read callees return 0 or random words). Needs a keystroke feed
   with the cursor/NumLock codes before it can count. */
