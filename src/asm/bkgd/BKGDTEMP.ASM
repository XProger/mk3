;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Temple Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDTEMP.MOD

    ALIGN 4
    PUBLIC _temple_module
_temple_module:
    SW 000H                ; background color
    SW 000H                ; initial world y
    SW 0d9H                ; ground y offset
    SW 320                 ; initial world x
    SW 32                  ; scroll left limit
    SW 600                 ; scroll right limit

    SD calla_temple
    SD scroll_temple       ; scroll table
    SD dlists_temple

    SD bakmods
    SD temple1BMOD - _temple_module    ; _baklst1 = railing
    SW 014H,05fH + 08H
    SD temple2BMOD - _temple_module    ; _baklst2 = poles table
    SW 0c6H,041H + 08H
    SD temple3BMOD - _temple_module    ; _baklst3 = arc
    SW 00000H,0ffc2H + 08H
    SD temple4BMOD - _temple_module    ; _baklst4 = stainglass
    SW 0aH,02H + 08H
    SD temple0BMOD - _temple_module    ; _baklst5 = candles
    SW 000H,0c8H

    SD CENTER_X
    SD temple1BMOD - _temple_module,worldtlx1
    SD temple3BMOD - _temple_module,worldtlx3
    SD temple4BMOD - _temple_module,worldtlx4
    SD temple0BMOD - _temple_module,worldtlx5
    SD temple2BMOD - _temple_module,worldtlx7
    SD 0

    SD FL_TEMP - _temple_module        ; sag
    SD _templfl_p - _temple_module     ; palette for floor
    SD 51  ; + 10                      ; skew height
    SD scrollx1                        ; which scroll variable to follow
    SD skew_7

    ALIGN 4
    PUBLIC _temple_perm_list
_temple_perm_list:
    SD _SKTORCH1    - _temple_perm_list
    SD _SKTORCH2    - _temple_perm_list
    SD _SKTORCH3    - _temple_perm_list
    SD _SKTORCH4    - _temple_perm_list
    SD _SKTORCH5    - _temple_perm_list
    SD _SKTORCH6    - _temple_perm_list
    SD _wik1        - _temple_perm_list
    SD _wik2        - _temple_perm_list
    SD _wik3        - _temple_perm_list
    SD _wik4        - _temple_perm_list
    SD _KANDLE1     - _temple_perm_list
    SD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _temple_anims
_temple_anims:

    PUBLIC _a_tflame
_a_tflame:
    SD _SKTORCH1 - _temple_anims
    SD _SKTORCH2 - _temple_anims
    SD _SKTORCH3 - _temple_anims
    SD _SKTORCH4 - _temple_anims
    SD _SKTORCH5 - _temple_anims
    SD _SKTORCH6 - _temple_anims
    SD ani_jump
    SD _a_tflame - _temple_anims

    PUBLIC _a_candle_flame
_a_candle_flame:
    SD _wik1 - _temple_anims
    SD _wik2 - _temple_anims
    SD _wik3 - _temple_anims
    SD _wik4 - _temple_anims
    SD ani_jump
    SD _a_candle_flame - _temple_anims

_SKTORCH1:
    SD _SKTORCH1_TPG - _temple_anims
    SW 21, 42, 6, 42
    SD _SKFIRE_P - _temple_anims
_SKTORCH1_TPG:
    SW 0,    45,   182,    0

_SKTORCH2:
    SD _SKTORCH2_TPG - _temple_anims
    SW 22, 43, 7, 43
_SKTORCH2_TPG:
    SW 1,    69,    43,    0

_SKTORCH3:
    SD _SKTORCH3_TPG - _temple_anims
    SW 21, 45, 6, 45
_SKTORCH3_TPG:
    SW 1,    93,    69,    0

_SKTORCH4:
    SD _SKTORCH4_TPG - _temple_anims
    SW 22, 41, 7, 41
_SKTORCH4_TPG:
    SW 1,   133,    42,    0

_SKTORCH5:
    SD _SKTORCH5_TPG - _temple_anims
    SW 22, 37, 7, 37
_SKTORCH5_TPG:
    SW 1,   165,   123,    0

_SKTORCH6:
    SD _SKTORCH6_TPG - _temple_anims
    SW 21, 37, 6, 37
_SKTORCH6_TPG:
    SW 1,   193,    95,    0

_wik1:
    SD _wik1_TPG - _temple_anims
    SW 6, 14, 2, 14
    SD _WIKS_P - _temple_anims
_wik1_TPG:
    SW 0,    61,    23,     0

_wik2:
    SD _wik2_TPG - _temple_anims
    SW 6, 18, 2, 18
_wik2_TPG:
    SW 0,   245,    48,     0

_wik3:
    SD _wik3_TPG - _temple_anims
    SW 6, 18, 2, 17
_wik3_TPG:
    SW 0,   245,    66,     0

_wik4:
    SD _wik4_TPG - _temple_anims
    SW 7, 15, 2, 15
_wik4_TPG:
    SW 0,   245,    84,     0

_KANDLE1:
    SD _KANDLE1_TPG - _temple_anims
    SW 17, 25, 7, 4
    SD _RCANDLE_P - _temple_anims
_KANDLE1_TPG:
    SW 0,    49,    37,    0

_PAL:
    include BKGDTEMP.PAL

_IMG:
    include BKGDTEMP.IMG
    include BKGDTEMP.FLR

END_BKGD
