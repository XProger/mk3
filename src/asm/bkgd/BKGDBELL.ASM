;******************************************************************************
; File: mkbell.s
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Bell Module
;*******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
MKBELL6BMOD:
    SW 574,   211
    SD 43, MKBELL6_BLK - MKBELL6BMOD, MKBELL_HDR - MKBELL6BMOD, _MKBELL_CLT - MKBELL6BMOD

    ALIGN 4
MKBELL6_BLK:
    SW 9,    10,    64, 00100H,     1
    SW 9,    67,    64, 00200H,     0
    SW 10,   136,    64, 00100H,     2
    SW 23,    10,    64, 00100H,     3
    SW 30,    10,    64, 00100H,     4
    SW 41,   128,    64, 00100H,     5
    SW 46,    10,    64, 00100H,     6
    SW 61,    82,    64, 00200H,     8
    SW 63,   137,    64, 00100H,    10
    SW 63,   178,    64, 00100H,     9
    SW 81,    38,    64, 00100H,    11
    SW 118,    46,    64, 00100H,    13
    SW 118,    92,    64, 00200H,    14
    SW 121,   135,    64, 00100H,    15
    SW 155,   138,    64, 00100H,    18
    SW 156,    55,    64, 00100H,    19
    SW 210,    95,    64, 00200H,    22
    SW 211,    58,    64, 00300H,    23
    SW 212,   114,    64, 00300H,    24
    SW 245,   137,    64, 00100H,    27
    SW 247,    60,    64, 00100H,    28
    SW 285,    60,    64, 00100H,    34
    SW 285,   137,    64, 00100H,    33
    SW 325,    58,    64, 00100H,    36
    SW 327,   132,    64, 00100H,    37
    SW 329,   102,    64, 00200H,    38
    SW 359,   137,    64, 00100H,    40
    SW 360,    55,    64, 00110H,    19
    SW 416,    49,    64, 00100H,    45
    SW 416,    92,    64, 00200H,    44
    SW 417,   137,    64, 00100H,    46
    SW 423,   178,    64, 00110H,     9
    SW 451,   137,    64, 00100H,    47
    SW 454,    41,    64, 00100H,    48
    SW 477,   137,    64, 00100H,    49
    SW 478,    31,    64, 00100H,    50
    SW 490,    10,    64, 00100H,    51
    SW 508,    10,    64, 00110H,     4
    SW 509,   107,    64, 00100H,    53
    SW 512,    11,    64, 00100H,    54
    SW 531,    10,    64, 00100H,    55
    SW 531,    67,    64, 00200H,    56
    SW 531,   137,    64, 00100H,    57

    ALIGN 4
MKBELL1BMOD:
    SW 562,   199
    SD 6, MKBELL1_BLK - MKBELL1BMOD, MKBELL_HDR - MKBELL1BMOD, _MKBELL_CLT - MKBELL1BMOD

    ALIGN 4
MKBELL1_BLK:
    SW 53,    46,    64, 00500H,    31
    SW 55,    13,    64, 00500H,    32
    SW 262,    46,    64, 00500H,    31
    SW 264,    13,    64, 00500H,    32
    SW 506,    46,    64, 00500H,    31
    SW 508,    12,    64, 00500H,    32

    ALIGN 4
MKBELL5BMOD:
    SW 546,    71
    SD 2, MKBELL5_BLK - MKBELL5BMOD, MKBELL_HDR - MKBELL5BMOD, _MKBELL_CLT - MKBELL5BMOD

    ALIGN 4
MKBELL5_BLK:
    SW 35,    16,    64, 00500H,    20
    SW 434,    16,    64, 00500H,    20

    ALIGN 4
MKBELL4BMOD:
    SW 607,   211
    SD 10, MKBELL4_BLK - MKBELL4BMOD, MKBELL_HDR - MKBELL4BMOD, _MKBELL_CLT - MKBELL4BMOD

    ALIGN 4
MKBELL4_BLK:
    SW 50,   181,    64, 00400H,    16
    SW 110,   181,    64, 00400H,    21
    SW 177,   181,    64, 00400H,    30
    SW 239,    23,    64, 00400H,    35
    SW 265,   162,    64, 00400H,    39
    SW 320,   162,    64, 00400H,    42
    SW 378,    23,    64, 00410H,    35
    SW 404,   181,    64, 00410H,    30
    SW 467,   181,    64, 00410H,    21
    SW 535,   181,    64, 00410H,    16

    ALIGN 4
