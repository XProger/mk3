;******************************************************************************
;
; By: David Schwartz
;
; Date: August 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III Soul Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDSOUL.MOD

    ALIGN 4
    PUBLIC _soul_module
_soul_module:
    SW 0                       ; autoerase color
    SW 0                       ; initial world y
    SW 0dcH                    ; ground y
    SW 320                     ; initial world x
    SW 0                       ; scroll left limit
    SW 640                     ; scroll right limit

    SD calla_soul              ; routine to call
    SD scroll_soul             ; scroll table
    SD dlists_soul

    SD bakmods
    SD SOUL1BMOD - _soul_module    ; _baklst1 = small lower teeth
    SW 000H,083H
    SD SOUL2BMOD - _soul_module    ; _baklst2 = soul monsters
    SW 000H,04aH
    SD SKIP_BAKMOD                 ; _baklst3 = skip (soulnado)

    SD SOUL3BMOD - _soul_module    ; _baklst4 = skull head
    SW 000H,0ffdaH
    SD SOUL4BMOD - _soul_module    ; _baklst5 = monks
    SW 0ffb0H,06cH
    SD SOUL5BMOD - _soul_module    ; _baklst6 = back trees
    SW 006H,26

    SD CENTER_X
    SD SOUL1BMOD - _soul_module,worldtlx1
    SD SOUL2BMOD - _soul_module,worldtlx2
    SD SOUL3BMOD - _soul_module,worldtlx3
    SD SOUL3BMOD - _soul_module,worldtlx4
    SD SOUL4BMOD - _soul_module,worldtlx5
    SD SOUL5BMOD - _soul_module,worldtlx6
    SD END_LIST

    SD _soflor_FLR - _soul_module  ; sag
    SD _soflor_PAL - _soul_module  ; palette for floor
    SD 38                          ; floor height
    SD scrollx1                   ; which scroll variable to follow
    SD skew_7


    ALIGN 4
    PUBLIC _tower_module
_tower_module:
    SW 0                   ; autoerase color
    SW 0                   ; initial world y
    SW 0dcH                ; ground y offset
    SW 320                 ; initial world x
    SW 010H                ; scroll left limit
    SW 0268H               ; scroll right limit

    SD calla_tower
    SD scroll_tower        ; scroll table
    SD dlists_tower

    SD bakmods
    SD BALCONY1BMOD - _tower_module    ; _baklst1 = front walls
    SW 0ffd8H,0ffeeH - 44
    SD BALCONY2BMOD - _tower_module    ; _baklst2 = 2 side walls
    SW 08H,0ffe0H
    SD BALCONY3BMOD - _tower_module    ; _baklst3 = well
    SW 006H,060H
    SD BALCONY4BMOD - _tower_module    ; _baklst4 = pillars
    SW 000H,0fff8H
    SD BALCONY5BMOD - _tower_module    ; _baklst5 = distant candles
    SW 000H,030H

    SD CENTER_X
    SD BALCONY1BMOD - _tower_module,worldtlx1
    SD BALCONY2BMOD - _tower_module,worldtlx2
    SD BALCONY3BMOD - _tower_module,worldtlx3
    SD BALCONY4BMOD - _tower_module,worldtlx4
    SD BALCONY5BMOD - _tower_module,worldtlx5
    SD END_LIST

    SD FL_TOWER - _tower_module    ; sag
    SD _BALCO_P - _tower_module    ; palette for floor
    SD 64
    SD scrollx1
    SD skew_7


    ALIGN 4
    PUBLIC _nowall_module
