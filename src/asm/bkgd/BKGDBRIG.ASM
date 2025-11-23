;******************************************************************************
; File: mkbrig.s
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III City Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDBRIG.MOD

    ALIGN 4
    PUBLIC _bridge_module
_bridge_module:
    SW (32*32*0)+(32*0)+0   ; autoerase color
    SW 000h                 ; initial world y
    SW 0dah                 ; ground y offset
    SW 320                  ; initial world x
    SW 8                    ; scroll left limit
    SW 632                  ; scroll right limit

    SD calla_bridge
    SD scroll_bridge        ; scroll table
    SD dlists_bridge

    SD bakmods
    SD BRIDGE1BMOD - _bridge_module ; _baklst1 = bridge
    SW 0ffffh,0ffdeh
    SD BRIDGE2BMOD - _bridge_module ; _baklst2 = buildings
    SW 0e4h,0ffe1h
    SD BRIDGE3BMOD - _bridge_module ; _baklst3 = sky
    SW 0140h,0dh

    SD CENTER_X
    SD BRIDGE1BMOD - _bridge_module,worldtlx1
    SD BRIDGE1BMOD - _bridge_module,worldtlx4
    SD 0

    SD FL_BRIDG - _bridge_module    ; sag
    SD _BRGRD_P - _bridge_module    ; palette for floor
    SD 43
    SD scrollx1
    SD skew_7


    PUBLIC _bridge_perm_list
_bridge_perm_list:
	SD _PAPER1   - _bridge_perm_list
	SD _PAPER2   - _bridge_perm_list
	SD _PAPER3   - _bridge_perm_list
	SD _PAPER4   - _bridge_perm_list
	SD _PAPER5   - _bridge_perm_list
	SD _PAPER6   - _bridge_perm_list
	SD _PAPER7   - _bridge_perm_list
	SD _PAPER8   - _bridge_perm_list
	SD _PAPER9   - _bridge_perm_list
	SD _LGSHEET1 - _bridge_perm_list
	SD _LGSHEET2 - _bridge_perm_list
	SD _LGSHEET3 - _bridge_perm_list
	SD _LGSHEET4 - _bridge_perm_list
	SD _LGSHEET5 - _bridge_perm_list
	SD _LGSHEET6 - _bridge_perm_list
	SD _LGSHEET7 - _bridge_perm_list
	SD _LGSHEET8 - _bridge_perm_list
	SD _LGSHEET9 - _bridge_perm_list
	SD _SMSHEET1 - _bridge_perm_list
	SD _SMSHEET2 - _bridge_perm_list
	SD _SMSHEET3 - _bridge_perm_list
	SD _SMSHEET4 - _bridge_perm_list
	SD _SMSHEET5 - _bridge_perm_list
	SD _SMSHEET6 - _bridge_perm_list
	SD _SMSHEET7 - _bridge_perm_list
	SD _SMSHEET8 - _bridge_perm_list
	SD _SMSHEET9 - _bridge_perm_list
	SD _LEAF1    - _bridge_perm_list
	SD _LEAF2    - _bridge_perm_list
	SD _LEAF3    - _bridge_perm_list
	SD _LEAF4    - _bridge_perm_list
	SD _LEAF5    - _bridge_perm_list
	SD _LEAF6    - _bridge_perm_list
	SD _LEAF7    - _bridge_perm_list
	SD _LEAF8    - _bridge_perm_list
	SD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _bridge_anims
_bridge_anims:

    PUBLIC _a_paper1
_a_paper1:
    SD _PAPER1-_bridge_anims
    SD _PAPER2-_bridge_anims
    SD _PAPER3-_bridge_anims
    SD _PAPER4-_bridge_anims
    SD _PAPER5-_bridge_anims
    SD _PAPER6-_bridge_anims
    SD _PAPER7-_bridge_anims
    SD _PAPER8-_bridge_anims
    SD _PAPER9-_bridge_anims
    SD 0

    PUBLIC _a_big_paper
