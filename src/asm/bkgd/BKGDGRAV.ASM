;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Grave Yard Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDGRAV.MOD

    ALIGN 4
    PUBLIC _grave_module
_grave_module:
    SW (32*32*4) + (32*0) + 0          ; autoerase color
    SW 000H                            ; initial world y
    SW 0e0H                            ; ground y offset
    SW 320                             ; initial world x
    SW 0                               ; scroll left limit
    SW 580                             ; scroll right limit

    SD calla_grave                     ; routine to call
    SD scroll_grave                    ; scroll table
    SD dlists_grave

    SD bakmods
    SD GRAVE1BMOD - _grave_module      ; _baklst1 = front grass
    SW 000H,009H
    SD GRAVE2BMOD - _grave_module      ; _baklst2 = shovel
    SW 0fff8H,0ffe0H
    SD GRAVE3BMOD - _grave_module      ; _baklst3 = tomb stones (cross)
    SW 008H,043H
    SD GRAVE4BMOD - _grave_module      ; _baklst4 = big house
    SW 000H,04bH
    SD GRAVE5BMOD - _grave_module      ; _baklst5 = small tree
    SW 0140H,02aH
    SD GRAVE6BMOD - _grave_module      ; _baklst6 = death w/scyth
    SW 0ffe0H,068H
    SD GRAVE7BMOD - _grave_module      ; _baklst7 = mountains
    SW 000H,039H

    SD CENTER_X
    SD GRAVE1BMOD - _grave_module,worldtlx1
    SD GRAVE2BMOD - _grave_module,worldtlx2
    SD GRAVE3BMOD - _grave_module,worldtlx3
    SD GRAVE4BMOD - _grave_module,worldtlx4
    SD GRAVE6BMOD - _grave_module,worldtlx6
    SD GRAVE7BMOD - _grave_module,worldtlx7
    SD 0

    SD FL_GRAVE - _grave_module        ; sag
    SD _CEMFLR_P - _grave_module       ; palette for floor
    SD 36                              ; floor height
    SD scrollx1                        ; which scroll variable to follow
    SD skew_7

    PUBLIC _grave_perm_list
_grave_perm_list:
	SD _MOONA2      - _grave_perm_list
	SD _MOONA4      - _grave_perm_list
	SD _MOONA6      - _grave_perm_list
	SD _MOONA8      - _grave_perm_list
	SD _MOONA10     - _grave_perm_list
	SD _MOONA12     - _grave_perm_list
	SD _MOONA14     - _grave_perm_list
	SD _MOONA16     - _grave_perm_list
	SD _MOONA18     - _grave_perm_list
	SD _MOONA20     - _grave_perm_list
	SD _MOONA22     - _grave_perm_list
	SD _MOONA24     - _grave_perm_list
	SD _MOONA26     - _grave_perm_list
	SD _MOONA28     - _grave_perm_list
	SD _BOON        - _grave_perm_list
	SD _BERAN       - _grave_perm_list
	SD _TOBIAS      - _grave_perm_list
	SD _MICHIC      - _grave_perm_list
	SD _GOSKIE      - _grave_perm_list
	SD _VOGEL       - _grave_perm_list
	SD _LYDY        - _grave_perm_list
	SD _MAY         - _grave_perm_list
	SD _MILLER      - _grave_perm_list
	SD _SCHWARTZ    - _grave_perm_list
	SD _GUIDO       - _grave_perm_list
	SD _ABBOT       - _grave_perm_list
    SD 0
    
    PUBLIC _tomb_table
_tomb_table:
    ; tomb_stones1
    SD _BOON        - _tomb_table
    SD _BERAN       - _tomb_table
    SD _TOBIAS      - _tomb_table
    SD _GOSKIE      - _tomb_table
    ; tomb_stones2:
	SD _GOSKIE      - _tomb_table
	SD _BOON        - _tomb_table
	SD _VOGEL       - _tomb_table
	SD _MICHIC      - _tomb_table
    ; tomb_stones3
	SD _BERAN       - _tomb_table
	SD _MILLER      - _tomb_table
	SD _TOBIAS      - _tomb_table
	SD _MICHIC      - _tomb_table
    ; tomb_stones4
	SD _GUIDO       - _tomb_table
	SD _MAY         - _tomb_table
	SD _SCHWARTZ    - _tomb_table
	SD _MILLER      - _tomb_table
    ; tomb_stones5
	SD _GUIDO       - _tomb_table
	SD _BOON        - _tomb_table
	SD _SCHWARTZ    - _tomb_table
	SD _TOBIAS      - _tomb_table
    ; tomb_stones6
	SD _MILLER      - _tomb_table
	SD _MAY         - _tomb_table
	SD _VOGEL       - _tomb_table
	SD _BERAN       - _tomb_table

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _grave_anims
_grave_anims:

    PUBLIC _a_moon
