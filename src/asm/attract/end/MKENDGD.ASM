    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _godsend_module
_godsend_module:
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
    SD godmodBMOD - _godsend_module
    SW 0ffe6H,0ffd0H
    SD FORCE_EXIT
    SD 0

    include MKENDGD.MOD
_PAL:
    include MKENDGD.PAL
    ALIGN 4
_IMG:
    include MKENDGD.IMG

END_BKGD