_nowall_module:
    SW 0                   ; autoerase color
    SW 0                   ; initial world y
    SW 0dcH                ; ground y offset
    SW 320                 ; initial world x
    SW 010H                ; scroll left limit
    SW 0268H               ; scroll right limit

    SD calla_return
    SD scroll_tower        ; scroll table
    SD dlists_tower

    SD bakmods
    SD SKIP_BAKMOD                     ; _baklst1 = front walls
    SD BALCONY2BMOD - _nowall_module   ; _baklst2 = 2 side walls
    SW 08H,0ffe0H
    SD BALCONY3BMOD - _nowall_module   ; _baklst3 = well
    SW 006H,060H
    SD BALCONY4BMOD - _nowall_module   ; _baklst4 = pillars
    SW 000H,0fff8H
    SD BALCONY5BMOD - _nowall_module   ; _baklst5 = distant candles
    SW 000H,030H

    SD CENTER_X
    SD BALCONY1BMOD - _nowall_module,worldtlx1
    SD BALCONY2BMOD - _nowall_module,worldtlx2
    SD BALCONY3BMOD - _nowall_module,worldtlx3
    SD BALCONY4BMOD - _nowall_module,worldtlx4
    SD BALCONY5BMOD - _nowall_module,worldtlx5
    SD END_LIST

    SD FL_TOWER - _nowall_module       ; sag
    SD _BALCO_P - _nowall_module       ; palette for floor
    SD 64
    SD scrollx1
    SD skew_7


    PUBLIC _soul_perm_list
_soul_perm_list:
    SD _SONADO1       - _soul_perm_list
    SD _SONADO2       - _soul_perm_list
    SD _SONADO3       - _soul_perm_list
    SD _SONADO4       - _soul_perm_list
    SD _SONADO5       - _soul_perm_list
    SD _SONADO6       - _soul_perm_list
    SD _SONADO7       - _soul_perm_list
    SD _SONADO8       - _soul_perm_list
    SD _SONADO9       - _soul_perm_list
    SD _SONADO10      - _soul_perm_list
    SD _SONADO11      - _soul_perm_list
    SD _SONADO12      - _soul_perm_list
    SD _SOUL_STBREAK1 - _soul_perm_list
    SD _SOUL_STBREAK2 - _soul_perm_list
    SD _SOUL_STBREAK3 - _soul_perm_list
    SD 0

    PUBLIC _tower_perm_list
_tower_perm_list:
    SD _BALFIRE1       - _tower_perm_list
    SD _BALFIRE2       - _tower_perm_list
    SD _BALFIRE3       - _tower_perm_list
    SD _BALFIRE4       - _tower_perm_list
    SD _BALFIRE5       - _tower_perm_list
    SD _BALFIRE6       - _tower_perm_list
    SD _TOWER_SMALL01  - _tower_perm_list
    SD _TOWER_SMALL02  - _tower_perm_list
    SD _TOWER_SMALL03  - _tower_perm_list
    SD _TOWER_SMALL04  - _tower_perm_list
    SD _TOWER_SMALL05  - _tower_perm_list
    SD _TOWER_SMALL06  - _tower_perm_list
    SD _TOWER_SMALL07  - _tower_perm_list
    SD _TOWER_SMALL08  - _tower_perm_list
    SD _TOWER_SMALL09  - _tower_perm_list
    SD _TOWER_SMALL10  - _tower_perm_list
    SD _TOWER_SMALL11  - _tower_perm_list
    SD _TOWER_SMALL12  - _tower_perm_list
    SD _TOWER_MEDIUM01 - _tower_perm_list
    SD _TOWER_MEDIUM02 - _tower_perm_list
    SD _TOWER_MEDIUM03 - _tower_perm_list
    SD _TOWER_MEDIUM04 - _tower_perm_list
    SD _TOWER_MEDIUM05 - _tower_perm_list
    SD _TOWER_MEDIUM06 - _tower_perm_list
    SD _TOWER_MEDIUM07 - _tower_perm_list
    SD _TOWER_MEDIUM08 - _tower_perm_list
    SD _TOWER_MEDIUM09 - _tower_perm_list
    SD _TOWER_MEDIUM10 - _tower_perm_list
    SD _TOWER_MEDIUM11 - _tower_perm_list
    SD _TOWER_MEDIUM12 - _tower_perm_list
    SD _TOWER_LARGE01  - _tower_perm_list
    SD _TOWER_LARGE02  - _tower_perm_list
    SD _TOWER_LARGE03  - _tower_perm_list
    SD _TOWER_LARGE04  - _tower_perm_list
    SD _TOWER_LARGE05  - _tower_perm_list
    SD _TOWER_LARGE06  - _tower_perm_list
    SD _TOWER_LARGE07  - _tower_perm_list
    SD _TOWER_LARGE08  - _tower_perm_list
    SD _TOWER_LARGE09  - _tower_perm_list
    SD _TOWER_LARGE10  - _tower_perm_list
    SD _TOWER_LARGE11  - _tower_perm_list
    SD _TOWER_LARGE12  - _tower_perm_list
    SD _TOWER_XPLODE01 - _tower_perm_list
    SD _TOWER_XPLODE02 - _tower_perm_list
    SD _TOWER_XPLODE03 - _tower_perm_list
    SD _TOWER_XPLODE04 - _tower_perm_list
    SD _TOWER_XPLODE05 - _tower_perm_list
    SD _TOWER_XPLODE06 - _tower_perm_list
    SD _TOWER_XPLODE07 - _tower_perm_list
    SD _TOWER_XPLODE08 - _tower_perm_list
    SD _TOWER_XPLODE09 - _tower_perm_list
    SD _TOWER_XPLODE10 - _tower_perm_list
    SD _TOWER_XPLODE11 - _tower_perm_list
    SD _TOWER_XPLODE12 - _tower_perm_list
    SD 0


