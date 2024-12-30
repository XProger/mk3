;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Pit Module
;******************************************************************************/

    include mkchar.i
    include mkbkgd.i

;*********************************
;**         EXTERNALS           **
;*********************************

;*********************************
;**         PALETTES
;*********************************
    ;ALIGN 4
;   include palsrc\pitpal.mas
    EXTRN _mockpit_CLT:DWORD

;*********************************
;**      MODULE DATA            **
;*********************************

	_DATA SEGMENT PARA PUBLIC USE32 'DATA'

    ALIGN 4
    include bkgd\mockpit\mockpit.mod

    ALIGN 4
    PUBLIC _mockpit_module
_mockpit_module:
    DW  0               ; autoerase color
    DW  000H            ; initial world y
    DW  0d4H                ; ground y offset
    DW  320             ; initial world x
    DW  0               ; scroll left limit
    DW  640             ; scroll right limit

    DD  _calla_return                ; routine to call
    DD  pit_scroll          ; scroll table
    DD  dlists_pit

    DD  _bakmods
    DD  MKPIT1BMOD          ; _baklst1 = floor
    DW  018H,0ffe2H
    DD  MKPIT2BMOD          ; _baklst2 = side nose
    DW  000H,004H
    DD  MKPIT3BMOD          ; _baklst3 = lights
    DW  0fff8H,066H
    DD  MKPIT4BMOD          ; _baklst4 = backplane
    DW  0fff0H,01eH + 10

    DD  CENTER_X
    DD  MKPIT1BMOD,_worldtlx1
    DD  MKPIT2BMOD,_worldtlx2
    DD  MKPIT3BMOD,_worldtlx3
    DD  MKPIT4BMOD,_worldtlx4
    DD  0,0

;*********************************
;**         FLOOR DATA          **
;*********************************
    ALIGN 4


    _DATA ENDS
    end
