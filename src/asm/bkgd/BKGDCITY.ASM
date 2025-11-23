;******************************************************************************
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
    include BKGDCITY.MOD

    ALIGN 4
    PUBLIC _bank_module
_bank_module:
    SW 0
    SW 040H                ; initial world y
    SW 0f7H-23             ; ground y offset
    SW 320                 ; initial world x
    SW 0                   ; scroll left limit
    SW 960-320             ; scroll right limit

    SD calla_bank
    SD scroll_bank         ; scroll table
    SD dlists_bank

    SD bakmods
    SD BANK1BMOD - _bank_module    ; _baklst1 = wall / windows
    SW 012H,0ffffH
    SD BANK2BMOD - _bank_module    ; _baklst2 = sky line (tower)
    SW 00H,057H

    SD CENTER_X
    SD BANK1BMOD - _bank_module,worldtlx1
    SD BANK2BMOD - _bank_module,worldtlx2
    SD END_LIST

    SD FL_BANK - _bank_module      ; sag
    SD _CITYFLR_P - _bank_module   ; palette for floor
    SD 43
    SD scrollx1
    SD skew_7

    ALIGN 4
    PUBLIC _roof_module
_roof_module:
    SW 000H                ; autoerase color
    SW 040H                ; initial world y
    SW 0e1H-4              ; ground y offset
    SW 320                 ; initial world x
    SW 020H                ; scroll left limit
    SW 630                 ; scroll right limit

    SD calla_city         ; routine to call
    SD scroll_city         ; scroll table
    SD dlists_roof

    SD bakmods
    SD mkcity1BMOD - _roof_module  ; _baklst1 = gargoyles
    SW 000H,029H
    SD mkcity2BMOD - _roof_module  ; _baklst2 = wall
    SW 000H,0b4H
    SD mkcity3BMOD - _roof_module  ; _baklst3 = background city
    SW 0ffd8H,08dH
    SD SKIP_BAKMOD                 ; _baklst4 = fire animation
    SD mkcity4BMOD - _roof_module  ; _baklst5 = background city
    SW 004H,038H
    SD mkcity5BMOD - _roof_module  ; _baklst6 = background city
    SW 0fffeH,06dH

    SD CENTER_X
    SD mkcity1BMOD - _roof_module,worldtlx1
    SD mkcity2BMOD - _roof_module,worldtlx2
    SD mkcity3BMOD - _roof_module,worldtlx3
    SD mkcity4BMOD - _roof_module,worldtlx4
    SD mkcity4BMOD - _roof_module,worldtlx5
    SD mkcity5BMOD - _roof_module,worldtlx6
    SD mkcity5BMOD - _roof_module,worldtlx7
    SD END_LIST

    SD FL_CITY - _roof_module      ; sag
    SD _CITYFLR_P - _roof_module   ; palette for floor
    SD 43                          ; floor height
    SD scrollx2                    ; which scroll variable to follow
    SD skew_7


    PUBLIC _bank_perm_list
_bank_perm_list:
    SD _BANK_STBREAK1 - _bank_perm_list
    SD _BANK_STBREAK2 - _bank_perm_list
    SD _BANK_STBREAK3 - _bank_perm_list
    SD 0

    PUBLIC _city_perm_list