;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _soul_anims
_soul_anims:

_SOUL_STBREAK1:
    SD _SOUL_STBREAK1_TPG - _soul_anims
    SW 74,53,0,0
    SD _STBREAK_P - _soul_anims
_SOUL_STBREAK1_TPG:
    SW 2,   165,    16,    0

_SOUL_STBREAK2:
    SD _SOUL_STBREAK2_TPG - _soul_anims
    SW 90,54, - 73,0
    SD _STBREAK_P - _soul_anims
_SOUL_STBREAK2_TPG:
    SW 1,   101,    89,    0

_SOUL_STBREAK3:
    SD _SOUL_STBREAK3_TPG - _soul_anims
    SW 71,54,0,0
    SD _STBREAK_P - _soul_anims
_SOUL_STBREAK3_TPG:
    SW 2,     1,     1,    0

    ALIGN 4
    PUBLIC _a_soul_na_do
_a_soul_na_do:
    SD _SONADO1 - _soul_anims
    SD _SONADO2 - _soul_anims
    SD _SONADO3 - _soul_anims
    SD _SONADO4 - _soul_anims
    SD _SONADO5 - _soul_anims
    SD _SONADO6 - _soul_anims
    SD _SONADO7 - _soul_anims
    SD _SONADO8 - _soul_anims
    SD _SONADO9 - _soul_anims
    SD _SONADO10 - _soul_anims
    SD _SONADO11 - _soul_anims
    SD _SONADO12 - _soul_anims
    SD ani_jump,_a_soul_na_do - _soul_anims

_SONADO1:
    SD _SONADO1_TPG - _soul_anims
    SW 34, 83, 0, 0
    SD _SONADO_P - _soul_anims
_SONADO1_TPG:
    SW 4,    37,     1,    0

_SONADO2:
    SD _SONADO2_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO2_TPG:
    SW 4,   181,     1,    0

_SONADO3:
    SD _SONADO3_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO3_TPG:
    SW 4,    73,    84,    0

_SONADO4:
    SD _SONADO4_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO4_TPG:
    SW 4,   181,    84,    0

_SONADO5:
    SD _SONADO5_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO5_TPG:
    SW 4,    73,     1,    0

_SONADO6:
    SD _SONADO6_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO6_TPG:
    SW 4,   217,     1,    0

_SONADO7:
    SD _SONADO7_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO7_TPG:
    SW 4,    37,    84,    0

_SONADO8:
    SD _SONADO8_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO8_TPG:
    SW 4,   145,    84,    0

