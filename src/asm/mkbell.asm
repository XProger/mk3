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

    include mkchar.i
    include mkbkgd.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

    PUBLIC _MKBELL_START
    PUBLIC _MKBELL_END
_MKBELL_START:
_START:

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
MKBELL6BMOD:
    DW   574,   211
    DD    43, MKBELL6_BLK - MKBELL6BMOD, MKBELL_HDR - MKBELL6BMOD, _MKBELL_CLT - MKBELL6BMOD

    ALIGN 4
MKBELL6_BLK:
    DW     9,    10,    64, 00100H,     1
    DW     9,    67,    64, 00200H,     0
    DW    10,   136,    64, 00100H,     2
    DW    23,    10,    64, 00100H,     3
    DW    30,    10,    64, 00100H,     4
    DW    41,   128,    64, 00100H,     5
    DW    46,    10,    64, 00100H,     6
    DW    61,    82,    64, 00200H,     8
    DW    63,   137,    64, 00100H,    10
    DW    63,   178,    64, 00100H,     9
    DW    81,    38,    64, 00100H,    11
    DW   118,    46,    64, 00100H,    13
    DW   118,    92,    64, 00200H,    14
    DW   121,   135,    64, 00100H,    15
    DW   155,   138,    64, 00100H,    18
    DW   156,    55,    64, 00100H,    19
    DW   210,    95,    64, 00200H,    22
    DW   211,    58,    64, 00300H,    23
    DW   212,   114,    64, 00300H,    24
    DW   245,   137,    64, 00100H,    27
    DW   247,    60,    64, 00100H,    28
    DW   285,    60,    64, 00100H,    34
    DW   285,   137,    64, 00100H,    33
    DW   325,    58,    64, 00100H,    36
    DW   327,   132,    64, 00100H,    37
    DW   329,   102,    64, 00200H,    38
    DW   359,   137,    64, 00100H,    40
    DW   360,    55,    64, 00110H,    19
    DW   416,    49,    64, 00100H,    45
    DW   416,    92,    64, 00200H,    44
    DW   417,   137,    64, 00100H,    46
    DW   423,   178,    64, 00110H,     9
    DW   451,   137,    64, 00100H,    47
    DW   454,    41,    64, 00100H,    48
    DW   477,   137,    64, 00100H,    49
    DW   478,    31,    64, 00100H,    50
    DW   490,    10,    64, 00100H,    51
    DW   508,    10,    64, 00110H,     4
    DW   509,   107,    64, 00100H,    53
    DW   512,    11,    64, 00100H,    54
    DW   531,    10,    64, 00100H,    55
    DW   531,    67,    64, 00200H,    56
    DW   531,   137,    64, 00100H,    57

    ALIGN 4
MKBELL1BMOD:
    DW   562,   199
    DD     6, MKBELL1_BLK - MKBELL1BMOD, MKBELL_HDR - MKBELL1BMOD, _MKBELL_CLT - MKBELL1BMOD

    ALIGN 4
MKBELL1_BLK:
    DW    53,    46,    64, 00500H,    31
    DW    55,    13,    64, 00500H,    32
    DW   262,    46,    64, 00500H,    31
    DW   264,    13,    64, 00500H,    32
    DW   506,    46,    64, 00500H,    31
    DW   508,    12,    64, 00500H,    32

    ALIGN 4
MKBELL5BMOD:
    DW   546,    71
    DD     2, MKBELL5_BLK - MKBELL5BMOD, MKBELL_HDR - MKBELL5BMOD, _MKBELL_CLT - MKBELL5BMOD

    ALIGN 4
MKBELL5_BLK:
    DW    35,    16,    64, 00500H,    20
    DW   434,    16,    64, 00500H,    20

    ALIGN 4
MKBELL4BMOD:
    DW   607,   211
    DD    10, MKBELL4_BLK - MKBELL4BMOD, MKBELL_HDR - MKBELL4BMOD, _MKBELL_CLT - MKBELL4BMOD

    ALIGN 4
MKBELL4_BLK:
    DW    50,   181,    64, 00400H,    16
    DW   110,   181,    64, 00400H,    21
    DW   177,   181,    64, 00400H,    30
    DW   239,    23,    64, 00400H,    35
    DW   265,   162,    64, 00400H,    39
    DW   320,   162,    64, 00400H,    42
    DW   378,    23,    64, 00410H,    35
    DW   404,   181,    64, 00410H,    30
    DW   467,   181,    64, 00410H,    21
    DW   535,   181,    64, 00410H,    16

    ALIGN 4