_city_perm_list:
    SD _BURNING1        - _city_perm_list
    SD _BURNING2        - _city_perm_list
    SD _BURNING3        - _city_perm_list
    SD _BURNING4        - _city_perm_list
    SD _BURNING5        - _city_perm_list
    SD _BURNING6        - _city_perm_list
    SD _BURNING7        - _city_perm_list
    SD _BURNING8        - _city_perm_list
    SD _CSTORM01        - _city_perm_list
    SD _CSTORM03        - _city_perm_list
    SD _CSTORM05        - _city_perm_list
    SD _CSTORM07        - _city_perm_list
    SD _CSTORM09        - _city_perm_list
    SD _CSTORM11        - _city_perm_list
    SD _CITY_SMALL01    - _city_perm_list
    SD _CITY_SMALL02    - _city_perm_list
    SD _CITY_SMALL03    - _city_perm_list
    SD _CITY_SMALL04    - _city_perm_list
    SD _CITY_SMALL05    - _city_perm_list
    SD _CITY_SMALL06    - _city_perm_list
    SD _CITY_SMALL07    - _city_perm_list
    SD _CITY_SMALL08    - _city_perm_list
    SD _CITY_SMALL09    - _city_perm_list
    SD _CITY_SMALL10    - _city_perm_list
    SD _CITY_SMALL11    - _city_perm_list
    SD _CITY_SMALL12    - _city_perm_list
    SD _CITY_MEDIUM01   - _city_perm_list
    SD _CITY_MEDIUM02   - _city_perm_list
    SD _CITY_MEDIUM03   - _city_perm_list
    SD _CITY_MEDIUM04   - _city_perm_list
    SD _CITY_MEDIUM05   - _city_perm_list
    SD _CITY_MEDIUM06   - _city_perm_list
    SD _CITY_MEDIUM07   - _city_perm_list
    SD _CITY_MEDIUM08   - _city_perm_list
    SD _CITY_MEDIUM09   - _city_perm_list
    SD _CITY_MEDIUM10   - _city_perm_list
    SD _CITY_MEDIUM11   - _city_perm_list
    SD _CITY_MEDIUM12   - _city_perm_list
    SD _CITY_LARGE01    - _city_perm_list
    SD _CITY_LARGE02    - _city_perm_list
    SD _CITY_LARGE03    - _city_perm_list
    SD _CITY_LARGE04    - _city_perm_list
    SD _CITY_LARGE05    - _city_perm_list
    SD _CITY_LARGE06    - _city_perm_list
    SD _CITY_LARGE07    - _city_perm_list
    SD _CITY_LARGE08    - _city_perm_list
    SD _CITY_LARGE09    - _city_perm_list
    SD _CITY_LARGE10    - _city_perm_list
    SD _CITY_LARGE11    - _city_perm_list
    SD _CITY_LARGE12    - _city_perm_list
    SD _CITY_XPLODE01   - _city_perm_list
    SD _CITY_XPLODE02   - _city_perm_list
    SD _CITY_XPLODE03   - _city_perm_list
    SD _CITY_XPLODE04   - _city_perm_list
    SD _CITY_XPLODE05   - _city_perm_list
    SD _CITY_XPLODE06   - _city_perm_list
    SD _CITY_XPLODE07   - _city_perm_list
    SD _CITY_XPLODE08   - _city_perm_list
    SD _CITY_XPLODE09   - _city_perm_list
    SD _CITY_XPLODE10   - _city_perm_list
    SD _CITY_XPLODE11   - _city_perm_list
    SD _CITY_XPLODE12   - _city_perm_list
    SD 0

;*********************************
;** BANK ANIMATIONS             **
;*********************************
    ALIGN 4
    PUBLIC _bank_anims
_bank_anims:
_BANK_STBREAK1:
    SD _BANK_STBREAK1_TPG-_bank_anims
    SW 74,53,0,0
    SD _STBREAK_P - _bank_anims
_BANK_STBREAK1_TPG:
    SW 2,153,184,0

_BANK_STBREAK2:
    SD _BANK_STBREAK2_TPG-_bank_anims
    SW 90,54,-73,0
    SD _STBREAK_P - _bank_anims
_BANK_STBREAK2_TPG:
    SW 1,157,99,0

_BANK_STBREAK3:
    SD _BANK_STBREAK3_TPG-_bank_anims
    SW 71,54,0,0
    SD _STBREAK_P - _bank_anims
_BANK_STBREAK3_TPG:
    SW 2,153,116,0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _city_anims
_city_anims:

    PUBLIC _a_burn
_a_burn:
    SD _BURNING1-_city_anims
    SD _BURNING2-_city_anims
    SD _BURNING3-_city_anims
    SD _BURNING4-_city_anims
    SD _BURNING5-_city_anims
    SD _BURNING6-_city_anims
    SD _BURNING7-_city_anims
    SD _BURNING8-_city_anims
    SD ani_jump
    SD _a_burn-_city_anims

    PUBLIC _a_storm_city