_SONADO9:
    SD _SONADO9_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO9_TPG:
    SW 4,   109,     1,    0

_SONADO10:
    SD _SONADO10_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO10_TPG:
    SW 4,   145,     1,    0

_SONADO11:
    SD _SONADO11_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO11_TPG:
    SW 4,     1,    31,    0

_SONADO12:
    SD _SONADO12_TPG - _soul_anims
    SW 34, 83, 0, 0
_SONADO12_TPG:
    SW 4,   109,    84,    0

;*********************************
;** TOWER ANIMATIONS            **
;*********************************
    ALIGN 4
    PUBLIC _tower_anims
_tower_anims:

    PUBLIC _a_torch
_a_torch:
    SD _BALFIRE1 - _tower_anims
    SD _BALFIRE2 - _tower_anims
    SD _BALFIRE3 - _tower_anims
    SD _BALFIRE4 - _tower_anims
    SD _BALFIRE5 - _tower_anims
    SD _BALFIRE6 - _tower_anims
    SD ani_jump
    SD _a_torch - _tower_anims

_BALFIRE1:
    SD _BALFIRE1_TPG - _tower_anims
    SW 29, 33, 0,  - 3
    SD _BALFIRE_P - _tower_anims
_BALFIRE1_TPG:
    SW 4,   217,    84,    0

_BALFIRE2:
    SD _BALFIRE2_TPG - _tower_anims
    SW 29, 29, 0,  - 8
_BALFIRE2_TPG:
    SW 4,     1,   114,    0

_BALFIRE3:
    SD _BALFIRE3_TPG - _tower_anims
    SW 29, 29, 0,  - 8
_BALFIRE3_TPG:
    SW 4,    37,   167,    0

_BALFIRE4:
    SD _BALFIRE4_TPG - _tower_anims
    SW 29, 34, 0,  - 2
_BALFIRE4_TPG:
    SW 4,    69,   167,    0

_BALFIRE5:
    SD _BALFIRE5_TPG - _tower_anims
    SW 29, 36, 0,  - 1
_BALFIRE5_TPG:
    SW 4,   101,   167,    0

_BALFIRE6:
    SD _BALFIRE6_TPG - _tower_anims
    SW 29, 37, 0, 0
_BALFIRE6_TPG:
    SW 4,   133,   167,    0

    ALIGN 4
_TOWER_SMALL01:
    SD _TOWER_SMALL01_TPG - _tower_anims
    SW 9, 12, 5, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL01_TPG:
    SW 2,   133,   159,    0

_TOWER_SMALL02:
    SD _TOWER_SMALL02_TPG - _tower_anims
    SW 7, 12, 4, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL02_TPG:
    SW 0,   245,   242,     0

_TOWER_SMALL03:
    SD _TOWER_SMALL03_TPG - _tower_anims
    SW 8, 12, 4, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL03_TPG:
    SW 0,   101,   168,     0

_TOWER_SMALL04:
    SD _TOWER_SMALL04_TPG - _tower_anims
    SW 10, 11, 5, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL04_TPG:
    SW 2,   193,   238,    0

_TOWER_SMALL05:
    SD _TOWER_SMALL05_TPG - _tower_anims
    SW 10, 12, 5, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL05_TPG:
    SW 2,   133,   184,    0

_TOWER_SMALL06:
    SD _TOWER_SMALL06_TPG - _tower_anims
    SW 10, 11, 5, 5
    SD _SMALL_p - _tower_anims
_TOWER_SMALL06_TPG:
    SW 2,   133,   209,    0

_TOWER_SMALL07:
    SD _TOWER_SMALL07_TPG - _tower_anims
    SW 11, 10, 6, 5
    SD _SMALL_p - _tower_anims
_TOWER_SMALL07_TPG:
    SW 2,   133,   149,    0

_TOWER_SMALL08:
    SD _TOWER_SMALL08_TPG - _tower_anims
    SW 12, 13, 6, 7
    SD _SMALL_p - _tower_anims
