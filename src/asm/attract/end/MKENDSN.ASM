    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _sonyaend_module
_sonyaend_module:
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
    SD sonyamodBMOD - _sonyaend_module
    SW 0ffd8H,0ffd0H
    SD sontext1BMOD - _sonyaend_module
    SW 8,088H
    SD sontext2BMOD - _sonyaend_module
    SW 8 - 24 + 8,088H - 2
    SD FORCE_EXIT
    SD 0

    include MKENDSN.MOD
_PAL:
    include MKENDSN.PAL
    ALIGN 4
_IMG:
    include MKENDSN.IMG

END_BKGD