MKBELL3BMOD:
    DW   644,   244
    DD    10, MKBELL3_BLK - MKBELL3BMOD, MKBELL_HDR - MKBELL3BMOD, _MKBELL_CLT - MKBELL3BMOD

    ALIGN 4
MKBELL3_BLK:
    DW    98,    16,    64, 00600H,    25
    DW    98,    46,    64, 00600H,    25
    DW    98,   146,    64, 00600H,    26
    DW   497,    18,    64, 00600H,    59
    DW   498,    46,    64, 00600H,    60
    DW   539,    44,    64, 00600H,    61
    DW   577,    17,    64, 00600H,    59
    DW   618,   146,    64, 00600H,    62
    DW   620,    13,    64, 00600H,    25
    DW   620,    46,    64, 00600H,    25

    ALIGN 4
MKBELL2BMOD:
    DW   845,   225
    DD    10, MKBELL2_BLK - MKBELL2BMOD, MKBELL_HDR - MKBELL2BMOD, _MKBELL_CLT - MKBELL2BMOD

    ALIGN 4
MKBELL2_BLK:
    DW    27,   187,    64, 00400H,    12
    DW    80,   187,    64, 00400H,    17
    DW   186,   187,    64, 00400H,    29
    DW   297,    21,    64, 00400H,    41
    DW   342,   165,    64, 00400H,    43
    DW   426,   166,    64, 00400H,    52
    DW   501,    21,    64, 00400H,    58
    DW   545,   187,    64, 00410H,    29
    DW   655,   187,    64, 00410H,    17
    DW   760,   187,    64, 00410H,    12

    ALIGN 4
MKBELL7BMOD:
    DW    98,    85
    DD     1, MKBELL7_BLK - MKBELL7BMOD, MKBELL_HDR - MKBELL7BMOD, _MKBELL_CLT - MKBELL7BMOD

    ALIGN 4
MKBELL7_BLK:
    DW    20,    10,    64, 00000H,     7

    ALIGN 4
MKBELL_HDR:
    DW     1,   201,     1,    52,    69
    DW     3,    73,   119,    16,    59
    DW     3,   161,   101,    32,    67
    DW     3,    65,   178,    24,    57
    DW     0,    65,   229,    32,    14
    DW     3,   157,   168,    24,    75
    DW     3,    89,    47,    36,    80
    DW     1,     1,    91,    72,    64
    DW     0,   161,   243,    60,     9
    DW     0,   165,     1,    88,    25
    DW     2,    65,    83,    60,    41
    DW     2,   201,   193,    40,    45
    DW     2,   137,   101,    56,    26
    DW     3,    89,     1,    40,    46
    DW     3,   129,     1,    40,    44
    DW     3,   125,    47,    36,    43
    DW     1,    69,   218,    60,    24
    DW     0,     1,   203,   108,    26
    DW     2,   137,    61,    60,    40
    DW     2,     1,   182,    56,    41
    DW     1,    73,    91,    72,    46
    DW     0,   161,   219,    68,    24
    DW     1,   141,   176,    12,    43
    DW     3,   161,    45,    36,    56
    DW     3,   197,    42,    36,    64
    DW     0,   245,    94,     8,   100
    DW     1,   145,    91,     8,    85
    DW     3,   169,     1,    40,    41
    DW     3,   209,     1,    40,    37
    DW     0,     1,   177,   112,    26
    DW     0,     1,   229,    64,    24
    DW     2,   125,    83,    12,   135
    DW     0,   245,   194,     8,    50
    DW     1,   201,   202,    44,    41
    DW     3,     1,    83,    40,    37
    DW     4,     1,     1,    28,   182
    DW     3,     1,   120,    36,    44
    DW     3,   193,   106,    32,    46
    DW     2,     1,   223,    28,    30
    DW     2,    61,   167,    56,    43
    DW     2,     1,   141,    60,    41
    DW     1,   153,    44,    48,   192
    DW     2,    65,   124,    60,    43
    DW     0,   161,    94,    84,    48
    DW     3,    37,   120,    36,    45
    DW     3,    45,    76,    40,    43
    DW     3,    89,   127,    36,    41
    DW     3,   225,   135,    28,    41
    DW     3,   193,   152,    24,    51
    DW     3,     1,   164,    32,    42
    DW     3,   125,    90,    36,    59
    DW     1,   129,   219,    24,    21
    DW     1,     1,    44,    76,    47
    DW     4,    29,     1,    24,    96
    DW     3,   233,    38,    20,    97
    DW     3,    33,   165,    32,    57
    DW     3,    89,   168,    32,    70
    DW     3,   125,   149,    32,    66
    DW     2,   201,     1,    48,   192
    DW     0,   237,   210,     8,    30
    DW     2,   137,   167,    44,    68
    DW     0,   113,   177,    48,    70
    DW     2,   241,   193,     8,    55

    ALIGN  4
