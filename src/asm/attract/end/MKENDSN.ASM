    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _sonyaend_module
_sonyaend_module:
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
    DD sonyamodBMOD - _sonyaend_module
    DW  0ffd8H,0ffd0H
    DD sontext1BMOD - _sonyaend_module
    DW  8,088H
    DD sontext2BMOD - _sonyaend_module
    DW  8 - 24 + 8,088H - 2
    DD FORCE_EXIT
    DD 0

    include MKENDSN.MOD
_PAL:
    include MKENDSN.PAL
    ALIGN 4
_IMG:
    include MKENDSN.IMG

END_BKGD
