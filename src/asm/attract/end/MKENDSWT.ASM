    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _swatend_module
_swatend_module:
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
    DD copmodBMOD - _swatend_module
    DW  0ffd8H,0ffd0H
    DD coptext1BMOD - _swatend_module
    DW  8,088H
    DD coptext2BMOD - _swatend_module
    DW  8 - 12,088H
    DD FORCE_EXIT
    DD 0

    include MKENDSWT.MOD
_PAL:
    include MKENDSWT.PAL
    ALIGN 4
_IMG:
    include MKENDSWT.IMG

END_BKGD
