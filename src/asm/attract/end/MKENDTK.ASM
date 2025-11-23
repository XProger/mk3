    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _tuskend_module
_tuskend_module:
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
    SD kabalmodBMOD - _tuskend_module
    SW 0ffd8H,0ffd0H
    SD kabaltextBMOD - _tuskend_module
    SW 0fffcH,088H
    SD kabaltxt2BMOD - _tuskend_module
    SW 8 - 18 + 8,088H + 2
    SD FORCE_EXIT
    SD 0

    include MKENDTK.MOD
_PAL:
    include MKENDTK.PAL
    ALIGN 4
_IMG:
    include MKENDTK.IMG

END_BKGD