_MKBELL_CLT:
    DD BEMOON_P     - _MKBELL_CLT
    DD BELWAL_P     - _MKBELL_CLT
    DD BELPIL_P     - _MKBELL_CLT
    DD BELWL2_P     - _MKBELL_CLT
    DD BELSTR_P     - _MKBELL_CLT
    DD BELLS_P      - _MKBELL_CLT
    DD ROPE_P       - _MKBELL_CLT

    ALIGN 4
    PUBLIC _bell_module
_bell_module:
    DW  (32*32*4) + (32*0) + 0      ; autoerase color
    DW  000H                        ; initial world y
    DW  220                         ; ground y
    DW  0 ; - 320/2                 ; initial world x
    DW  0fef0H                      ; scroll left limit
    DW  120 + 160                   ; scroll right limit
    DD  _calla_bell                 ; routine to call
    DD  bell_scroll                 ; scroll table
    DD  dlists_bell
    DD  _bakmods
    DD  MKBELL1BMOD - _bell_module         ; _baklst1 = fore rope
    DW  000H,0ffb0H
    DD  MKBELL2BMOD - _bell_module         ; _baklst2 = fore wall
    DW  000H,0ffd0H
    DD  MKBELL3BMOD - _bell_module         ; _baklst3 = mid ropes
    DW  000H,0ffd4H
    DD  MKBELL4BMOD - _bell_module         ; _baklst4 = mid wall
    DW  0ffecH,0ffd0H
    DD  MKBELL5BMOD - _bell_module         ; _baklst5 = mid bell
    DW  000H,0ffa0H
    DD  MKBELL6BMOD - _bell_module         ; _baklst6 = back wall
    DW  000H,0ffdaH
    DD  MKBELL7BMOD - _bell_module         ; _baklst7 = moon
    DW  020H,023H

    DD  CENTER_X
    DD  MKBELL1BMOD - _bell_module,_worldtlx1
    DD  MKBELL2BMOD - _bell_module,_worldtlx2
    DD  MKBELL3BMOD - _bell_module,_worldtlx3
    DD  MKBELL4BMOD - _bell_module,_worldtlx4
    DD  MKBELL5BMOD - _bell_module,_worldtlx5
    DD  MKBELL6BMOD - _bell_module,_worldtlx6
    DD  MKBELL7BMOD - _bell_module,_worldtlx7
    DD  END_LIST

    DD  FL_BELL - _bell_module              ; sag
    DD  _BELFLR_P - _bell_module            ; palette for floor
    DD  65                                  ; floor height
    DD  _scrollx2                           ; which scroll variable to follow
    DD  _skew_7

    ALIGN 4
    PUBLIC _bell_vram_list
_bell_vram_list:
    DD _BELLHOLE2   - _bell_vram_list
    DD _BELLHOLE1A  - _bell_vram_list
    DD _BELLHOLE1B  - _bell_vram_list
    DD _EJBSPIKE    - _bell_vram_list
    DD 0

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
MKTOWERBMOD:
    DW   348,   359
    DD    22, MKTOWER_BLK - MKTOWERBMOD, MKBELL2_HDR - MKTOWERBMOD, _MKBELL2_CLT - MKTOWERBMOD

    ALIGN 4
MKTOWER_BLK:
    DW    13,    98,    64, 00400H,     0
    DW    13,   180,    64, 00400H,     1
    DW    13,   261,    64, 00100H,     2
    DW    13,   284,    64, 00000H,     3
    DW    81,    93,    64, 00300H,     5
    DW    81,   136,    64, 00300H,     4
    DW    81,   179,    64, 00300H,     6
    DW   123,   179,    64, 00300H,     8
    DW   123,   222,    64, 00300H,     7
    DW   173,   261,    64, 00100H,    10
    DW   173,   284,    64, 00000H,     9
    DW   177,   110,    64, 00200H,    12
    DW   177,   185,    64, 00300H,    11
    DW   178,    49,    64, 00200H,    13
    DW   191,   184,    64, 00400H,    14
    DW   194,   101,    64, 00200H,    15
    DW   200,    42,    64, 00200H,    16
    DW   228,   110,    64, 00200H,    17
    DW   253,    48,    64, 00200H,    18
    DW   256,   184,    64, 00300H,    19
    DW   270,   138,    64, 00400H,    21
    DW   270,   201,    64, 00400H,    20

    ALIGN 4
