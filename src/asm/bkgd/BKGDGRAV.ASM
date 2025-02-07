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
    DW  (32*32*4) + (32*0) + 0          ; autoerase color
    DW  000H                            ; initial world y
    DW  0e0H                            ; ground y offset
    DW  320                             ; initial world x
    DW  0                               ; scroll left limit
    DW  580                             ; scroll right limit

    DD  calla_grave                     ; routine to call
    DD  scroll_grave                    ; scroll table
    DD  dlists_grave

    DD  bakmods
    DD  GRAVE1BMOD - _grave_module      ; _baklst1 = front grass
    DW  000H,009H
    DD  GRAVE2BMOD - _grave_module      ; _baklst2 = shovel
    DW  0fff8H,0ffe0H
    DD  GRAVE3BMOD - _grave_module      ; _baklst3 = tomb stones (cross)
    DW  008H,043H
    DD  GRAVE4BMOD - _grave_module      ; _baklst4 = big house
    DW  000H,04bH
    DD  GRAVE5BMOD - _grave_module      ; _baklst5 = small tree
    DW  0140H,02aH
    DD  GRAVE6BMOD - _grave_module      ; _baklst6 = death w/scyth
    DW  0ffe0H,068H
    DD  GRAVE7BMOD - _grave_module      ; _baklst7 = mountains
    DW  000H,039H

    DD  CENTER_X
    DD  GRAVE1BMOD - _grave_module,worldtlx1
    DD  GRAVE2BMOD - _grave_module,worldtlx2
    DD  GRAVE3BMOD - _grave_module,worldtlx3
    DD  GRAVE4BMOD - _grave_module,worldtlx4
    DD  GRAVE6BMOD - _grave_module,worldtlx6
    DD  GRAVE7BMOD - _grave_module,worldtlx7
    DD  0

    DD  FL_GRAVE - _grave_module        ; sag
    DD  _CEMFLR_P - _grave_module       ; palette for floor
    DD  36                              ; floor height
    DD  scrollx1                        ; which scroll variable to follow
    DD  skew_7

    PUBLIC _grave_perm_list
_grave_perm_list:
	DD _MOONA2      - _grave_perm_list
	DD _MOONA4      - _grave_perm_list
	DD _MOONA6      - _grave_perm_list
	DD _MOONA8      - _grave_perm_list
	DD _MOONA10     - _grave_perm_list
	DD _MOONA12     - _grave_perm_list
	DD _MOONA14     - _grave_perm_list
	DD _MOONA16     - _grave_perm_list
	DD _MOONA18     - _grave_perm_list
	DD _MOONA20     - _grave_perm_list
	DD _MOONA22     - _grave_perm_list
	DD _MOONA24     - _grave_perm_list
	DD _MOONA26     - _grave_perm_list
	DD _MOONA28     - _grave_perm_list
	DD _BOON        - _grave_perm_list
	DD _BERAN       - _grave_perm_list
	DD _TOBIAS      - _grave_perm_list
	DD _MICHIC      - _grave_perm_list
	DD _GOSKIE      - _grave_perm_list
	DD _VOGEL       - _grave_perm_list
	DD _LYDY        - _grave_perm_list
	DD _MAY         - _grave_perm_list
	DD _MILLER      - _grave_perm_list
	DD _SCHWARTZ    - _grave_perm_list
	DD _GUIDO       - _grave_perm_list
	DD _ABBOT       - _grave_perm_list
    DD 0
    
    PUBLIC _tomb_table
_tomb_table:
    ; tomb_stones1
    DD _BOON        - _tomb_table
    DD _BERAN       - _tomb_table
    DD _TOBIAS      - _tomb_table
    DD _GOSKIE      - _tomb_table
    ; tomb_stones2:
	DD _GOSKIE      - _tomb_table
	DD _BOON        - _tomb_table
	DD _VOGEL       - _tomb_table
	DD _MICHIC      - _tomb_table
    ; tomb_stones3
	DD _BERAN       - _tomb_table
	DD _MILLER      - _tomb_table
	DD _TOBIAS      - _tomb_table
	DD _MICHIC      - _tomb_table
    ; tomb_stones4
	DD _GUIDO       - _tomb_table
	DD _MAY         - _tomb_table
	DD _SCHWARTZ    - _tomb_table
	DD _MILLER      - _tomb_table
    ; tomb_stones5
	DD _GUIDO       - _tomb_table
	DD _BOON        - _tomb_table
	DD _SCHWARTZ    - _tomb_table
	DD _TOBIAS      - _tomb_table
    ; tomb_stones6
	DD _MILLER      - _tomb_table
	DD _MAY         - _tomb_table
	DD _VOGEL       - _tomb_table
	DD _BERAN       - _tomb_table

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _grave_anims
_grave_anims:

    PUBLIC _a_moon
