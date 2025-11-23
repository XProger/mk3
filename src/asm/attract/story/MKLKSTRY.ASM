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
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no       ; scroll table
    SD dlists_buyin
    SD bakmods
    SD lotusmodBMOD - _storylk_module
    SW 0ffe6H,0ffd8H
    SD FORCE_EXIT
    SD 0

_PAL:
    include MKLKSTRY.PAL

_IMG:
    include MKLKSTRY.IMG

END_BKGD
