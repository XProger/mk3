    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _robo2end_module
_robo2end_module:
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
    DD cyraxmodBMOD - _robo2end_module
    DW  0ffd8H,0ffd0H
    DD cyrtext1BMOD - _robo2end_module
    DW  8,088H + 2
    DD cyrtext2BMOD - _robo2end_module
    DW  0fffcH,088H
    DD FORCE_EXIT
    DD 0

    include MKENDRB2.MOD
_PAL:
    include MKENDRB2.PAL
    ALIGN 4
_IMG:
    include MKENDRB2.IMG

END_BKGD
