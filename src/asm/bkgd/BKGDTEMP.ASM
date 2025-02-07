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
    DW  000H                ; background color
    DW  000H                ; initial world y
    DW  0d9H                ; ground y offset
    DW  320                 ; initial world x
    DW  32                  ; scroll left limit
    DW  600                 ; scroll right limit

    DD  calla_temple
    DD  scroll_temple       ; scroll table
    DD  dlists_temple

    DD  bakmods
    DD  temple1BMOD - _temple_module    ; _baklst1 = railing
    DW  014H,05fH + 08H
    DD  temple2BMOD - _temple_module    ; _baklst2 = poles table
    DW  0c6H,041H + 08H
    DD  temple3BMOD - _temple_module    ; _baklst3 = arc
    DW  00000H,0ffc2H + 08H
    DD  temple4BMOD - _temple_module    ; _baklst4 = stainglass
    DW  0aH,02H + 08H
    DD  temple0BMOD - _temple_module    ; _baklst5 = candles
    DW  000H,0c8H

    DD  CENTER_X
    DD  temple1BMOD - _temple_module,worldtlx1
    DD  temple3BMOD - _temple_module,worldtlx3
    DD  temple4BMOD - _temple_module,worldtlx4
    DD  temple0BMOD - _temple_module,worldtlx5
    DD  temple2BMOD - _temple_module,worldtlx7
    DD  0

    DD  FL_TEMP - _temple_module        ; sag
    DD  _templfl_p - _temple_module     ; palette for floor
    DD  51  ; + 10                      ; skew height
    DD  scrollx1                        ; which scroll variable to follow
    DD  skew_7

    ALIGN 4
    PUBLIC _temple_perm_list
_temple_perm_list:
    DD _SKTORCH1    - _temple_perm_list
    DD _SKTORCH2    - _temple_perm_list
    DD _SKTORCH3    - _temple_perm_list
    DD _SKTORCH4    - _temple_perm_list
    DD _SKTORCH5    - _temple_perm_list
    DD _SKTORCH6    - _temple_perm_list
    DD _wik1        - _temple_perm_list
    DD _wik2        - _temple_perm_list
    DD _wik3        - _temple_perm_list
    DD _wik4        - _temple_perm_list
    DD _KANDLE1     - _temple_perm_list
    DD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _temple_anims
_temple_anims:

    PUBLIC _a_tflame
_a_tflame:
    DD _SKTORCH1 - _temple_anims
    DD _SKTORCH2 - _temple_anims
    DD _SKTORCH3 - _temple_anims
    DD _SKTORCH4 - _temple_anims
    DD _SKTORCH5 - _temple_anims
    DD _SKTORCH6 - _temple_anims
    DD ani_jump
    DD _a_tflame - _temple_anims

    PUBLIC _a_candle_flame
_a_candle_flame:
    DD _wik1 - _temple_anims
    DD _wik2 - _temple_anims
    DD _wik3 - _temple_anims
    DD _wik4 - _temple_anims
    DD ani_jump
    DD _a_candle_flame - _temple_anims

_SKTORCH1:
    DD _SKTORCH1_TPG - _temple_anims
    DW 21, 42, 6, 42
    DD _SKFIRE_P - _temple_anims
_SKTORCH1_TPG:
    DW 0,    45,   182,    0

_SKTORCH2:
    DD _SKTORCH2_TPG - _temple_anims
    DW 22, 43, 7, 43
_SKTORCH2_TPG:
    DW 1,    69,    43,    0

_SKTORCH3:
    DD _SKTORCH3_TPG - _temple_anims
    DW 21, 45, 6, 45
_SKTORCH3_TPG:
    DW 1,    93,    69,    0

_SKTORCH4:
    DD _SKTORCH4_TPG - _temple_anims
    DW 22, 41, 7, 41
_SKTORCH4_TPG:
    DW 1,   133,    42,    0

_SKTORCH5:
    DD _SKTORCH5_TPG - _temple_anims
    DW 22, 37, 7, 37
_SKTORCH5_TPG:
    DW 1,   165,   123,    0

_SKTORCH6:
    DD _SKTORCH6_TPG - _temple_anims
    DW 21, 37, 6, 37
_SKTORCH6_TPG:
    DW 1,   193,    95,    0

_wik1:
    DD _wik1_TPG - _temple_anims
    DW 6, 14, 2, 14
    DD _WIKS_P - _temple_anims
_wik1_TPG:
    DW 0,    61,    23,     0

_wik2:
    DD _wik2_TPG - _temple_anims
    DW 6, 18, 2, 18
_wik2_TPG:
    DW 0,   245,    48,     0

_wik3:
    DD _wik3_TPG - _temple_anims
    DW 6, 18, 2, 17
_wik3_TPG:
    DW 0,   245,    66,     0

_wik4:
    DD _wik4_TPG - _temple_anims
    DW 7, 15, 2, 15
_wik4_TPG:
    DW 0,   245,    84,     0

_KANDLE1:
    DD _KANDLE1_TPG - _temple_anims
    DW 17, 25, 7, 4
    DD _RCANDLE_P - _temple_anims
_KANDLE1_TPG:
    DW 0,    49,    37,    0

_PAL:
    include BKGDTEMP.PAL

_IMG:
    include BKGDTEMP.IMG
    include BKGDTEMP.FLR

END_BKGD
