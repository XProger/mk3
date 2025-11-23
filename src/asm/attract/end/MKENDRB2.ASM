    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _robo2end_module
_robo2end_module:
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no        ; scroll table
    SD dlists_buyin
    SD bakmods
    SD cyraxmodBMOD - _robo2end_module
    SW 0ffd8H,0ffd0H
    SD cyrtext1BMOD - _robo2end_module
    SW 8,088H + 2
    SD cyrtext2BMOD - _robo2end_module
    SW 0fffcH,088H
    SD FORCE_EXIT
    SD 0

    include MKENDRB2.MOD
_PAL:
    include MKENDRB2.PAL
    ALIGN 4
_IMG:
    include MKENDRB2.IMG

END_BKGD
