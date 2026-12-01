#include "ghidra.h"
extern char FAR g_1c05[];
extern char FAR g_240d[];
extern int FN f_0000_08fd();
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern int FN f_5176_021e();


void FN x_5176_029f(undefined1 *param_1)
{
  char cVar1;
  char NP *pcVar2;
  int iVar3;
  undefined1 local_4;
  
  iVar3 = 0;
  *param_1 = 0;
  while( true ) {
    pcVar2 = (char FAR*)f_12a6_0057();
    if (pcVar2 == ((char FAR*)MK_DG(0x11b))) {
      f_0000_2747(0x5e4f,DGSEG);
      f_0000_08fd(0);
    }
    if (pcVar2 == (char FAR*)g_1c05 + 8) break;
    if ((pcVar2 == ((char FAR*)MK_DG(0xe08))) && (0 < iVar3)) {
      f_0000_2747(0x5e51,DGSEG);
      ((undefined1 FAR*)param_1)[iVar3 + -1] = 0;
      return;
    }
    if ((iVar3 < 0x41) &&
       (cVar1 = f_5176_021e((undefined1 FAR*)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),pcVar2), cVar1 != '\0')) {
      f_0000_2747(0x5e55,DGSEG,(uint)pcVar2 & 0xff);
      local_4 = SUB21(pcVar2,0);
      ((undefined1 FAR*)param_1)[iVar3] = local_4;
      iVar3 = iVar3 + 1;
      ((undefined1 FAR*)param_1)[iVar3] = 0;
    }
  }
  return;
}

