    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _tuskend_module
_tuskend_module:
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
    DD kabalmodBMOD - _tuskend_module
    DW  0ffd8H,0ffd0H
    DD kabaltextBMOD - _tuskend_module
    DW  0fffcH,088H
    DD kabaltxt2BMOD - _tuskend_module
    DW  8 - 18 + 8,088H + 2
    DD FORCE_EXIT
    DD 0

    include MKENDTK.MOD
_PAL:
    include MKENDTK.PAL
    ALIGN 4
_IMG:
    include MKENDTK.IMG

END_BKGD
