    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    PUBLIC _robo1bio_module
_robo1bio_module:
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
    DD  sektormodBMOD - _robo1bio_module
    DW  0fff4H,4
    DD  FORCE_EXIT
    DD  0

    include MKBIORB1.MOD

_PAL:
    include MKBIORB1.PAL

    ALIGN 4
_IMG:
    include MKBIORB1.IMG

END_BKGD
