;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Story 2 Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKSTRY2.MOD

    ALIGN 4
    PUBLIC _story2a_module
_story2a_module:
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
    SD kahnmodBMOD - _story2a_module
    SW 0ffe0H,0ffd8H
    SD FORCE_EXIT
    SD 0

    ALIGN 4
    PUBLIC _story2b_module
_story2b_module:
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
    SD liamodBMOD - _story2b_module
    SW 0ffe6H,0ffd8H
    SD FORCE_EXIT
    SD 0

    ALIGN 4
    PUBLIC _story2c_module
_story2c_module:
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
    SD earthmodBMOD - _story2c_module
    SW 0ffe6H,0ffd8H
    SD FORCE_EXIT
    SD 0

_PAL:
    include MKSTRY2.PAL

_IMG:
    include MKSTRY2.IMG

END_BKGD
