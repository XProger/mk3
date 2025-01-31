    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _smokeend_module
_smokeend_module:
    DW  NULL_IRQSKYE    ; autoerase color
    DW  0               ; initial world y
    DW  0               ; ground y
    DW  0               ; initial worldx
    DW  0               ; scroll left limit
    DW  0               ; scroll right limit
    DD calla_return
    DD scroll_no        ; scroll table
    DD dlists_buyin
    DD bakmods
    DD smokemodBMOD - _smokeend_module
    DW  0ffd8H,0ffd0H
    DD smktxt1BMOD - _smokeend_module
    DW  8 - 12,088H
    DD smktxt2BMOD - _smokeend_module
    DW  8 - 24 + 20,089H
    DD FORCE_EXIT
    DD 0

    include MKENDSM.MOD
_PAL:
    include MKENDSM.PAL
    ALIGN 4
_IMG:
    include MKENDSM.IMG

END_BKGD
