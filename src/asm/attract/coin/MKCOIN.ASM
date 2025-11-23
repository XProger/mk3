
;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III coin Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKCOIN.MOD

    ALIGN 4
    PUBLIC _coin_module
_coin_module:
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
    SD coinmodBMOD - _coin_module
    SW 0ffbeH,0ff98H
    SD FORCE_EXIT
    SD 0

_PAL:
    include MKCOIN.PAL

    ALIGN 4
_IMG:
    include MKCOIN.IMG

END_BKGD