_a_storm_city:
    SD _CSTORM01-_city_anims
    SD _CSTORM03-_city_anims
    SD _CSTORM05-_city_anims
    SD _CSTORM07-_city_anims
    SD _CSTORM09-_city_anims
    SD _CSTORM11-_city_anims
    SD ani_jump
    SD _a_storm_city-_city_anims

_CSTORM01:
    SD _CSTORM01_TPG-_city_anims
    SW 165, 52, -15, -9
    SD _NUSTORM_P - _city_anims
_CSTORM01_TPG:
    SW 0,     1,   200,   0

_CSTORM03:
    SD _CSTORM03_TPG-_city_anims
    SW 151, 61, -15, -4
_CSTORM03_TPG:
    SW 2,     1,     1,   0

_CSTORM05:
    SD _CSTORM05_TPG-_city_anims
    SW 173, 54, -9, -9
_CSTORM05_TPG:
    SW 0,     1,    56,   0

_CSTORM07:
    SD _CSTORM07_TPG-_city_anims
    SW 162, 51, -6, -8
_CSTORM07_TPG:
    SW 1,     1,     1,   0

_CSTORM09:
    SD _CSTORM09_TPG-_city_anims
    SW 155, 65, -20, 0
_CSTORM09_TPG:
    SW 1,     1,    52,   0

_CSTORM11:
    SD _CSTORM11_TPG-_city_anims
    SW 177, 55, -14, -5
_CSTORM11_TPG:
    SW 0,     1,     1,   0

    ALIGN 4
_BURNING1:
    SD _BURNING1_TPG-_city_anims
    SW 46, 26, 0, 0
    SD _BURN_P-_city_anims
_BURNING1_TPG:
    SW 2,    53,   215,    0

    ALIGN 4
_BURNING2:
    SD _BURNING2_TPG-_city_anims
    SW 45, 27, -1, 1
_BURNING2_TPG:
    SW 3,     1,    94,    0

    ALIGN 4
_BURNING3:
    SD _BURNING3_TPG-_city_anims
    SW 45, 26, -1, 0
_BURNING3_TPG:
    SW 3,    49,    95,    0

    ALIGN 4
_BURNING4:
    SD _BURNING4_TPG-_city_anims
    SW 42, 25, -4, -1
_BURNING4_TPG:
    SW 3,    45,   202,    0

    ALIGN 4
_BURNING5:
    SD _BURNING5_TPG-_city_anims
    SW 43, 25, -3, -1
_BURNING5_TPG:
    SW 3,     1,   173,    0

    ALIGN 4
_BURNING6:
    SD _BURNING6_TPG-_city_anims
    SW 42, 26, -4, -0
_BURNING6_TPG:
    SW 3,    45,   176,    0

    ALIGN 4
_BURNING7:
    SD _BURNING7_TPG-_city_anims
    SW 44, 26, -2, 0
_BURNING7_TPG:
    SW 3,     1,   198,    0

    ALIGN 4
_BURNING8:
    SD _BURNING8_TPG-_city_anims
    SW 46, 26, 0, 0
_BURNING8_TPG:
    SW 3,   109,   178,    0

    ALIGN 4
_CITY_SMALL01:
    SD _CITY_SMALL01_TPG-_city_anims
    SW 9, 12, 5, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL01_TPG:
    SW 0,   241,    96,    0

_CITY_SMALL02:
    SD _CITY_SMALL02_TPG-_city_anims
    SW 7, 12, 4, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL02_TPG:
    SW 0,   245,    11,     0

_CITY_SMALL03:
    SD _CITY_SMALL03_TPG-_city_anims
    SW 8, 12, 4, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL03_TPG:
    SW 0,   173,   122,     0

_CITY_SMALL04:
    SD _CITY_SMALL04_TPG-_city_anims
    SW 10, 11, 5, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL04_TPG:
    SW 2,   237,   105,    0

_CITY_SMALL05:
    SD _CITY_SMALL05_TPG-_city_anims
    SW 10, 12, 5, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL05_TPG:
    SW 2,   237,   129,    0

_CITY_SMALL06:
    SD _CITY_SMALL06_TPG-_city_anims
    SW 10, 11, 5, 5
    SD _SMALL_p - _city_anims
