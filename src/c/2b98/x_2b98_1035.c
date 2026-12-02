/* sks: ret=void near=0 args=--plant r0=0|1,a17290=c|d|0|1|2|fe0c|fe0d|fe01,a172c4=c|d|0|1|2,a17273=0,a17275=7000,f700000400=70,f777700100=ff */
/* r16z: draw the next animation frame of unit k (record u = s_0726 + k*0x34) into buf:
   tbl = *(u+0x13) (far pointers, with longs at +0x58), st = tbl[u[0x12]]; when tbl[u[0x30]] is
   null the default table g_9092 is used; an = tbl[u[0x30]]; fr = f_1337_0025(long tbl+0x58
   [u[0x30]], u[0x31]); y = u+0x28 (anim 0x0d), minus st+0x0d (anim 0x0c) or minus half of it;
   f_12d3_0034(fr+6, u+0x26, y, buf, 0x10, u[0x33]); u[0x31]++, at an[0x1b] it goes to an[0x1a]
   (0xff: animation u[0x30] = 0); f_2b98_11c1(u).
   Register mirror: y in SI as in the original; locals one struct in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern u8 FAR * volatile FAR g_9092;
extern char FAR * FN f_1337_0025();
extern int FN f_12d3_0034();
extern int FN f_2b98_11c1();
/* L.tbl[i] (L.tbl at [bp-0ch]), read word by word like the original, without SI */
u8 FAR *tbl_at(u16 i);
#pragma aux tbl_at = 0xc1 0xe0 0x02 0xc4 0x5e 0xf4 0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x1f 0x8e 0xc0 \
  parm [ax] value [es bx] modify exact [ax bx es];
#define TBL(i) tbl_at(i)
#define W(p, o) (*(volatile s16 FAR*)((p) + (o)))
void FN x_2b98_1035(volatile u8 k, char FAR * volatile buf)
{
  volatile struct { u8 FAR *an, FAR *st, FAR *tbl; char FAR *fr; u8 FAR *u; } L;
  rm_save_si();
  L.u = (u8 FAR*)s_0726 + k * 0x34;
  L.tbl = *(u8 FAR * volatile FAR*)(L.u + 0x13);
  L.st = TBL(L.u[0x12]);
  if (TBL(L.u[0x30]) == 0) L.tbl = g_9092;
  L.an = TBL(L.u[0x30]);
  L.fr = f_1337_0025((rm_set_dx((u16)((u32)(void FAR*)s_0726 >> 16)), *(volatile u16 FAR*)(L.tbl + L.u[0x30] * 4 + 0x58)),
                     *(volatile u16 FAR*)(L.tbl + L.u[0x30] * 4 + 0x5a), ((volatile u8 FAR*)s_0726)[k * 0x34 + 0x31]);
  if (L.u[0x30] == 0xd) rm_set_si(W(L.u, 0x28));
  else if (L.u[0x30] == 0xc) rm_set_si(W(L.u, 0x28) - W(L.st, 0xd));
  else rm_set_si(W(L.u, 0x28) - (W(L.st, 0xd) >> 1));
  /* DX at the call as the original leaves it: y (third case) or the frame's segment */
  f_12d3_0034((rm_set_dx((L.u[0x30] == 0xd || L.u[0x30] == 0xc) ? ((volatile u16 *)&L.fr)[1] : rm_get_si()), (u16)(((volatile u16 *)&L.fr)[0] + 6)), ((volatile u16 *)&L.fr)[1],
              W(L.u, 0x26), rm_get_si(), buf, 0x10, L.u[0x33]);
  L.u[0x31]++;
  if (L.u[0x31] >= L.an[0x1b]) {
    if (L.an[0x1a] == 0xff) L.u[0x30] = 0;
    else L.u[0x31] = L.an[0x1a];
  }
  f_2b98_11c1(L.u);
  rm_rest_si();
}

/* PARKED r16z (new draft, box): register mirror applied; screen b12: scr_b12_x_2b98_1035_deep.txt {'ok': 212, 'DIFF': 9, 'budget': 179} 93.5 ([7, 256, 7], [('trace@1/5/5', [('call', 296524, (0, 0, 1)), ('int', 22, (255, 418, 0, 5926, 9232, 37120, 11, 42405)), ('int', 16, (3, 418, 0, 5926, 9232, 371
   Deep DIFFs are register values (DX) at ints inside the callees; not traced further. */
/* r16z step 2 (17:10 ET): DX at the f_1337_0025 call now holds s_0726's segment as in the original
   (rm_set_dx in the low-word argument, evaluated last): screen b23 default 209/0/191, deep
   220/0/180. Not counted yet: covcheck c16 shows 1114-1137 unreached in both runs -> plant next. */
