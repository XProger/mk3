    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _lkangend_module
_lkangend_module:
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
    SD kangmodBMOD - _lkangend_module
    SW 0ffd8H,0ffd0H
    SD kangtxt1BMOD - _lkangend_module
    SW 0fffcH,088H + 5
    SD kangtxt2BMOD - _lkangend_module
    SW 0fffcH,08aH
    SD FORCE_EXIT
    SD 0

    include MKENDLK.MOD
_PAL:
    include MKENDLK.PAL
    ALIGN 4
_IMG:
    include MKENDLK.IMG

END_BKGD
