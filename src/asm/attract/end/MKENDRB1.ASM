    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _robo1end_module
_robo1end_module:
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
    SD sekmodBMOD - _robo1end_module
    SW 0ffd8H,0ffd0H
    SD sektext1BMOD - _robo1end_module
    SW 8 + 12 - 6,088H + 4 - 2
    SD sektext2BMOD - _robo1end_module
    SW 8 - 8,088H
    SD FORCE_EXIT
    SD 0

    include MKENDRB1.MOD
_PAL:
    include MKENDRB1.PAL
    ALIGN 4
_IMG:
    include MKENDRB1.IMG

END_BKGD
