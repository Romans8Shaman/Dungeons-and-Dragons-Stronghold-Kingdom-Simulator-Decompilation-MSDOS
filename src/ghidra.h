/* Ghidra type vocabulary for Open Watcom 16-bit (large model). */
#ifndef GHIDRA_H
#define GHIDRA_H
#include "sks.h"
typedef signed char undefined1, undefined;
typedef unsigned char byte, uchar;
typedef unsigned int undefined2, uint, ushort, word;
typedef unsigned long undefined4, ulong, dword;
typedef char bool;
typedef void code;
typedef unsigned char undefined3[3];
#define true 1
#define false 0
#define CONCAT11(h,l) ((u16)(((u16)(u8)(h)<<8)|(u8)(l)))
#define CONCAT22(h,l) ((u32)(((u32)(u16)(h)<<16)|(u16)(l)))
#define CONCAT12(h,l) ((u32)(((u32)(u8)(h)<<16)|(u16)(l)))
#define CONCAT13(h,l) ((u32)(((u32)(u8)(h)<<24)|((u32)(l)&0xffffffUL)))
#define SUB21(x,b) ((u8)((u16)(x)>>((b)*8)))
#define SUB41(x,b) ((u8)((u32)(x)>>((b)*8)))
#define SUB42(x,b) ((u16)((u32)(x)>>((b)*8)))
#define ZEXT12(x) ((u16)(u8)(x))
#define ZEXT14(x) ((u32)(u8)(x))
#define ZEXT24(x) ((u32)(u16)(x))
#define SEXT12(x) ((s16)(s8)(x))
#define SEXT24(x) ((s32)(s16)(x))
#define SEXT14(x) ((s32)(s8)(x))
#define CARRY2(a,b) ((u16)((u16)(a)+(u16)(b))<(u16)(a))
#define SCARRY2(a,b) (((s16)(a)>0&&(s16)(b)>0&&(s16)((a)+(b))<0)||((s16)(a)<0&&(s16)(b)<0&&(s16)((a)+(b))>=0))
#define SBORROW2(a,b) ((((s16)(a)^(s16)(b))&((s16)(a)^(s16)((a)-(b))))<0)
#define CARRY1(a,b) ((u8)((u8)(a)+(u8)(b))<(u8)(a))
#define SBORROW1(a,b) ((((s8)(a)^(s8)(b))&((s8)(a)^(s8)((a)-(b))))<0)
#define SBORROW4(a,b) ((((s32)(a)^(s32)(b))&((s32)(a)^(s32)((a)-(b))))<0)
extern char FAR g_0[];               /* DGROUP:0000 */
#define MK_DG(x) ((void FAR*)(g_0 + (u16)(x)))
#define NP __based(__segname("SKSDG"))
#define DGSEG ((u16)((u32)(void FAR*)g_0 >> 16))
#define MK_FP(s,o) ((void FAR*)(((u32)(u16)(s)<<16)|(u16)(o)))
typedef signed long sdword;
/* Borland C++ 3.x RTL compiler helpers (named in Ghidra by SksHelpers.java) */
#define LXMUL(a,b) ((s32)(a)*(s32)(b))
#define LDIV(a,b) ((s32)(a)/(s32)(b))
#define LMOD(a,b) ((s32)(a)%(s32)(b))
#define LUDIV(a,b) ((u32)(a)/(u32)(b))
#define LUMOD(a,b) ((u32)(a)%(u32)(b))
#define LXLSH(a,n) ((s32)(a)<<(u8)(n))
#define LXRSH(a,n) ((s32)(a)>>(u8)(n))
#define LXURSH(a,n) ((u32)(a)>>(u8)(n))
extern void FAR * FAR __cdecl sks_PADD(void FAR *p, s32 n);
#define PADD(p,n) ((byte FAR*)sks_PADD((void FAR*)(p),(s32)(n)))
#define SCOPY(src,dst,n) do{ u8 FAR*d_=(u8 FAR*)(dst); const u8 FAR*s_=(const u8 FAR*)(src); u16 n_=(u16)(n); while(n_--) *d_++=*s_++; }while(0)
#endif