_a_moon:
    DD _MOONA28 - _grave_anims
    DD _MOONA2  - _grave_anims
    DD _MOONA4  - _grave_anims
    DD _MOONA6  - _grave_anims
    DD _MOONA8  - _grave_anims
    DD _MOONA10 - _grave_anims
    DD _MOONA12 - _grave_anims
    DD _MOONA14 - _grave_anims
    DD _MOONA16 - _grave_anims
    DD _MOONA18 - _grave_anims
    DD _MOONA20 - _grave_anims
    DD _MOONA22 - _grave_anims
    DD _MOONA24 - _grave_anims
    DD _MOONA26 - _grave_anims
    DD _MOONA28 - _grave_anims
    DD 0

_VOGEL:
    DD _VOGEL_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_VOGEL_TPG:
    DW  3,     1,   147,    0

_BERAN:
    DD _BERAN_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_BERAN_TPG:
    DW  3,   121,    69,    0

_GOSKIE:
    DD _GOSKIE_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_GOSKIE_TPG:
    DW  3,   197,    95,    0

_MICHIC:
    DD _MICHIC_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_MICHIC_TPG:
    DW  3,    37,   194,    0

_BOON:
    DD _BOON_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_BOON_TPG:
    DW  3,   121,   112,    0

_TOBIAS:
    DD _TOBIAS_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_TOBIAS_TPG:
    DW  3,   193,   138,    0

_LYDY:
    DD _LYDY_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_LYDY_TPG:
    DW  2,    89,   211,    0

_MAY:
    DD _MAY_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_MAY_TPG:
    DW  3,    37,   151,    0

_MILLER:
    DD _MILLER_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_MILLER_TPG:
    DW  3,   157,   102,    0

_SCHWARTZ:
    DD _SCHWARTZ_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_SCHWARTZ_TPG:
    DW  3,     1,   190,    0

_GUIDO:
    DD _GUIDO_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_GUIDO_TPG:
    DW  3,   157,   145,    0

_ABBOT:
    DD _ABBOT_TPG - _grave_anims
    DW 34, 43, 0, 0
    DD _GRAVES_P - _grave_anims
_ABBOT_TPG:
    DW  3,   121,   155,    0

_MOONA2:
    DD _MOONA2_TPG - _grave_anims
    DW 75, 65,  - 13, 0
    DD _MOONANI_P - _grave_anims
_MOONA2_TPG:
    DW  2,    77,    66,    0

_MOONA4:
    DD _MOONA4_TPG - _grave_anims
    DW 76, 65,  - 12, 0
_MOONA4_TPG:
    DW  2,   165,    31,    0

_MOONA6:
    DD _MOONA6_TPG - _grave_anims
    DW 74, 65,  - 13, 0
_MOONA6_TPG:
    DW  2,     1,    89,    0

_MOONA8:
    DD _MOONA8_TPG - _grave_anims
    DW 89, 65, 0, 0
_MOONA8_TPG:
    DW  1,    97,     1,    0

_MOONA10:
    DD _MOONA10_TPG - _grave_anims
    DW 82, 65,  - 6, 0
_MOONA10_TPG:
    DW  1,     1,   145,    0

_MOONA12:
    DD _MOONA12_TPG - _grave_anims
    DW 93, 65, 0, 0
_MOONA12_TPG:
    DW  1,     1,     1,    0

_MOONA14:
    DD _MOONA14_TPG - _grave_anims
    DW 98, 65,  - 6, 0
_MOONA14_TPG:
    DW  0,   145,   126,   0

_MOONA16:
    DD _MOONA16_TPG - _grave_anims
    DW 96, 65,  - 11, 0
_MOONA16_TPG:
    DW  0,     1,   187,    0

_MOONA18:
    DD _MOONA18_TPG - _grave_anims
    DW 89, 65,  - 16, 0
_MOONA18_TPG:
    DW  1,     1,    66,    0

_MOONA20:
    DD _MOONA20_TPG - _grave_anims
    DW 79, 65,  - 16, 0
_MOONA20_TPG:
    DW  2,    85,     1,    0

_MOONA22:
    DD _MOONA22_TPG - _grave_anims
    DW 86, 65,  - 16, 0
_MOONA22_TPG:
    DW  1,    93,    66,    0

_MOONA24:
    DD _MOONA24_TPG - _grave_anims
    DW 83, 65,  - 16, 0
_MOONA24_TPG:
    DW  2,     1,     1,    0

_MOONA26:
    DD _MOONA26_TPG - _grave_anims
    DW 83, 65,  - 16, 0
_MOONA26_TPG:
    DW  1,    85,   131,    0

_MOONA28:
    DD _MOONA28_TPG - _grave_anims
    DW 72, 65,  - 16, 0
    DD _MOONANI_P - _grave_anims
_MOONA28_TPG:
    DW  1,   181,   139,    0

_PAL:
    include BKGDGRAV.PAL

_IMG:
    include BKGDGRAV.IMG
    include BKGDGRAV.FLR

END_BKGD