MKBELL3BMOD:
    SW 644,   244
    SD 10, MKBELL3_BLK - MKBELL3BMOD, MKBELL_HDR - MKBELL3BMOD, _MKBELL_CLT - MKBELL3BMOD

    ALIGN 4
MKBELL3_BLK:
    SW 98,    16,    64, 00600H,    25
    SW 98,    46,    64, 00600H,    25
    SW 98,   146,    64, 00600H,    26
    SW 497,    18,    64, 00600H,    59
    SW 498,    46,    64, 00600H,    60
    SW 539,    44,    64, 00600H,    61
    SW 577,    17,    64, 00600H,    59
    SW 618,   146,    64, 00600H,    62
    SW 620,    13,    64, 00600H,    25
    SW 620,    46,    64, 00600H,    25

    ALIGN 4
MKBELL2BMOD:
    SW 845,   225
    SD 10, MKBELL2_BLK - MKBELL2BMOD, MKBELL_HDR - MKBELL2BMOD, _MKBELL_CLT - MKBELL2BMOD

    ALIGN 4
MKBELL2_BLK:
    SW 27,   187,    64, 00400H,    12
    SW 80,   187,    64, 00400H,    17
    SW 186,   187,    64, 00400H,    29
    SW 297,    21,    64, 00400H,    41
    SW 342,   165,    64, 00400H,    43
    SW 426,   166,    64, 00400H,    52
    SW 501,    21,    64, 00400H,    58
    SW 545,   187,    64, 00410H,    29
    SW 655,   187,    64, 00410H,    17
    SW 760,   187,    64, 00410H,    12

    ALIGN 4
MKBELL7BMOD:
    SW 98,    85
    SD 1, MKBELL7_BLK - MKBELL7BMOD, MKBELL_HDR - MKBELL7BMOD, _MKBELL_CLT - MKBELL7BMOD

    ALIGN 4
MKBELL7_BLK:
    SW 20,    10,    64, 00000H,     7

    ALIGN 4
MKBELL_HDR:
    SW 1,   201,     1,    52,    69
    SW 3,    73,   119,    16,    59
    SW 3,   161,   101,    32,    67
    SW 3,    65,   178,    24,    57
    SW 0,    65,   229,    32,    14
    SW 3,   157,   168,    24,    75
    SW 3,    89,    47,    36,    80
    SW 1,     1,    91,    72,    64
    SW 0,   161,   243,    60,     9
    SW 0,   165,     1,    88,    25
    SW 2,    65,    83,    60,    41
    SW 2,   201,   193,    40,    45
    SW 2,   137,   101,    56,    26
    SW 3,    89,     1,    40,    46
    SW 3,   129,     1,    40,    44
    SW 3,   125,    47,    36,    43
    SW 1,    69,   218,    60,    24
    SW 0,     1,   203,   108,    26
    SW 2,   137,    61,    60,    40
    SW 2,     1,   182,    56,    41
    SW 1,    73,    91,    72,    46
    SW 0,   161,   219,    68,    24
    SW 1,   141,   176,    12,    43
    SW 3,   161,    45,    36,    56
    SW 3,   197,    42,    36,    64
    SW 0,   245,    94,     8,   100
    SW 1,   145,    91,     8,    85
    SW 3,   169,     1,    40,    41
    SW 3,   209,     1,    40,    37
    SW 0,     1,   177,   112,    26
    SW 0,     1,   229,    64,    24
    SW 2,   125,    83,    12,   135
    SW 0,   245,   194,     8,    50
    SW 1,   201,   202,    44,    41
    SW 3,     1,    83,    40,    37
    SW 4,     1,     1,    28,   182
    SW 3,     1,   120,    36,    44
    SW 3,   193,   106,    32,    46
    SW 2,     1,   223,    28,    30
    SW 2,    61,   167,    56,    43
    SW 2,     1,   141,    60,    41
    SW 1,   153,    44,    48,   192
    SW 2,    65,   124,    60,    43
    SW 0,   161,    94,    84,    48
    SW 3,    37,   120,    36,    45
    SW 3,    45,    76,    40,    43
    SW 3,    89,   127,    36,    41
    SW 3,   225,   135,    28,    41
    SW 3,   193,   152,    24,    51
    SW 3,     1,   164,    32,    42
    SW 3,   125,    90,    36,    59
    SW 1,   129,   219,    24,    21
    SW 1,     1,    44,    76,    47
    SW 4,    29,     1,    24,    96
    SW 3,   233,    38,    20,    97
    SW 3,    33,   165,    32,    57
    SW 3,    89,   168,    32,    70
    SW 3,   125,   149,    32,    66
    SW 2,   201,     1,    48,   192
    SW 0,   237,   210,     8,    30
    SW 2,   137,   167,    44,    68
    SW 0,   113,   177,    48,    70
    SW 2,   241,   193,     8,    55

    ALIGN 4
