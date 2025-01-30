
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
    DD  coinmodBMOD - _coin_module
    DW  0ffbeH,0ff98H
    DD  FORCE_EXIT
    DD  0

_PAL:
    include MKCOIN.PAL

    ALIGN 4
_IMG:
    include MKCOIN.IMG

END_BKGD
