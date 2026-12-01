#include "ghidra.h"
extern int FN f_1315_006b();


uint FN x_4a95_0722(int *param_1,uint *param_2)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  char local_a;
  byte local_9;
  uint local_8;
  
  iVar1 = *param_1;
  uVar2 = *param_2;
  local_8 = 0;
  uVar4 = uVar2;
  do {
    if (99 < local_8) {
      return uVar4 & 0xff00;
    }
    for (uVar6 = 0; uVar6 <= local_8; uVar6 = uVar6 + 1) {
      for (uVar5 = 0; uVar5 <= local_8; uVar5 = uVar5 + 1) {
        local_9 = 0xff;
        while ((0x7f < local_9 || ((uVar6 != 0 && ((char)local_9 < '\x02'))))) {
          local_a = -1;
          while ((local_a < '\0' || ((uVar5 != 0 && (local_a < '\x02'))))) {
            uVar3 = f_1315_006b(iVar1 + uVar6 * (int)local_a,uVar2 + uVar5 * (int)local_a);
            if ((char)uVar3 != '\0') {
              *param_1 = iVar1 + uVar6 * (int)local_a;
              *param_2 = uVar2 + uVar5 * (int)local_a;
              return CONCAT11((char)(uVar5 * (int)local_a >> 8),1);
            }
            local_a = local_a + '\x02';
            uVar4 = CONCAT11((char)((uint)uVar3 >> 8),local_a);
          }
          local_9 = local_9 + 2;
          uVar4 = CONCAT11((char)(uVar4 >> 8),local_9);
        }
      }
    }
    local_8 = local_8 + 1;
  } while( true );
}