_CITY_SMALL06_TPG:
    SW 2,   209,   238,    0

_CITY_SMALL07:
    SD _CITY_SMALL07_TPG-_city_anims
    SW 11, 10, 6, 5
    SD _SMALL_p - _city_anims
_CITY_SMALL07_TPG:
    SW 0,   241,    86,    0

_CITY_SMALL08:
    SD _CITY_SMALL08_TPG-_city_anims
    SW 12, 13, 6, 7
    SD _SMALL_p - _city_anims
_CITY_SMALL08_TPG:
    SW 0,   241,   108,    0

_CITY_SMALL09:
    SD _CITY_SMALL09_TPG-_city_anims
    SW 11, 12, 6, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL09_TPG:
    SW 2,   237,    93,    0

_CITY_SMALL10:
    SD _CITY_SMALL10_TPG-_city_anims
    SW 10, 13, 6, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL10_TPG:
    SW 2,   237,   116,    0

_CITY_SMALL11:
    SD _CITY_SMALL11_TPG-_city_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL11_TPG:
    SW 2,   197,   238,    0

_CITY_SMALL12:
    SD _CITY_SMALL12_TPG-_city_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _city_anims
_CITY_SMALL12_TPG:
    SW 2,   237,   141,    0

_CITY_MEDIUM01:
    SD _CITY_MEDIUM01_TPG-_city_anims
    SW 16, 17, 8, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM01_TPG:
    SW 0,   217,   234,    0

_CITY_MEDIUM02:
    SD _CITY_MEDIUM02_TPG-_city_anims
    SW 15, 17, 8, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM02_TPG:
    SW 1,   137,   226,    0

_CITY_MEDIUM03:
    SD _CITY_MEDIUM03_TPG-_city_anims
    SW 16, 15, 9, 6
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM03_TPG:
    SW 1,   237,   203,    0

_CITY_MEDIUM04:
    SD _CITY_MEDIUM04_TPG-_city_anims
    SW 17, 17, 9, 7
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM04_TPG:
    SW 2,   229,   170,    0

_CITY_MEDIUM05:
    SD _CITY_MEDIUM05_TPG-_city_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM05_TPG:
    SW 2,   229,   204,    0

_CITY_MEDIUM06:
    SD _CITY_MEDIUM06_TPG-_city_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM06_TPG:
    SW 2,   229,   223,    0

_CITY_MEDIUM07:
    SD _CITY_MEDIUM07_TPG-_city_anims
    SW 17, 18, 10, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM07_TPG:
    SW 0,   233,   198,    0

_CITY_MEDIUM08:
    SD _CITY_MEDIUM08_TPG-_city_anims
    SW 17, 15, 10, 7
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM08_TPG:
    SW 0,   233,   216,    0

_CITY_MEDIUM09:
    SD _CITY_MEDIUM09_TPG-_city_anims
    SW 17, 15, 10, 8
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM09_TPG:
    SW 0,   233,   231,    0

_CITY_MEDIUM10:
    SD _CITY_MEDIUM10_TPG-_city_anims
    SW 17, 17, 9, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM10_TPG:
    SW 2,   229,   187,    0

_CITY_MEDIUM11:
    SD _CITY_MEDIUM11_TPG-_city_anims
    SW 16, 18, 8, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM11_TPG:
    SW 1,   237,   218,    0

_CITY_MEDIUM12:
    SD _CITY_MEDIUM12_TPG-_city_anims
    SW 15, 18, 8, 9
    SD _MEDIUM_p - _city_anims
_CITY_MEDIUM12_TPG:
    SW 1,   237,   236,    0

_CITY_LARGE01:
    SD _CITY_LARGE01_TPG-_city_anims
    SW 42, 31, 24, 17
    SD _MEDIUM_p - _city_anims
_CITY_LARGE01_TPG:
    SW 4,   181,     1,    0

_CITY_LARGE02:
    SD _CITY_LARGE02_TPG-_city_anims
    SW 46, 30, 25, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE02_TPG:
    SW 3,   157,   220,    0

