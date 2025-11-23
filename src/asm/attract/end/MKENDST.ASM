    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _shangend_module
_shangend_module:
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
    SD shanmodBMOD - _shangend_module
    SW 0ffd8H,0ffd0H
    SD shantxt1BMOD - _shangend_module
    SW 0fffcH,088H + 2
    SD shantxt2BMOD - _shangend_module
    SW 0fff8H,088H + 2
    SD FORCE_EXIT
    SD 0

    include MKENDST.MOD
_PAL:
    include MKENDST.PAL
    ALIGN 4
_IMG:
    include MKENDST.IMG

END_BKGD
