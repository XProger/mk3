;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Pit Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDMOCK.MOD

    ALIGN 4
    PUBLIC _mockpit_module
_mockpit_module:
    SW 0               ; autoerase color
    SW 000H            ; initial world y
    SW 0d4H            ; ground y offset
    SW 320             ; initial world x
    SW 0               ; scroll left limit
    SW 640             ; scroll right limit

    SD calla_return    ; routine to call
    SD scroll_pit      ; scroll table
    SD dlists_pit

    SD bakmods
    SD MKPIT1BMOD - _mockpit_module    ; _baklst1 = floor
    SW 018H,0ffe2H
    SD MKPIT2BMOD - _mockpit_module    ; _baklst2 = side nose
    SW 000H,004H
    SD MKPIT3BMOD - _mockpit_module    ; _baklst3 = lights
    SW 0fff8H,066H
    SD MKPIT4BMOD - _mockpit_module    ; _baklst4 = backplane
    SW 0fff0H,01eH + 10

    SD CENTER_X
    SD MKPIT1BMOD - _mockpit_module,worldtlx1
    SD MKPIT2BMOD - _mockpit_module,worldtlx2
    SD MKPIT3BMOD - _mockpit_module,worldtlx3
    SD MKPIT4BMOD - _mockpit_module,worldtlx4
    SD 0,0

_PAL:
    include BKGDMOCK.PAL

_IMG:
    include BKGDMOCK.IMG

END_BKGD
