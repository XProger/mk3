    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _sheevaend_module
_sheevaend_module:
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
    SD shemodBMOD - _sheevaend_module
    SW 0ffd8H,0ffd0H
    SD shetext1BMOD - _sheevaend_module
    SW 8 - 24 + 16,088H
    SD shetext2BMOD - _sheevaend_module
    SW 8 - 32 + 16,088H + 2
    SD FORCE_EXIT
    SD 0

    include MKENDSG.MOD
_PAL:
    include MKENDSG.PAL
    ALIGN 4
_IMG:
    include MKENDSG.IMG

END_BKGD
