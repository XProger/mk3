    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _indianend_module
_indianend_module:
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
    SD indymodBMOD - _indianend_module
    SW 0ffd8H,0ffd0H
    SD wolftext1BMOD - _indianend_module
    SW 8 - 12,088H
    SD wolftext2BMOD - _indianend_module
    SW 0fffcH,088H + 4 - 2
    SD FORCE_EXIT
    SD 0

    include MKENDIND.MOD
_PAL:
    include MKENDIND.PAL
    ALIGN 4
_IMG:
    include MKENDIND.IMG

END_BKGD