_a_big_paper:
    SD _LGSHEET1-_bridge_anims
    SD _LGSHEET2-_bridge_anims
    SD _LGSHEET3-_bridge_anims
    SD _LGSHEET4-_bridge_anims
    SD _LGSHEET5-_bridge_anims
    SD _LGSHEET6-_bridge_anims
    SD _LGSHEET7-_bridge_anims
    SD _LGSHEET8-_bridge_anims
    SD _LGSHEET9-_bridge_anims
    SD ani_jump
    SD _a_big_paper-_bridge_anims

    PUBLIC _a_lil_paper
_a_lil_paper:
    SD _SMSHEET1-_bridge_anims
    SD _SMSHEET2-_bridge_anims
    SD _SMSHEET3-_bridge_anims
    SD _SMSHEET4-_bridge_anims
    SD _SMSHEET5-_bridge_anims
    SD _SMSHEET6-_bridge_anims
    SD _SMSHEET7-_bridge_anims
    SD _SMSHEET8-_bridge_anims
    SD _SMSHEET9-_bridge_anims
    SD ani_jump
    SD _a_lil_paper-_bridge_anims

    PUBLIC _a_leaf
_a_leaf:
    SD _LEAF1-_bridge_anims
    SD _LEAF2-_bridge_anims
    SD _LEAF3-_bridge_anims
    SD _LEAF4-_bridge_anims
    SD _LEAF5-_bridge_anims
    SD _LEAF6-_bridge_anims
    SD _LEAF7-_bridge_anims
    SD _LEAF8-_bridge_anims
    SD ani_jump
    SD _a_leaf-_bridge_anims

    ALIGN 4
_PAPER1:
    SD PAPER1_TPG-_bridge_anims
    SW 18, 12, 7, 11
    SD _PAPER_P - _bridge_anims
PAPER1_TPG:
    SW 0,   129,   225,    0

_PAPER2:
    SD PAPER2_TPG-_bridge_anims
    SW 18, 12, 7, 11
PAPER2_TPG:
    SW 0,   169,   225,    0

_PAPER3:
    SD PAPER3_TPG-_bridge_anims
    SW 18, 12, 7, 11
PAPER3_TPG:
    SW 0,   213,   234,    0

_PAPER4:
    SD PAPER4_TPG-_bridge_anims
    SW 18, 11, 7, 10
PAPER4_TPG:
    SW 0,   129,   237,    0

_PAPER5:
    SD PAPER5_TPG-_bridge_anims
    SW 18, 10, 7, 9
PAPER5_TPG:
    SW 0,   169,   237,    0

_PAPER6:
    SD PAPER6_TPG-_bridge_anims
    SW 19, 10, 7, 9
PAPER6_TPG:
    SW 0,   149,   225,    0

_PAPER7:
    SD PAPER7_TPG-_bridge_anims
    SW 20, 12, 7, 11
PAPER7_TPG:
    SW 0,   189,   225,    0

_PAPER8:
    SD PAPER8_TPG-_bridge_anims
    SW 19, 14, 9, 13
PAPER8_TPG:
    SW 0,    81,   175,    0

_PAPER9:
    SD PAPER9_TPG-_bridge_anims
    SW 20, 15, 8, 14
PAPER9_TPG:
    SW 0,   149,   235,    0

_LGSHEET1:
    SD LGSHEET1_TPG-_bridge_anims
    SW 9, 17, 4, 8
    SD _PAPER_P - _bridge_anims
LGSHEET1_TPG:
    SW 0,   117,     5,    0

_LGSHEET2:
    SD LGSHEET2_TPG-_bridge_anims
    SW 12, 12, 3, 4
LGSHEET2_TPG:
    SW 0,   237,    75,    0

_LGSHEET3:
    SD LGSHEET3_TPG-_bridge_anims
    SW 14, 11, 2, 3
LGSHEET3_TPG:
    SW 0,   237,    96,    0

_LGSHEET4:
    SD LGSHEET4_TPG-_bridge_anims
    SW 11, 13, 2, 3
LGSHEET4_TPG:
    SW 0,     1,   232,    0

_LGSHEET5:
    SD LGSHEET5_TPG-_bridge_anims
    SW 5, 14, 0, 4
LGSHEET5_TPG:
    SW 0,    49,   232,     0