_CITY_LARGE03:
    SD _CITY_LARGE03_TPG-_city_anims
    SW 40, 30, 20, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE03_TPG:
    SW 4,    41,   174,    0

_CITY_LARGE04:
    SD _CITY_LARGE04_TPG-_city_anims
    SW 41, 30, 18, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE04_TPG:
    SW 4,    49,    46,    0

_CITY_LARGE05:
    SD _CITY_LARGE05_TPG-_city_anims
    SW 34, 30, 13, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE05_TPG:
    SW 4,   217,   168,    0

_CITY_LARGE06:
    SD _CITY_LARGE06_TPG-_city_anims
    SW 26, 29, 9, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE06_TPG:
    SW 2,   101,   225,    0

_CITY_LARGE07:
    SD _CITY_LARGE07_TPG-_city_anims
    SW 38, 29, 16, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE07_TPG:
    SW 4,   177,    89,    0

_CITY_LARGE08:
    SD _CITY_LARGE08_TPG-_city_anims
    SW 45, 29, 22, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE08_TPG:
    SW 3,    49,   147,    0

_CITY_LARGE09:
    SD _CITY_LARGE09_TPG-_city_anims
    SW 42, 29, 22, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE09_TPG:
    SW 4,     1,   145,    0

_CITY_LARGE10:
    SD _CITY_LARGE10_TPG-_city_anims
    SW 40, 29, 23, 16
    SD _MEDIUM_p - _city_anims
_CITY_LARGE10_TPG:
    SW 4,    81,   185,    0

_CITY_LARGE11:
    SD _CITY_LARGE11_TPG-_city_anims
    SW 38, 30, 25, 17
    SD _MEDIUM_p - _city_anims
_CITY_LARGE11_TPG:
    SW 4,   133,   219,    0

_CITY_LARGE12:
    SD _CITY_LARGE12_TPG-_city_anims
    SW 30, 30, 22, 17
    SD _MEDIUM_p - _city_anims
_CITY_LARGE12_TPG:
    SW 4,    41,   204,    0

_CITY_XPLODE01:
    SD _CITY_XPLODE01_TPG-_city_anims
    SW 7, 10, 3, 9
    SD _SMALL_p - _city_anims
_CITY_XPLODE01_TPG:
    SW 0,   245,     1,     0

_CITY_XPLODE02:
    SD _CITY_XPLODE02_TPG-_city_anims
    SW 9, 9, 4, 10
    SD _SMALL_p - _city_anims
_CITY_XPLODE02_TPG:
    SW 0,   241,   121,    0

_CITY_XPLODE03:
    SD _CITY_XPLODE03_TPG-_city_anims
    SW 14, 10, 6, 12
    SD _SMALL_p - _city_anims
_CITY_XPLODE03_TPG:
    SW 1,   137,   243,    0

_CITY_XPLODE04:
    SD _CITY_XPLODE04_TPG-_city_anims
    SW 20, 11, 9, 12
    SD _SMALL_p - _city_anims
_CITY_XPLODE04_TPG:
    SW 2,    81,   241,    0

_CITY_XPLODE05:
    SD _CITY_XPLODE05_TPG-_city_anims
    SW 26, 10, 11, 9
    SD _SMALL_p - _city_anims
_CITY_XPLODE05_TPG:
    SW 2,   101,   215,    0

_CITY_XPLODE06:
    SD _CITY_XPLODE06_TPG-_city_anims
    SW 31, 9, 14, 7
    SD _SMALL_p - _city_anims
_CITY_XPLODE06_TPG:
    SW 2,   165,   238,    0

_CITY_XPLODE07:
    SD _CITY_XPLODE07_TPG-_city_anims
    SW 35, 8, 15, 5
    SD _SMALL_p - _city_anims
_CITY_XPLODE07_TPG:
    SW 2,   129,   245,    0

_CITY_XPLODE08:
    SD _CITY_XPLODE08_TPG-_city_anims
    SW 38, 8, 16, 5
    SD _SMALL_p - _city_anims
_CITY_XPLODE08_TPG:
    SW 2,    41,   241,    0

_CITY_XPLODE09:
    SD _CITY_XPLODE09_TPG-_city_anims
    SW 40, 8, 17, 5
    SD _SMALL_p - _city_anims
