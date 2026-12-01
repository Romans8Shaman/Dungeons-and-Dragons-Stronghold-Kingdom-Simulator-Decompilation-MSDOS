#include "ghidra.h"


int FN x_5176_021e(undefined2 param_1,undefined2 param_2,char param_3)
{
  int iVar1;
  
  if ((((((((*((byte FAR*)MK_DG(param_3 + -0x7ae7)) & 0xe) == 0) && (param_3 != ':')) && (param_3 != '.')) &&
        ((param_3 != '\\' && (param_3 != '}')))) &&
       (((param_3 != '!' && ((param_3 != '@' && (param_3 != '#')))) && (param_3 != '$')))) &&
      ((((param_3 != '%' && (param_3 != '^')) && (param_3 != '&')) &&
       (((param_3 != '(' && (param_3 != ')')) &&
        ((param_3 != '-' && ((param_3 != '_' && (param_3 != '{')))))))))) &&
     ((param_3 != '}' && ((param_3 != '~' && (param_3 != '`')))))) {
    iVar1 = (uint)(byte)(param_3 >> 7) << 8;
  }
  else {
    iVar1 = CONCAT11(param_3 >> 7,1);
  }
  return iVar1;
}