_MKBELL_CLT:
    SD BEMOON_P     - _MKBELL_CLT
    SD BELWAL_P     - _MKBELL_CLT
    SD BELPIL_P     - _MKBELL_CLT
    SD BELWL2_P     - _MKBELL_CLT
    SD BELSTR_P     - _MKBELL_CLT
    SD BELLS_P      - _MKBELL_CLT
    SD ROPE_P       - _MKBELL_CLT

    ALIGN 4
    PUBLIC _bell_module
_bell_module:
    SW (32*32*4) + (32*0) + 0      ; autoerase color
    SW 000H                        ; initial world y
    SW 220                         ; ground y
    SW 0 ; - 320/2                 ; initial world x
    SW 0fef0H                      ; scroll left limit
    SW 120 + 160                   ; scroll right limit
    SD calla_bell                  ; routine to call
    SD scroll_bell                 ; scroll table
    SD dlists_bell
    SD bakmods
    SD MKBELL1BMOD - _bell_module         ; _baklst1 = fore rope
    SW 000H,0ffb0H
    SD MKBELL2BMOD - _bell_module         ; _baklst2 = fore wall
    SW 000H,0ffd0H
    SD MKBELL3BMOD - _bell_module         ; _baklst3 = mid ropes
    SW 000H,0ffd4H
    SD MKBELL4BMOD - _bell_module         ; _baklst4 = mid wall
    SW 0ffecH,0ffd0H
    SD MKBELL5BMOD - _bell_module         ; _baklst5 = mid bell
    SW 000H,0ffa0H
    SD MKBELL6BMOD - _bell_module         ; _baklst6 = back wall
    SW 000H,0ffdaH
    SD MKBELL7BMOD - _bell_module         ; _baklst7 = moon
    SW 020H,023H

    SD CENTER_X
    SD MKBELL1BMOD - _bell_module,worldtlx1
    SD MKBELL2BMOD - _bell_module,worldtlx2
    SD MKBELL3BMOD - _bell_module,worldtlx3
    SD MKBELL4BMOD - _bell_module,worldtlx4
    SD MKBELL5BMOD - _bell_module,worldtlx5
    SD MKBELL6BMOD - _bell_module,worldtlx6
    SD MKBELL7BMOD - _bell_module,worldtlx7
    SD END_LIST

    SD FL_BELL - _bell_module              ; sag
    SD _BELFLR_P - _bell_module            ; palette for floor
    SD 65                                  ; floor height
    SD scrollx2                            ; which scroll variable to follow
    SD skew_7

    ALIGN 4
    PUBLIC _bell_perm_list
_bell_perm_list:
    SD _BELLHOLE2   - _bell_perm_list
    SD _BELLHOLE1A  - _bell_perm_list
    SD _BELLHOLE1B  - _bell_perm_list
    SD _EJBSPIKE    - _bell_perm_list
    SD 0

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
MKTOWERBMOD:
    SW 348,   359
    SD 22, MKTOWER_BLK - MKTOWERBMOD, MKBELL2_HDR - MKTOWERBMOD, _MKBELL2_CLT - MKTOWERBMOD

    ALIGN 4
MKTOWER_BLK:
    SW 13,    98,    64, 00400H,     0
    SW 13,   180,    64, 00400H,     1
    SW 13,   261,    64, 00100H,     2
    SW 13,   284,    64, 00000H,     3
    SW 81,    93,    64, 00300H,     5
    SW 81,   136,    64, 00300H,     4
    SW 81,   179,    64, 00300H,     6
    SW 123,   179,    64, 00300H,     8
    SW 123,   222,    64, 00300H,     7
    SW 173,   261,    64, 00100H,    10
    SW 173,   284,    64, 00000H,     9
    SW 177,   110,    64, 00200H,    12
    SW 177,   185,    64, 00300H,    11
    SW 178,    49,    64, 00200H,    13
    SW 191,   184,    64, 00400H,    14
    SW 194,   101,    64, 00200H,    15
    SW 200,    42,    64, 00200H,    16
    SW 228,   110,    64, 00200H,    17
    SW 253,    48,    64, 00200H,    18
    SW 256,   184,    64, 00300H,    19
    SW 270,   138,    64, 00400H,    21
    SW 270,   201,    64, 00400H,    20

    ALIGN 4
