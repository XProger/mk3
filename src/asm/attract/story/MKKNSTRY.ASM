;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Story Kano Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKKNSTRY.MOD

    ALIGN 4
    PUBLIC _storykn_module
_storykn_module:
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
    DD  escapemodBMOD - _storykn_module
    DW  0ffe6H,0ffd8H
    DD  FORCE_EXIT
    DD  0

_PAL:
    include MKKNSTRY.PAL

_IMG:
    include MKKNSTRY.IMG

END_BKGD
