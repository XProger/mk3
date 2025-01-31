    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _lkangend_module
_lkangend_module:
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
    DD kangmodBMOD - _lkangend_module
    DW  0ffd8H,0ffd0H
    DD kangtxt1BMOD - _lkangend_module
    DW  0fffcH,088H + 5
    DD kangtxt2BMOD - _lkangend_module
    DW  0fffcH,08aH
    DD FORCE_EXIT
    DD 0

    include MKENDLK.MOD
_PAL:
    include MKENDLK.PAL
    ALIGN 4
_IMG:
    include MKENDLK.IMG

END_BKGD
