    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _liaend_module
_liaend_module:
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
    DD sinmodBMOD - _liaend_module
    DW  0ffd8H,0ffd0H
    DD sintext1BMOD - _liaend_module
    DW  4,088H + 2
    DD sintext2BMOD - _liaend_module
    DW  0,088H
    DD FORCE_EXIT
    DD 0

    include MKENDLIA.MOD
_PAL:
    include MKENDLIA.PAL
    ALIGN 4
_IMG:
    include MKENDLIA.IMG

END_BKGD