_TOWER_SMALL08_TPG:
    SW 2,   133,   171,    0

_TOWER_SMALL09:
    SD _TOWER_SMALL09_TPG - _tower_anims
    SW 11, 12, 6, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL09_TPG:
    SW 2,   181,   238,    0

_TOWER_SMALL10:
    SD _TOWER_SMALL10_TPG - _tower_anims
    SW 10, 13, 6, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL10_TPG:
    SW 2,   205,   238,    0

_TOWER_SMALL11:
    SD _TOWER_SMALL11_TPG - _tower_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL11_TPG:
    SW 2,   133,   196,    0

_TOWER_SMALL12:
    SD _TOWER_SMALL12_TPG - _tower_anims
    SW 9, 13, 5, 6
    SD _SMALL_p - _tower_anims
_TOWER_SMALL12_TPG:
    SW 2,   133,   220,    0

_TOWER_MEDIUM01:
    SD _TOWER_MEDIUM01_TPG - _tower_anims
    SW 16, 17, 8, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM01_TPG:
    SW 2,   237,    88,    0

_TOWER_MEDIUM02:
    SD _TOWER_MEDIUM02_TPG - _tower_anims
    SW 15, 17, 8, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM02_TPG:
    SW 2,   145,   237,    0

_TOWER_MEDIUM03:
    SD _TOWER_MEDIUM03_TPG - _tower_anims
    SW 16, 15, 9, 6
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM03_TPG:
    SW 2,   165,   238,    0

_TOWER_MEDIUM04:
    SD _TOWER_MEDIUM04_TPG - _tower_anims
    SW 17, 17, 9, 7
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM04_TPG:
    SW 2,   145,   173,    0

_TOWER_MEDIUM05:
    SD _TOWER_MEDIUM05_TPG - _tower_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM05_TPG:
    SW 2,   225,   185,    0

_TOWER_MEDIUM06:
    SD _TOWER_MEDIUM06_TPG - _tower_anims
    SW 17, 19, 9, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM06_TPG:
    SW 2,   145,   207,    0

_TOWER_MEDIUM07:
    SD _TOWER_MEDIUM07_TPG - _tower_anims
    SW 17, 18, 10, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM07_TPG:
    SW 0,   109,   233,    0

_TOWER_MEDIUM08:
    SD _TOWER_MEDIUM08_TPG - _tower_anims
    SW 17, 15, 10, 7
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM08_TPG:
    SW 1,   169,   230,    0

_TOWER_MEDIUM09:
    SD _TOWER_MEDIUM09_TPG - _tower_anims
    SW 17, 15, 10, 8
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM09_TPG:
    SW 2,   145,   158,    0

_TOWER_MEDIUM10:
    SD _TOWER_MEDIUM10_TPG - _tower_anims
    SW 17, 17, 9, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM10_TPG:
    SW 2,   145,   190,    0

_TOWER_MEDIUM11:
    SD _TOWER_MEDIUM11_TPG - _tower_anims
    SW 16, 18, 8, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM11_TPG:
    SW 3,   129,   149,    0

_TOWER_MEDIUM12:
    SD _TOWER_MEDIUM12_TPG - _tower_anims
    SW 15, 18, 8, 9
    SD _MEDIUM_p - _tower_anims
_TOWER_MEDIUM12_TPG:
    SW 3,   129,   167,    0

_TOWER_LARGE01:
    SD _TOWER_LARGE01_TPG - _tower_anims
    SW 42, 31, 24, 17
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE01_TPG:
    SW 3,   205,    30,    0

_TOWER_LARGE02:
    SD _TOWER_LARGE02_TPG - _tower_anims
    SW 46, 30, 25, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE02_TPG:
    SW 3,   105,    58,    0

_TOWER_LARGE03:
    SD _TOWER_LARGE03_TPG - _tower_anims
    SW 40, 30, 20, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE03_TPG:
    SW 3,    89,   209,    0

