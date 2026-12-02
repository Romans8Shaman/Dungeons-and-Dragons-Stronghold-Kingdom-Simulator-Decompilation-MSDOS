/* sks: ret=al near=0 */
/* r16z: can unit a (far: +0x17 = its stats, +0x1d = its type) act against record k (0x34
   bytes, s_0726; +0x1d = its type)? Type flags at +0x3c / +0x3e, stat byte +0x0f:
   - a's flag 2: no only if k's type has flag 0x10 (+0x3e) and a's stat < 3;
   - a's flag 1: yes if k's type flag 4 and stat >= 4, or stat >= 10;
   - else / then: yes if a's flag 0x800 and k's type flag 4. */
#include "ghidra.h"
extern char FAR s_0726[];
#define KOBJ(k) (*(u8 FAR* FAR*)(s_0726 + (k) * 0x34 + 0x1d))
#define AOBJ(a) (*(u8 FAR* FAR*)((a) + 0x1d))
#define ASTAT(a) ((*(u8 FAR* FAR*)((a) + 0x17))[0xf])
u8 FN x_4d16_0404(u8 FAR *a, int k)
{
  if (*(u16 FAR*)(AOBJ(a) + 0x3c) & 2) {
    if ((*(u16 FAR*)(KOBJ(k) + 0x3e) & 0x10) && ASTAT(a) < 3) return 0;
    return 1;
  }
  if (*(u16 FAR*)(AOBJ(a) + 0x3c) & 1) {
    if ((*(u16 FAR*)(KOBJ(k) + 0x3c) & 4) && ASTAT(a) >= 4) return 1;
    if (ASTAT(a) >= 10) return 1;
  }
  if ((*(u16 FAR*)(AOBJ(a) + 0x3c) & 0x800) && (*(u16 FAR*)(KOBJ(k) + 0x3c) & 4)) return 1;
  return 0;
}