_CITY_XPLODE09_TPG:
    SW 2,     1,   241,    0

_CITY_XPLODE10:
    SD _CITY_XPLODE10_TPG-_city_anims
    SW 42, 7, 18, 4
    SD _SMALL_p - _city_anims
_CITY_XPLODE10_TPG:
    SW 0,   169,   237,    0

_CITY_XPLODE11:
    SD _CITY_XPLODE11_TPG-_city_anims
    SW 43, 3, 18, 1
    SD _SMALL_p - _city_anims
_CITY_XPLODE11_TPG:
    SW 0,   169,   244,    0

_CITY_XPLODE12:
    SD _CITY_XPLODE12_TPG-_city_anims
    SW 45, 3, 19, 1
    SD _SMALL_p - _city_anims
_CITY_XPLODE12_TPG:
    SW 0,   169,   234,    0

    ALIGN 4
    PUBLIC _a_city_small_rock
_a_city_small_rock:
    SD _CITY_SMALL01-_city_anims
    SD _CITY_SMALL02-_city_anims
    SD _CITY_SMALL03-_city_anims
    SD _CITY_SMALL04-_city_anims
    SD _CITY_SMALL05-_city_anims
    SD _CITY_SMALL06-_city_anims
_a_city_small_rock2:
    SD _CITY_SMALL07-_city_anims
    SD _CITY_SMALL08-_city_anims
    SD _CITY_SMALL09-_city_anims
    SD _CITY_SMALL10-_city_anims
    SD _CITY_SMALL11-_city_anims
    SD _CITY_SMALL12-_city_anims
    SD ani_jump,_a_city_small_rock-_city_anims

    PUBLIC _a_city_med_rock
_a_city_med_rock:
    SD _CITY_MEDIUM01-_city_anims
    SD _CITY_MEDIUM02-_city_anims
    SD _CITY_MEDIUM03-_city_anims
    SD _CITY_MEDIUM04-_city_anims
    SD _CITY_MEDIUM05-_city_anims
    SD _CITY_MEDIUM06-_city_anims
    SD _CITY_MEDIUM07-_city_anims
    SD _CITY_MEDIUM08-_city_anims
    SD _CITY_MEDIUM09-_city_anims
    SD _CITY_MEDIUM10-_city_anims
    SD _CITY_MEDIUM11-_city_anims
    SD _CITY_MEDIUM12-_city_anims
    SD ani_jump,_a_city_med_rock-_city_anims

    PUBLIC _a_city_large_rock
_a_city_large_rock:
    SD _CITY_LARGE01-_city_anims
    SD _CITY_LARGE02-_city_anims
    SD _CITY_LARGE03-_city_anims
    SD _CITY_LARGE04-_city_anims
    SD _CITY_LARGE05-_city_anims
    SD _CITY_LARGE06-_city_anims
    SD _CITY_LARGE07-_city_anims
    SD _CITY_LARGE08-_city_anims
    SD _CITY_LARGE09-_city_anims
    SD _CITY_LARGE10-_city_anims
    SD _CITY_LARGE11-_city_anims
    SD _CITY_LARGE12-_city_anims
    SD ani_jump,_a_city_large_rock-_city_anims

    PUBLIC _a_city_crumple
_a_city_crumple:
    SD _CITY_XPLODE01-_city_anims
    SD _CITY_XPLODE02-_city_anims
    SD _CITY_XPLODE03-_city_anims
    SD _CITY_XPLODE04-_city_anims
    SD _CITY_XPLODE05-_city_anims
    SD _CITY_XPLODE06-_city_anims
    SD _CITY_XPLODE07-_city_anims
    SD _CITY_XPLODE08-_city_anims
    SD _CITY_XPLODE09-_city_anims
    SD _CITY_XPLODE10-_city_anims
    SD _CITY_XPLODE11-_city_anims
    SD _CITY_XPLODE12-_city_anims
    SD 0

_PAL:
    include BKGDCITY.PAL

_IMG:
    include BKGDCITY.IMG

    ALIGN 4
FL_CITY:
FL_BANK:
    include BKGDCITY.FLR

END_BKGD