_TOWER_LARGE04:
    SD _TOWER_LARGE04_TPG - _tower_anims
    SW 41, 30, 18, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE04_TPG:
    SW 3,    49,   179,    0

_TOWER_LARGE05:
    SD _TOWER_LARGE05_TPG - _tower_anims
    SW 34, 30, 13, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE05_TPG:
    SW 4,     1,     1,    0

_TOWER_LARGE06:
    SD _TOWER_LARGE06_TPG - _tower_anims
    SW 26, 29, 9, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE06_TPG:
    SW 0,   109,   204,    0

_TOWER_LARGE07:
    SD _TOWER_LARGE07_TPG - _tower_anims
    SW 38, 29, 16, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE07_TPG:
    SW 3,    49,   209,    0

_TOWER_LARGE08:
    SD _TOWER_LARGE08_TPG - _tower_anims
    SW 45, 29, 22, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE08_TPG:
    SW 3,    53,   150,    0

_TOWER_LARGE09:
    SD _TOWER_LARGE09_TPG - _tower_anims
    SW 42, 29, 22, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE09_TPG:
    SW 3,     1,   216,    0

_TOWER_LARGE10:
    SD _TOWER_LARGE10_TPG - _tower_anims
    SW 40, 29, 23, 16
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE10_TPG:
    SW 3,   157,   198,    0

_TOWER_LARGE11:
    SD _TOWER_LARGE11_TPG - _tower_anims
    SW 38, 30, 25, 17
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE11_TPG:
    SW 3,   205,   109,    0

_TOWER_LARGE12:
    SD _TOWER_LARGE12_TPG - _tower_anims
    SW 30, 30, 22, 17
    SD _MEDIUM_p - _tower_anims
_TOWER_LARGE12_TPG:
    SW 4,    65,   201,    0

_TOWER_XPLODE01:
    SD _TOWER_XPLODE01_TPG - _tower_anims
    SW 7, 10, 3, 9
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE01_TPG:
    SW 0,   245,   232,     0

_TOWER_XPLODE02:
    SD _TOWER_XPLODE02_TPG - _tower_anims
    SW 9, 9, 4, 10
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE02_TPG:
    SW 1,   169,   245,    0

_TOWER_XPLODE03:
    SD _TOWER_XPLODE03_TPG - _tower_anims
    SW 14, 10, 6, 12
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE03_TPG:
    SW 2,    97,   244,    0

_TOWER_XPLODE04:
    SD _TOWER_XPLODE04_TPG - _tower_anims
    SW 20, 11, 9, 12
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE04_TPG:
    SW 2,   145,   226,    0

_TOWER_XPLODE05:
    SD _TOWER_XPLODE05_TPG - _tower_anims
    SW 26, 10, 11, 9
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE05_TPG:
    SW 0,   109,   194,    0

_TOWER_XPLODE06:
    SD _TOWER_XPLODE06_TPG - _tower_anims
    SW 31, 9, 14, 7
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE06_TPG:
    SW 2,    65,   244,    0

_TOWER_XPLODE07:
    SD _TOWER_XPLODE07_TPG - _tower_anims
    SW 35, 8, 15, 5
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE07_TPG:
    SW 0,    41,   246,    0

_TOWER_XPLODE08:
    SD _TOWER_XPLODE08_TPG - _tower_anims
    SW 38, 8, 16, 5
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE08_TPG:
    SW 0,     1,   246,    0

_TOWER_XPLODE09:
    SD _TOWER_XPLODE09_TPG - _tower_anims
    SW 40, 8, 17, 5
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE09_TPG:
    SW 0,   201,   242,    0

_TOWER_XPLODE10:
    SD _TOWER_XPLODE10_TPG - _tower_anims
    SW 42, 7, 18, 4
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE10_TPG:
    SW 0,   201,   232,    0

_TOWER_XPLODE11:
    SD _TOWER_XPLODE11_TPG - _tower_anims
    SW 43, 3, 18, 1
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE11_TPG:
    SW 0,   201,   239,    0