MKBELL2_HDR:
    DW     1,     1,   155,    68,    82
    DW     1,    73,   137,    68,    81
    DW     0,     1,     1,   164,    23
    DW     0,     1,    47,   160,    65
    DW     1,     1,     1,   100,    43
    DW     1,   101,     1,   100,    43
    DW     3,     1,     1,    44,    82
    DW     2,   137,   127,    56,    40
    DW     2,    57,   210,    56,    43
    DW     0,     1,   112,   160,    65
    DW     0,     1,    24,   164,    23
    DW     3,   237,   176,    16,    77
    DW     1,   201,    70,    52,    75
    DW     2,   181,   167,    20,    62
    DW     2,     1,     1,    68,    77
    DW     0,   161,   210,    76,     9
    DW     1,   201,   145,    52,    57
    DW     3,    45,     1,    44,    75
    DW     3,   217,   176,    20,    53
    DW     4,    53,     1,    16,    77
    DW     2,   137,     1,    64,    60
    DW     2,     1,    78,    64,    63
    DW     2,    69,     1,    68,    82

    ALIGN  4
_MKBELL2_CLT:
	DD _BELFLR_P    - _MKBELL2_CLT
	DD TOWOOD_P     - _MKBELL2_CLT
	DD BLUST_P      - _MKBELL2_CLT
	DD BSTEP_P      - _MKBELL2_CLT
	DD TOWAL_P      - _MKBELL2_CLT

    ALIGN 4
    PUBLIC _bell2_module
_bell2_module:
    DW  (32*32*4) + (32*0) + 0  ; autoerase color
    DW  000H                    ; initial world y
    DW  0e7H                    ; ground y
    DW  320                     ; initial world x
    DW  0                       ; scroll left limit
    DW  640                     ; scroll right limit
    DD  _calla_bell             ; routine to call
    DD  bell_scroll             ; scroll table
    DD  dlists_bell

    DD  _bakmods
    DD  SKIP_BAKMOD             ; _baklst1 =
    DD  SKIP_BAKMOD             ; _baklst2 =
    DD  SKIP_BAKMOD             ; _baklst3 =
    DD  SKIP_BAKMOD             ; _baklst4 =
    DD  SKIP_BAKMOD             ; _baklst5 =
    DD  SKIP_BAKMOD             ; _baklst6 =
    DD  SKIP_BAKMOD             ; _baklst7 =
    DD  MKTOWERBMOD - _bell2_module ; _baklst8 = the only plane
    DW  000H, - 070H

    DD  CENTER_X
    DD  MKTOWERBMOD - _bell2_module,_worldtlx8
    DD  0,0

;*********************************
;**         ANIMATIONS          **
;*********************************
    PUBLIC _bell_anims
_bell_anims:

_BELLHOLE2:
    DD _BELLHOLE2_TPG - _bell_anims
    DW 75, 47, 0, 0
    DD _BELHOLE_P - _bell_anims
_BELLHOLE2_TPG:
    DW  1,    77,    44,    0

_BELLHOLE1A:
    DD _BELLHOLE1A_TPG - _bell_anims
    DW 86, 68, 0, 0
    DD _BELHOLE_P - _bell_anims
_BELLHOLE1A_TPG:
    DW  0,   165,    26,    0

_BELLHOLE1B:
    DD _BELLHOLE1B_TPG - _bell_anims
    DW 83, 68, 0, 0
    DD _BELHOLE_P - _bell_anims
_BELLHOLE1B_TPG:
    DW  0,   161,   142,    0

_EJBSPIKE:
    DD _EJBSPIKE_TPG - _bell_anims
    DW 14, 118, 0, 0
    DD _SPIKE_P - _bell_anims
_EJBSPIKE_TPG:
    DW  4,    69,     1,    0

;*********************************
;**  FLOOR DATA                 **
;*********************************
FL_BELL:
    include data\bell.flr

_PAL:
    include data\bell.pal

_IMG:
    include data\bell.img

_END:

    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START

_MKBELL_END:

    _DATA ENDS
    end