/* regmirror.h (r16z): byte helpers to give called functions the same SI/DI/CX/DX the
   original leaves in them (the deep test records registers at every int, callees included).
   Recipe: make parameters/locals volatile so Watcom itself needs no SI/DI (check with wdis),
   save_si/save_sidi where the original pushes them, set_si/set_di to the original's register
   variables, rest_si/rest_sidi before returning. The helpers hide these registers from Watcom
   (modify exact), so Watcom must not use SI/DI itself in such a function. */
#ifndef REGMIRROR_H
#define REGMIRROR_H
void rm_save_si(void);
#pragma aux rm_save_si = 0x56 modify exact [sp];
void rm_rest_si(void);
#pragma aux rm_rest_si = 0x5e modify exact [sp];
void rm_save_sidi(void);
#pragma aux rm_save_sidi = 0x56 0x57 modify exact [sp];
void rm_rest_sidi(void);
#pragma aux rm_rest_sidi = 0x5f 0x5e modify exact [sp];
void rm_set_si(u16 v);
#pragma aux rm_set_si = 0x8b 0xf0 parm [ax] modify exact [];
void rm_set_di(u16 v);
#pragma aux rm_set_di = 0x8b 0xf8 parm [ax] modify exact [];
void rm_set_dx(u16 v);
#pragma aux rm_set_dx = parm [dx] modify exact [];
void rm_set_cx(u16 v);
#pragma aux rm_set_cx = parm [cx] modify exact [];
u16 rm_get_si(void);
#pragma aux rm_get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u16 rm_get_di(void);
#pragma aux rm_get_di = 0x8b 0xc7 value [ax] modify exact [ax];
#endif