_LGSHEET6:
    SD LGSHEET6_TPG-_bridge_anims
    SW 11, 13, 5, 3
LGSHEET6_TPG:
    SW 0,   237,    62,    0

_LGSHEET7:
    SD LGSHEET7_TPG-_bridge_anims
    SW 14, 14, 6, 3
LGSHEET7_TPG:
    SW 0,   189,   237,    0

_LGSHEET8:
    SD LGSHEET8_TPG-_bridge_anims
    SW 11, 14, 3, 4
LGSHEET8_TPG:
    SW 0,   117,    42,    0

_LGSHEET9:
    SD LGSHEET9_TPG-_bridge_anims
    SW 9, 14, 3, 6
LGSHEET9_TPG:
    SW 0,    13,   232,    0

_SMSHEET1:
    SD SMSHEET1_TPG-_bridge_anims
    SW 7, 14, 3, 7
    SD _PAPER_P - _bridge_anims
SMSHEET1_TPG:
    SW 0,   205,   237,     0

_SMSHEET2:
    SD SMSHEET2_TPG-_bridge_anims
    SW 8, 9, 2, 4
SMSHEET2_TPG:
    SW 0,    25,   232,     0

_SMSHEET3:
    SD SMSHEET3_TPG-_bridge_anims
    SW 10, 9, 2, 3
SMSHEET3_TPG:
    SW 0,   237,    87,    0

_SMSHEET4:
    SD SMSHEET4_TPG-_bridge_anims
    SW 8, 10, 0, 3
SMSHEET4_TPG:
    SW 0,    33,   232,     0

_SMSHEET5:
    SD SMSHEET5_TPG-_bridge_anims
    SW 3, 11, 0, 4
SMSHEET5_TPG:
    SW 0,   249,    11,     0

_SMSHEET6:
    SD SMSHEET6_TPG-_bridge_anims
    SW 9, 9, 4, 3
SMSHEET6_TPG:
    SW 0,   117,    22,    0

_SMSHEET7:
    SD SMSHEET7_TPG-_bridge_anims
    SW 10, 11, 6, 4
SMSHEET7_TPG:
    SW 0,   117,    31,    0

_SMSHEET8:
    SD SMSHEET8_TPG-_bridge_anims
    SW 9, 11, 4, 5
SMSHEET8_TPG:
    SW 0,   101,   175,    0

_SMSHEET9:
    SD SMSHEET9_TPG-_bridge_anims
    SW 6, 10, 4, 5
SMSHEET9_TPG:
    SW 0,    41,   232,     0

_LEAF1:
    SD LEAF1_TPG-_bridge_anims
    SW 5, 3, 3, 1
    SD _PAPER_P - _bridge_anims
LEAF1_TPG:
    SW 0,   213,   246,     0

_LEAF2:
    SD LEAF2_TPG-_bridge_anims
    SW 3, 3, 2, 2
LEAF2_TPG:
    SW 0,   249,     5,     0

_LEAF3:
    SD LEAF3_TPG-_bridge_anims
    SW 3, 3, 1, 2
LEAF3_TPG:
    SW 0,    81,    71,     0

_LEAF4:
    SD LEAF4_TPG-_bridge_anims
    SW 4, 3, 1, 1
LEAF4_TPG:
    SW 0,   209,   225,     0

_LEAF5:
    SD LEAF5_TPG-_bridge_anims
    SW 2, 4, 0, 2
LEAF5_TPG:
    SW 0,   249,     1,     0

_LEAF6:
    SD LEAF6_TPG-_bridge_anims
    SW 2, 3, 0, 0
LEAF6_TPG:
    SW 0,   249,     8,     0

_LEAF7:
    SD LEAF7_TPG-_bridge_anims
    SW 3, 1, 2, -1
LEAF7_TPG:
    SW 0,   113,    97,     0

_LEAF8:
    SD LEAF8_TPG-_bridge_anims
    SW 3, 1, 2, 0
LEAF8_TPG:
    SW 0,   233,   234,     0


_PAL:
    include BKGDBRIG.PAL

_IMG:
    include BKGDBRIG.IMG

    ALIGN 4
FL_BRIDG:
    include BKGDBRIG.FLR

END_BKGD
