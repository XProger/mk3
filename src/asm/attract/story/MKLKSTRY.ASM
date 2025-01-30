;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Story Liu Kang Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKLKSTRY.MOD

    ALIGN 4
    PUBLIC _storylk_module
_storylk_module:
    DW  NULL_IRQSKYE    ; autoerase color
    DW  0               ; initial world y
    DW  0               ; ground y
    DW  0               ; initial worldx
    DW  0               ; scroll left limit
    DW  0               ; scroll right limit
    DD  calla_return
    DD  scroll_no       ; scroll table
    DD  dlists_buyin
    DD  bakmods
    DD  lotusmodBMOD - _storylk_module
    DW  0ffe6H,0ffd8H
    DD  FORCE_EXIT
    DD  0

_PAL:
    include MKLKSTRY.PAL

_IMG:
    include MKLKSTRY.IMG

END_BKGD
