    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _liaend_module
_liaend_module:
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
    SD sinmodBMOD - _liaend_module
    SW 0ffd8H,0ffd0H
    SD sintext1BMOD - _liaend_module
    SW 4,088H + 2
    SD sintext2BMOD - _liaend_module
    SW 0,088H
    SD FORCE_EXIT
    SD 0

    include MKENDLIA.MOD
_PAL:
    include MKENDLIA.PAL
    ALIGN 4
_IMG:
    include MKENDLIA.IMG

END_BKGD
