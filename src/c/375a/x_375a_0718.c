/* sks: ret=void near=0 */
/* r16: frees a far block unless it is the one kept in g_2a57; uses f_13a6_0039 when
   g_61b0 is set, else the RTL free (f_0000_172e). */
#include "ghidra.h"
extern u16 FAR g_2a57;   /* kept far block: offset */
extern u16 FAR g_2a59;   /* kept far block: segment */
extern u8 FAR g_61b0;
extern void FN f_13a6_0039();
extern void FN f_0000_172e();
void dx_from_off(void);  /* mov dx,[bp+6] */
#pragma aux dx_from_off = 0x8b 0x56 0x06 modify exact [dx];
void FN x_375a_0718(void FAR *p)
{
  u16 seg = (u16)((u32)p >> 16);
  u16 off = (u16)(u32)p;   /* Borland leaves the offset in DX; a DOS call in the free routine sees it */
  dx_from_off();
  if (seg == g_2a59 && off == g_2a57) return;
  if (g_61b0) f_13a6_0039(p);
  else f_0000_172e(p);
}