_TOWER_XPLODE12:
    SD _TOWER_XPLODE12_TPG - _tower_anims
    SW 45, 3, 19, 1
    SD _SMALL_p - _tower_anims
_TOWER_XPLODE12_TPG:
    SW 0,   205,   229,    0

    ALIGN 4
    PUBLIC _a_tower_small_rock
_a_tower_small_rock:
    SD _TOWER_SMALL01 - _tower_anims
    SD _TOWER_SMALL02 - _tower_anims
    SD _TOWER_SMALL03 - _tower_anims
    SD _TOWER_SMALL04 - _tower_anims
    SD _TOWER_SMALL05 - _tower_anims
    SD _TOWER_SMALL06 - _tower_anims
_a_tower_small_rock2:
    SD _TOWER_SMALL07 - _tower_anims
    SD _TOWER_SMALL08 - _tower_anims
    SD _TOWER_SMALL09 - _tower_anims
    SD _TOWER_SMALL10 - _tower_anims
    SD _TOWER_SMALL11 - _tower_anims
    SD _TOWER_SMALL12 - _tower_anims
    SD ani_jump,_a_tower_small_rock - _tower_anims

    PUBLIC _a_tower_med_rock
_a_tower_med_rock:
    SD _TOWER_MEDIUM01 - _tower_anims
    SD _TOWER_MEDIUM02 - _tower_anims
    SD _TOWER_MEDIUM03 - _tower_anims
    SD _TOWER_MEDIUM04 - _tower_anims
    SD _TOWER_MEDIUM05 - _tower_anims
    SD _TOWER_MEDIUM06 - _tower_anims
    SD _TOWER_MEDIUM07 - _tower_anims
    SD _TOWER_MEDIUM08 - _tower_anims
    SD _TOWER_MEDIUM09 - _tower_anims
    SD _TOWER_MEDIUM10 - _tower_anims
    SD _TOWER_MEDIUM11 - _tower_anims
    SD _TOWER_MEDIUM12 - _tower_anims
    SD ani_jump,_a_tower_med_rock - _tower_anims

    PUBLIC _a_tower_large_rock
_a_tower_large_rock:
    SD _TOWER_LARGE01 - _tower_anims
    SD _TOWER_LARGE02 - _tower_anims
    SD _TOWER_LARGE03 - _tower_anims
    SD _TOWER_LARGE04 - _tower_anims
    SD _TOWER_LARGE05 - _tower_anims
    SD _TOWER_LARGE06 - _tower_anims
    SD _TOWER_LARGE07 - _tower_anims
    SD _TOWER_LARGE08 - _tower_anims
    SD _TOWER_LARGE09 - _tower_anims
    SD _TOWER_LARGE10 - _tower_anims
    SD _TOWER_LARGE11 - _tower_anims
    SD _TOWER_LARGE12 - _tower_anims
    SD ani_jump,_a_tower_large_rock - _tower_anims

    PUBLIC _a_tower_crumple
_a_tower_crumple:
    SD _TOWER_XPLODE01 - _tower_anims
    SD _TOWER_XPLODE02 - _tower_anims
    SD _TOWER_XPLODE03 - _tower_anims
    SD _TOWER_XPLODE04 - _tower_anims
    SD _TOWER_XPLODE05 - _tower_anims
    SD _TOWER_XPLODE06 - _tower_anims
    SD _TOWER_XPLODE07 - _tower_anims
    SD _TOWER_XPLODE08 - _tower_anims
    SD _TOWER_XPLODE09 - _tower_anims
    SD _TOWER_XPLODE10 - _tower_anims
    SD _TOWER_XPLODE11 - _tower_anims
    SD _TOWER_XPLODE12 - _tower_anims
    SD 0

_PAL:
    include BKGDSOUL.PAL

    ALIGN 4
_IMG:
    include BKGDSOUL.IMG

    ALIGN 4
    include BKGDSOUL.FLR

END_BKGD
