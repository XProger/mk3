    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    PUBLIC _robo2bio_module
_robo2bio_module:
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
    SD cyraxmodBMOD - _robo2bio_module
    SW 0fff4H,4
    SD FORCE_EXIT
    SD 0

    include MKBIORB2.MOD

_PAL:
    include MKBIORB2.PAL

    ALIGN 4
_IMG:
    include MKBIORB2.IMG

END_BKGD
