    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _indianend_module
_indianend_module:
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
    DD indymodBMOD - _indianend_module
    DW  0ffd8H,0ffd0H
    DD wolftext1BMOD - _indianend_module
    DW  8 - 12,088H
    DD wolftext2BMOD - _indianend_module
    DW  0fffcH,088H + 4 - 2
    DD FORCE_EXIT
    DD 0

    include MKENDIND.MOD
_PAL:
    include MKENDIND.PAL
    ALIGN 4
_IMG:
    include MKENDIND.IMG

END_BKGD
