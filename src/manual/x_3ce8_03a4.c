/* sks: ret=dxax near=0 */
/* r16z: name string for object o (far pointers into DGROUP). A local copy of the 14-entry
   far-pointer table at DGROUP 0x49a5 is made with the RTL copy f_0000_094f (CX = 0x38, pops its own
   arguments). o[0x2f] == 0xff -> DGROUP 0x4b75 (empty name). o[0x86] != 0 -> table 0x4955 entry
   o[0x86]*2 + o[0x34]. Else, when o[0x30] >= 9, or o[0x2f] == 6 and o[0x30] >= 8: local table
   entry o[0x2f]*2 + o[0x34]; otherwise 0x4b75. */
#include "ghidra.h"
extern char __near g_4b75[];
extern u32 __near g_4955[];
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
u32 FN x_3ce8_03a4(u8 FAR * volatile o)
{
  u32 t[14];
  push_w(get_ss()); push_w((u16)(void __near*)t);
  push_w(DGSEG); push_w(0x49a5);
  set_cx(0x38);
  f_0000_094f();
  if (o[0x2f] == 0xff) return (u32)(char FAR*)g_4b75;
  if (o[0x86] != 0) return g_4955[o[0x86] * 2 + o[0x34]];
  if (o[0x30] >= 9 || (o[0x2f] == 6 && o[0x30] >= 8)) return t[o[0x2f] * 2 + o[0x34]];
  return (u32)(char FAR*)g_4b75;
}
