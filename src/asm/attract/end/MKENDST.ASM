    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _shangend_module
_shangend_module:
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
    DD shanmodBMOD - _shangend_module
    DW  0ffd8H,0ffd0H
    DD shantxt1BMOD - _shangend_module
    DW  0fffcH,088H + 2
    DD shantxt2BMOD - _shangend_module
    DW  0fff8H,088H + 2
    DD FORCE_EXIT
    DD 0

    include MKENDST.MOD
_PAL:
    include MKENDST.PAL
    ALIGN 4
_IMG:
    include MKENDST.IMG

END_BKGD
