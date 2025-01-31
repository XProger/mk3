    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _subzeroend_module
_subzeroend_module:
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
    DD submodBMOD - _subzeroend_module
    DW  0ffd8H,0ffd0H
    DD subtext1BMOD - _subzeroend_module
    DW  0fff8H,088H
    DD subtext2BMOD - _subzeroend_module
    DW  0fff8H,088H
    DD FORCE_EXIT
    DD 0

    include MKENDSZ.MOD
_PAL:
    include MKENDSZ.PAL
    ALIGN 4
_IMG:
    include MKENDSZ.IMG

END_BKGD
