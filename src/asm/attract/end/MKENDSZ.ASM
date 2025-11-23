    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _subzeroend_module
_subzeroend_module:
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
    SD submodBMOD - _subzeroend_module
    SW 0ffd8H,0ffd0H
    SD subtext1BMOD - _subzeroend_module
    SW 0fff8H,088H
    SD subtext2BMOD - _subzeroend_module
    SW 0fff8H,088H
    SD FORCE_EXIT
    SD 0

    include MKENDSZ.MOD
_PAL:
    include MKENDSZ.PAL
    ALIGN 4
_IMG:
    include MKENDSZ.IMG

END_BKGD
