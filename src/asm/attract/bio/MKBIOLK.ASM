    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    PUBLIC _lkbio_module
_lkbio_module:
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
    SD kangmodBMOD - _lkbio_module
    SW 0fff4H,4
    SD FORCE_EXIT
    SD 0

    include MKBIOLK.MOD

_PAL:
    include MKBIOLK.PAL

    ALIGN 4
_IMG:
    include MKBIOLK.IMG

END_BKGD
