    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _kanoend_module
_kanoend_module:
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
    SD kanomodBMOD - _kanoend_module
    SW 0ffd8H,0ffd0H
    SD text1BMOD - _kanoend_module
    SW 8 - 16,088H
    SD text2BMOD - _kanoend_module
    SW 8 - 24,088H - 4
    SD FORCE_EXIT
    SD 0

    include MKENDKN.MOD
_PAL:
    include MKENDKN.PAL
    ALIGN 4
_IMG:
    include MKENDKN.IMG

END_BKGD
