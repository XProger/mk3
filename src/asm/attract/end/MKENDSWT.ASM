    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _swatend_module
_swatend_module:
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
    SD copmodBMOD - _swatend_module
    SW 0ffd8H,0ffd0H
    SD coptext1BMOD - _swatend_module
    SW 8,088H
    SD coptext2BMOD - _swatend_module
    SW 8 - 12,088H
    SD FORCE_EXIT
    SD 0

    include MKENDSWT.MOD
_PAL:
    include MKENDSWT.PAL
    ALIGN 4
_IMG:
    include MKENDSWT.IMG

END_BKGD
