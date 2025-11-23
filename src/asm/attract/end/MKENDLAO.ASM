    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _laoend_module
_laoend_module:
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no        ; scroll table
    SD dlists_buyin
    SD bakmods
    SD kungmodBMOD - _laoend_module
    SW 0ffd8H,0ffd0H
    SD kungtxt1BMOD - _laoend_module
    SW 8 - 12 + 6,088H + 4
    SD kungtxt2BMOD - _laoend_module
    SW 0fff4H,088H + 2
    SD FORCE_EXIT
    SD 0

    include MKENDLAO.MOD
_PAL:
    include MKENDLAO.PAL
    ALIGN 4
_IMG:
    include MKENDLAO.IMG

END_BKGD
