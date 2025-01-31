    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _laoend_module
_laoend_module:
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
    DD kungmodBMOD - _laoend_module
    DW  0ffd8H,0ffd0H
    DD kungtxt1BMOD - _laoend_module
    DW  8 - 12 + 6,088H + 4
    DD kungtxt2BMOD - _laoend_module
    DW  0fff4H,088H + 2
    DD FORCE_EXIT
    DD 0

    include MKENDLAO.MOD
_PAL:
    include MKENDLAO.PAL
    ALIGN 4
_IMG:
    include MKENDLAO.IMG

END_BKGD
