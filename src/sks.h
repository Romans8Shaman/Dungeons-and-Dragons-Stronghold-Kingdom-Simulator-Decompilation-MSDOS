/* Stronghold KS reconstruction - common header (Open Watcom wcc, large model,
   cdecl, DS not assumed; globals are DGROUP-relative far externs g_XXXX). */
#ifndef SKS_H
#define SKS_H
typedef unsigned char u8; typedef signed char s8;
typedef unsigned int u16; typedef int s16;
typedef unsigned long u32; typedef long s32;
#define FAR __far
#define CDECL __cdecl
#define FN __far __cdecl
/* globals in DGROUP: name g_<hex offset> */
#define G8(o)  (*(u8  FAR*)g_ ## o)
#endif