_a_moon:
    SD _MOONA28 - _grave_anims
    SD _MOONA2  - _grave_anims
    SD _MOONA4  - _grave_anims
    SD _MOONA6  - _grave_anims
    SD _MOONA8  - _grave_anims
    SD _MOONA10 - _grave_anims
    SD _MOONA12 - _grave_anims
    SD _MOONA14 - _grave_anims
    SD _MOONA16 - _grave_anims
    SD _MOONA18 - _grave_anims
    SD _MOONA20 - _grave_anims
    SD _MOONA22 - _grave_anims
    SD _MOONA24 - _grave_anims
    SD _MOONA26 - _grave_anims
    SD _MOONA28 - _grave_anims
    SD 0

_VOGEL:
    SD _VOGEL_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_VOGEL_TPG:
    SW 3,     1,   147,    0

_BERAN:
    SD _BERAN_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_BERAN_TPG:
    SW 3,   121,    69,    0

_GOSKIE:
    SD _GOSKIE_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_GOSKIE_TPG:
    SW 3,   197,    95,    0

_MICHIC:
    SD _MICHIC_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_MICHIC_TPG:
    SW 3,    37,   194,    0

_BOON:
    SD _BOON_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_BOON_TPG:
    SW 3,   121,   112,    0

_TOBIAS:
    SD _TOBIAS_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_TOBIAS_TPG:
    SW 3,   193,   138,    0

_LYDY:
    SD _LYDY_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_LYDY_TPG:
    SW 2,    89,   211,    0

_MAY:
    SD _MAY_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_MAY_TPG:
    SW 3,    37,   151,    0

_MILLER:
    SD _MILLER_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_MILLER_TPG:
    SW 3,   157,   102,    0

_SCHWARTZ:
    SD _SCHWARTZ_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_SCHWARTZ_TPG:
    SW 3,     1,   190,    0

_GUIDO:
    SD _GUIDO_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_GUIDO_TPG:
    SW 3,   157,   145,    0

_ABBOT:
    SD _ABBOT_TPG - _grave_anims
    SW 34, 43, 0, 0
    SD _GRAVES_P - _grave_anims
_ABBOT_TPG:
    SW 3,   121,   155,    0

_MOONA2:
    SD _MOONA2_TPG - _grave_anims
    SW 75, 65,  - 13, 0
    SD _MOONANI_P - _grave_anims
_MOONA2_TPG:
    SW 2,    77,    66,    0

_MOONA4:
    SD _MOONA4_TPG - _grave_anims
    SW 76, 65,  - 12, 0
_MOONA4_TPG:
    SW 2,   165,    31,    0

_MOONA6:
    SD _MOONA6_TPG - _grave_anims
    SW 74, 65,  - 13, 0
_MOONA6_TPG:
    SW 2,     1,    89,    0

_MOONA8:
    SD _MOONA8_TPG - _grave_anims
    SW 89, 65, 0, 0
_MOONA8_TPG:
    SW 1,    97,     1,    0

_MOONA10:
    SD _MOONA10_TPG - _grave_anims
    SW 82, 65,  - 6, 0
_MOONA10_TPG:
    SW 1,     1,   145,    0

_MOONA12:
    SD _MOONA12_TPG - _grave_anims
    SW 93, 65, 0, 0
_MOONA12_TPG:
    SW 1,     1,     1,    0

_MOONA14:
    SD _MOONA14_TPG - _grave_anims
    SW 98, 65,  - 6, 0
_MOONA14_TPG:
    SW 0,   145,   126,   0

_MOONA16:
    SD _MOONA16_TPG - _grave_anims
    SW 96, 65,  - 11, 0
_MOONA16_TPG:
    SW 0,     1,   187,    0

_MOONA18:
    SD _MOONA18_TPG - _grave_anims
    SW 89, 65,  - 16, 0
_MOONA18_TPG:
    SW 1,     1,    66,    0

_MOONA20:
    SD _MOONA20_TPG - _grave_anims
    SW 79, 65,  - 16, 0
_MOONA20_TPG:
    SW 2,    85,     1,    0

_MOONA22:
    SD _MOONA22_TPG - _grave_anims
    SW 86, 65,  - 16, 0
_MOONA22_TPG:
    SW 1,    93,    66,    0

_MOONA24:
    SD _MOONA24_TPG - _grave_anims
    SW 83, 65,  - 16, 0
_MOONA24_TPG:
    SW 2,     1,     1,    0

_MOONA26:
    SD _MOONA26_TPG - _grave_anims
    SW 83, 65,  - 16, 0
_MOONA26_TPG:
    SW 1,    85,   131,    0

_MOONA28:
    SD _MOONA28_TPG - _grave_anims
    SW 72, 65,  - 16, 0
    SD _MOONANI_P - _grave_anims
_MOONA28_TPG:
    SW 1,   181,   139,    0

_PAL:
    include BKGDGRAV.PAL

_IMG:
    include BKGDGRAV.IMG
    include BKGDGRAV.FLR

END_BKGD
