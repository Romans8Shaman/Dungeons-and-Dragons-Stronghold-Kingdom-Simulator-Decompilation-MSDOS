/* sks: ret=al near=0 */
/* r16x: play the next entry of list k for channel i: v = counter byte DGROUP 0x9200+i, reset to
   0 when it is not below the list length (DGROUP 0x5dc7+k); call f_12d3_0034 with dword v of the list
   (far table at DGROUP 0x91ff + k*4), the 4 passed-through words, 0x10 and 0; then store v+1, set
   DGROUP 0x9202 = 1 and return v+1 (AL). */
#include "ghidra.h"
extern void FN f_12d3_0034();
u8 FN x_509c_0039(int i, int kk, int w0, int w1, int w2, int w3)
{
  u8 k = (u8)kk;
  u8 v = *(u8 FAR*)MK_DG((u16)(i + 0x9200));
  u32 FAR *lst;
  if (!(*(u8 FAR*)MK_DG((u16)(k + 0x5dc7)) > v)) v = 0;
  lst = *(u32 FAR* FAR*)MK_DG((u16)(k * 4 + 0x91ff));
  f_12d3_0034(lst[v], w0, w1, w2, w3, 0x10, 0);
  v++;
  *(u8 FAR*)MK_DG((u16)(i + 0x9200)) = v;
  *(u8 FAR*)MK_DG(0x9202) = 1;
  return v;
}
