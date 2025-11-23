    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _smokeend_module
_smokeend_module:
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
    SD smokemodBMOD - _smokeend_module
    SW 0ffd8H,0ffd0H
    SD smktxt1BMOD - _smokeend_module
    SW 8 - 12,088H
    SD smktxt2BMOD - _smokeend_module
    SW 8 - 24 + 20,089H
    SD FORCE_EXIT
    SD 0

    include MKENDSM.MOD
_PAL:
    include MKENDSM.PAL
    ALIGN 4
_IMG:
    include MKENDSM.IMG

END_BKGD
