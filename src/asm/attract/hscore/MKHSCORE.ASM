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
    SW 0               ; autoerase color
    SW 000H                ; initial world y
    SW 000H                    ; ground y
    SW 000H                ; initial worldx
    SW - 0500H              ; scroll left limit
    SW 0500H               ; scroll right limit

    SD calla_return
    SD scroll_no           ; scroll table
    SD dlists_bogus
    SD bakmods

    SD STEELMODBMOD - _hscore_module
    SW 0fffeH,007H
    SD 0ffffffffH
    SD 0               ; no floor here !!

_PAL:
    include MKHSCORE.PAL

_IMG:
    include MKHSCORE.IMG

END_BKGD
