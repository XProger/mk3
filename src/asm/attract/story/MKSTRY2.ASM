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
    DD  kahnmodBMOD - _story2a_module
    DW  0ffe0H,0ffd8H
    DD  FORCE_EXIT
    DD  0

    ALIGN 4
    PUBLIC _story2b_module
_story2b_module:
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
    DD  liamodBMOD - _story2b_module
    DW  0ffe6H,0ffd8H
    DD  FORCE_EXIT
    DD  0

    ALIGN 4
    PUBLIC _story2c_module
_story2c_module:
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
    DD  earthmodBMOD - _story2c_module
    DW  0ffe6H,0ffd8H
    DD  FORCE_EXIT
    DD  0

_PAL:
    include MKSTRY2.PAL

_IMG:
    include MKSTRY2.IMG

END_BKGD
