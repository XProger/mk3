;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Mortal Kombat Buyin Screen
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include mod.i

    ALIGN 4
    PUBLIC _buyin_module
_buyin_module:
    DW  NULL_IRQSKYE        ; autoerase color
    DW  4                   ; initial world y
    DW  0e8H                ; ground y
    DW  6                   ; initial worldx
    DW  -050H               ; scroll left limit
    DW  0fffH               ; scroll right limit

    DD  _calla_return
    DD  _no_scroll          ; scroll table
    DD  _dlists_buyin

    DD  _bakmods
    DD  buyintopBMOD - _buyin_module
    DW  0fff7H,-24+5
    DD  buyinbotBMOD - _buyin_module
    DW  0fff4H,060H+5

    DD  FORCE_EXIT
    DD  0


_PAL:
    include pal.i

    ALIGN 4
_IMG:
    include img.i

END_BKGD
