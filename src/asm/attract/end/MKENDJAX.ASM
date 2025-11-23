    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _jaxend_module
_jaxend_module:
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
    SD jaxmodBMOD - _jaxend_module
    SW 0ffd8H,0ffd0H
    SD jaxtext1BMOD - _jaxend_module
    SW 8 - 12 + 2,088H + 4
    SD jaxtext2BMOD - _jaxend_module
    SW 0fff5H,088H + 4 - 2
    SD FORCE_EXIT
    SD 0

    include MKENDJAX.MOD
_PAL:
    include MKENDJAX.PAL
    ALIGN 4
_IMG:
    include MKENDJAX.IMG

END_BKGD
