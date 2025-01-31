    include overlay.i

BEGIN_BKGD
    ALIGN 4
    PUBLIC _godsend_module
_godsend_module:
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
    DD godmodBMOD - _godsend_module
    DW  0ffe6H,0ffd0H
    DD FORCE_EXIT
    DD 0

    include MKENDGD.MOD
_PAL:
    include MKENDGD.PAL
    ALIGN 4
_IMG:
    include MKENDGD.IMG

END_BKGD