MKBELL2_HDR:
    SW 1,     1,   155,    68,    82
    SW 1,    73,   137,    68,    81
    SW 0,     1,     1,   164,    23
    SW 0,     1,    47,   160,    65
    SW 1,     1,     1,   100,    43
    SW 1,   101,     1,   100,    43
    SW 3,     1,     1,    44,    82
    SW 2,   137,   127,    56,    40
    SW 2,    57,   210,    56,    43
    SW 0,     1,   112,   160,    65
    SW 0,     1,    24,   164,    23
    SW 3,   237,   176,    16,    77
    SW 1,   201,    70,    52,    75
    SW 2,   181,   167,    20,    62
    SW 2,     1,     1,    68,    77
    SW 0,   161,   210,    76,     9
    SW 1,   201,   145,    52,    57
    SW 3,    45,     1,    44,    75
    SW 3,   217,   176,    20,    53
    SW 4,    53,     1,    16,    77
    SW 2,   137,     1,    64,    60
    SW 2,     1,    78,    64,    63
    SW 2,    69,     1,    68,    82

    ALIGN 4
_MKBELL2_CLT:
	SD _BELFLR_P    - _MKBELL2_CLT
	SD TOWOOD_P     - _MKBELL2_CLT
	SD BLUST_P      - _MKBELL2_CLT
	SD BSTEP_P      - _MKBELL2_CLT
	SD TOWAL_P      - _MKBELL2_CLT

    ALIGN 4
    PUBLIC _bell2_module
_bell2_module:
    SW (32*32*4) + (32*0) + 0  ; autoerase color
    SW 000H                    ; initial world y
    SW 0e7H                    ; ground y
    SW 320                     ; initial world x
    SW 0                       ; scroll left limit
    SW 640                     ; scroll right limit
    SD calla_bell              ; routine to call
    SD scroll_bell             ; scroll table
    SD dlists_bell

    SD bakmods
    SD SKIP_BAKMOD             ; _baklst1 =
    SD SKIP_BAKMOD             ; _baklst2 =
    SD SKIP_BAKMOD             ; _baklst3 =
    SD SKIP_BAKMOD             ; _baklst4 =
    SD SKIP_BAKMOD             ; _baklst5 =
    SD SKIP_BAKMOD             ; _baklst6 =
    SD SKIP_BAKMOD             ; _baklst7 =
    SD MKTOWERBMOD - _bell2_module ; _baklst8 = the only plane
    SW 000H, - 070H

    SD CENTER_X
    SD MKTOWERBMOD - _bell2_module,worldtlx8
    SD 0,0

;*********************************
;**         ANIMATIONS          **
;*********************************
    PUBLIC _bell_anims
_bell_anims:

_BELLHOLE2:
    SD _BELLHOLE2_TPG - _bell_anims
    SW 75, 47, 0, 0
    SD _BELHOLE_P - _bell_anims
_BELLHOLE2_TPG:
    SW 1,    77,    44,    0

_BELLHOLE1A:
    SD _BELLHOLE1A_TPG - _bell_anims
    SW 86, 68, 0, 0
    SD _BELHOLE_P - _bell_anims
_BELLHOLE1A_TPG:
    SW 0,   165,    26,    0

_BELLHOLE1B:
    SD _BELLHOLE1B_TPG - _bell_anims
    SW 83, 68, 0, 0
    SD _BELHOLE_P - _bell_anims
_BELLHOLE1B_TPG:
    SW 0,   161,   142,    0

_EJBSPIKE:
    SD _EJBSPIKE_TPG - _bell_anims
    SW 14, 118, 0, 0
    SD _SPIKE_P - _bell_anims
_EJBSPIKE_TPG:
    SW 4,    69,     1,    0

;*********************************
;**  FLOOR DATA                 **
;*********************************
FL_BELL:
    include BKGDBELL.FLR

_PAL:
    include BKGDBELL.PAL

_IMG:
    include BKGDBELL.IMG

END_BKGD
