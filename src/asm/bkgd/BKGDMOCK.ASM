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
    DW  0               ; autoerase color
    DW  000H            ; initial world y
    DW  0d4H            ; ground y offset
    DW  320             ; initial world x
    DW  0               ; scroll left limit
    DW  640             ; scroll right limit

    DD  calla_return    ; routine to call
    DD  scroll_pit      ; scroll table
    DD  dlists_pit

    DD  bakmods
    DD  MKPIT1BMOD - _mockpit_module    ; _baklst1 = floor
    DW  018H,0ffe2H
    DD  MKPIT2BMOD - _mockpit_module    ; _baklst2 = side nose
    DW  000H,004H
    DD  MKPIT3BMOD - _mockpit_module    ; _baklst3 = lights
    DW  0fff8H,066H
    DD  MKPIT4BMOD - _mockpit_module    ; _baklst4 = backplane
    DW  0fff0H,01eH + 10

    DD  CENTER_X
    DD  MKPIT1BMOD - _mockpit_module,worldtlx1
    DD  MKPIT2BMOD - _mockpit_module,worldtlx2
    DD  MKPIT3BMOD - _mockpit_module,worldtlx3
    DD  MKPIT4BMOD - _mockpit_module,worldtlx4
    DD  0,0

_PAL:
    include BKGDMOCK.PAL

_IMG:
    include BKGDMOCK.IMG

END_BKGD
