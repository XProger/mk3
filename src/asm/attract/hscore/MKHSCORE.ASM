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

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKHSCORE.MOD

    ALIGN 4
    PUBLIC _hscore_module
_hscore_module:
    DW  0               ; autoerase color
    DW  000H                ; initial world y
    DW  000H                    ; ground y
    DW  000H                ; initial worldx
    DW   - 0500H              ; scroll left limit
    DW  0500H               ; scroll right limit

    DD  calla_return
    DD  scroll_no           ; scroll table
    DD  dlists_bogus
    DD  bakmods

    DD  STEELMODBMOD - _hscore_module
    DW  0fffeH,007H
    DD  0ffffffffH
    DD  0               ; no floor here !!

_PAL:
    include MKHSCORE.PAL

_IMG:
    include MKHSCORE.IMG

END_BKGD
