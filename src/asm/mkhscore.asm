;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Mortal Kombat High Score Module
;******************************************************************************/

     

; l25: group
    ; section   .bkgddata_l25

    include mkchar.i
    include mkbkgd.i

;*********************************
;**         EXTERNALS           **
;*********************************

	_DATA SEGMENT PARA PUBLIC USE32 'DATA'

;*********************************
;**         PALETTES                                **
;*********************************
    ALIGN 4
;    include palsrc\mkvspal.mas

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
; include attract\vs\steelvs.mod ; note this is in mkverse.asm linked in...

    ALIGN 4
    PUBLIC _hscore_module
_hscore_module:
    DW  0               ; autoerase color
    DW  000H                ; initial world y
    DW  000H                    ; ground y
    DW  000H                ; initial worldx
    DW   - 0500H              ; scroll left limit
    DW  0500H               ; scroll right limit

    DD  _calla_return
    DD  _no_scroll           ; scroll table
    DD  _dlists_bogus
    DD  _bakmods

    DD  STEELMODBMOD - _hscore_module
    DW  0fffeH,007H
    DD  0ffffffffH
    DD  0               ; no floor here !!

    ; mod
	ALIGN  4
STEELMODBMOD:
	DW   333,   248
	DD     4, STEELMOD_BLK - STEELMODBMOD, steelvsx_HDR - STEELMODBMOD, steelvsx_CLT - STEELMODBMOD

	ALIGN  4
STEELMOD_BLK:
	DW     2,     2,    64, 00000h,     0
	DW     2,   115,    64, 00000h,     1
	DW   162,     2,    64, 00010h,     0
	DW   162,   115,    64, 00010h,     1

	ALIGN  4
steelvsx_HDR:
	DW     0,     1,     1,   164,   113
	DW     0,     1,   114,   164,   126
    
    ; pal
	ALIGN 4
steelvsx_CLT:
	DD _BRMET_P - steelvsx_CLT

	ALIGN 4
_BRMET_P:
	DD 16
	DW 00000h, 00421h, 014A5h, 018C6h, 00842h, 00C63h, 01084h, 01CE7h, 02108h, 02529h
	DW 0294Ah, 02D6Bh, 0318Ch, 035ADh, 039CEh, 03DEFh

    _DATA ENDS
    end
