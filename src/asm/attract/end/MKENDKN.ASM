    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _kanoend_module
_kanoend_module:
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
    DD kanomodBMOD - _kanoend_module
    DW  0ffd8H,0ffd0H
    DD text1BMOD - _kanoend_module
    DW  8 - 16,088H
    DD text2BMOD - _kanoend_module
    DW  8 - 24,088H - 4
    DD FORCE_EXIT
    DD 0

    include MKENDKN.MOD
_PAL:
    include MKENDKN.PAL
    ALIGN 4
_IMG:
    include MKENDKN.IMG

END_BKGD
