    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _sheevaend_module
_sheevaend_module:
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
    DD shemodBMOD - _sheevaend_module
    DW  0ffd8H,0ffd0H
    DD shetext1BMOD - _sheevaend_module
    DW  8 - 24 + 16,088H
    DD shetext2BMOD - _sheevaend_module
    DW  8 - 32 + 16,088H + 2
    DD FORCE_EXIT
    DD 0

    include MKENDSG.MOD
_PAL:
    include MKENDSG.PAL
    ALIGN 4
_IMG:
    include MKENDSG.IMG

END_BKGD
