; tasm.inc - NASM macros reproducing TASM/Borland encodings that NASM would pick differently.
; reg,reg forms with the direction bit set (opcode|2), e.g. 8B EC = mov bp,sp.
%define R_al 0
%define R_cl 1
%define R_dl 2
%define R_bl 3
%define R_ah 4
%define R_ch 5
%define R_dh 6
%define R_bh 7
%define R_ax 0
%define R_cx 1
%define R_dx 2
%define R_bx 3
%define R_sp 4
%define R_bp 5
%define R_si 6
%define R_di 7
%macro TRR 3 ; opcode, dst, src
    db %1, 0xc0 + (R_%2 << 3) + R_%3
%endmacro
