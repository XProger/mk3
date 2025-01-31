    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _jaxend_module
_jaxend_module:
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
    DD jaxmodBMOD - _jaxend_module
    DW  0ffd8H,0ffd0H
    DD jaxtext1BMOD - _jaxend_module
    DW  8 - 12 + 2,088H + 4
    DD jaxtext2BMOD - _jaxend_module
    DW  0fff5H,088H + 4 - 2
    DD FORCE_EXIT
    DD 0

    include MKENDJAX.MOD
_PAL:
    include MKENDJAX.PAL
    ALIGN 4
_IMG:
    include MKENDJAX.IMG

END_BKGD
