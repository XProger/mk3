    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _robo1end_module
_robo1end_module:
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
    DD sekmodBMOD - _robo1end_module
    DW  0ffd8H,0ffd0H
    DD sektext1BMOD - _robo1end_module
    DW  8 + 12 - 6,088H + 4 - 2
    DD sektext2BMOD - _robo1end_module
    DW  8 - 8,088H
    DD FORCE_EXIT
    DD 0

    include MKENDRB1.MOD
_PAL:
    include MKENDRB1.PAL
    ALIGN 4
_IMG:
    include MKENDRB1.IMG

END_BKGD
