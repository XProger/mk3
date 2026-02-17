    include overlay.i

BEGIN_BKGD

	ALIGN 4
bak7_MOD:
	SW 354,   100
	SD 3, bak7_BLK - $, bak_HDR - $, bak_CLT - $

bak7_BLK:
	SW  11,    49,    64, 00900H,     4
	SW 120,    39,    64, 00900H,    16
	SW 222,    24,    64, 00900H,    33

	ALIGN 4
bak6_MOD:
	SW 409,    67
	SD 8, bak6_BLK - $, bak_HDR - $, bak_CLT - $

bak6_BLK:
	SW  16,    38,    64, 00000H,     2
	SW  16,    51,    64, 00000H,     3
	SW  56,    51,    64, 00000H,     3
	SW  86,    21,    64, 00000H,    11
	SW 162,    29,    64, 00000H,    27
	SW 232,    38,    64, 00000H,    34
	SW 293,    37,    64, 00000H,    42
	SW 334,    38,    64, 00000H,    34

	ALIGN 4
bak5_MOD:
	SW 440,   128
	SD 9, bak5_BLK - $, bak_HDR - $, bak_CLT - $

bak5_BLK:
	SW  24,    97,    64, 00600H,    10
	SW  57,    18,    64, 00C00H,    14
	SW  97,    24,    64, 00C00H,    26
	SW 116,   100,    64, 00600H,    28
	SW 174,    83,    64, 00600H,    35
	SW 260,   103,    64, 00600H,    47
	SW 289,    63,    64, 00600H,    50
	SW 328,    65,    64, 00600H,    59
	SW 358,   101,    64, 00600H,    63

	ALIGN 4
bak4_MOD:
	SW 577,   100
	SD 15, bak4_BLK - $, bak_HDR - $, bak_CLT - $

bak4_BLK:
	SW  13,    71,    64, 00E00H,     0
	SW  56,    69,    64, 00E10H,     5
	SW 108,    76,    64, 00E00H,    12
	SW 137,    23,    64, 00E00H,    15
	SW 169,    20,    64, 00E00H,    23
	SW 170,    76,    64, 00E00H,    24
	SW 194,    21,    64, 00E00H,    29
	SW 227,    69,    64, 00E00H,     5
	SW 279,    80,    64, 00E00H,    39
	SW 299,    35,    64, 00B00H,    41
	SW 337,    66,    64, 00E00H,    49
	SW 365,    44,    64, 00E00H,    51
	SW 383,    71,    64, 00E00H,     0
	SW 426,    71,    64, 00E00H,    62
	SW 464,    70,    64, 00E00H,    70

	ALIGN 4
bak3_MOD:
	SW 667,   125
	SD 16, bak3_BLK - $, bak_HDR - $, bak_CLT - $

bak3_BLK:
	SW  20,    96,    64, 00700H,     1
	SW  68,    94,    64, 00700H,     6
	SW 118,    94,    64, 00710H,     6
	SW 169,    82,    64, 00700H,    22
	SW 169,   109,    64, 00700H,    21
	SW 233,    81,    64, 00700H,    32
	SW 294,    27,    64, 00700H,    40
	SW 311,    44,    64, 00700H,    43
	SW 325,    86,    64, 00700H,    45
	SW 399,    54,    64, 00700H,    58
	SW 429,    82,    64, 00700H,    61
	SW 478,    82,    64, 00700H,    72
	SW 528,    73,    64, 00700H,    80
	SW 564,    45,    64, 00700H,    81
	SW 592,   100,    64, 00700H,    83
	SW 610,    96,    64, 00700H,     1

	ALIGN 4
bak2_MOD:
	SW 750,   227
	SD 31, bak2_BLK - $, bak_HDR - $, bak_CLT - $

bak2_BLK:
	SW  41,   199,    64, 00800H,     7
	SW 139,   180,    64, 00A00H,    20
	SW 182,   189,    64, 00800H,    30
	SW 186,   106,    64, 00A00H,    31
	SW 243,   181,    64, 00A00H,    37
	SW 284,   180,    64, 00800H,    44
	SW 304,   203,    64, 00800H,    46
	SW 346,    82,    64, 00400H,    52
	SW 350,   203,    64, 00300H,    53
	SW 351,   160,    64, 00200H,    54
	SW 362,    55,    64, 00400H,    55
	SW 369,   170,    64, 00100H,    56
	SW 395,    80,    64, 00400H,    60
	SW 418,   199,    64, 00400H,    64
	SW 420,     8,    64, 00400H,    65
	SW 425,    41,    64, 00400H,    66
	SW 426,    52,    64, 00400H,    67
	SW 431,    81,    64, 00400H,    68
	SW 438,   152,    64, 00400H,    69
	SW 444,     9,    64, 00400H,    71
	SW 456,    53,    64, 00400H,    73
	SW 457,    98,    64, 00400H,    74
	SW 467,    29,    64, 00400H,    76
	SW 489,    52,    64, 00400H,    77
	SW 490,    32,    64, 00400H,    78
	SW 495,   181,    64, 00A00H,    79
	SW 556,   196,    64, 00800H,    82
	SW 598,   110,    64, 00800H,    84
	SW 613,   110,    64, 00800H,    85
	SW 636,   201,    64, 00800H,    86
	SW 658,   149,    64, 00800H,    87

	ALIGN 4
bak1_MOD:
	SW 927,   211
	SD 19, bak1_BLK - $, bak_HDR - $, bak_CLT - $

bak1_BLK:
	SW  18,    11,    64, 00500H,     8
	SW  28,    12,    64, 00500H,     9
	SW  61,    16,    64, 00500H,    13
	SW  91,    38,    64, 00500H,    17
	SW  91,   108,    64, 00500H,    18
	SW 112,   148,    64, 00500H,    25
	SW 212,   165,    64, 00500H,    38
	SW 278,   170,    64, 00500H,    48
	SW 335,   171,    64, 00500H,    57
	SW 423,   173,    64, 00500H,    75
	SW 505,   171,    64, 00510H,    57
	SW 591,   170,    64, 00510H,    48
	SW 649,   165,    64, 00510H,    38
	SW 717,   148,    64, 00510H,    25
	SW 806,    38,    64, 00510H,    17
	SW 814,   108,    64, 00510H,    18
	SW 836,    16,    64, 00510H,    13
	SW 865,    12,    64, 00510H,     9
	SW 899,    11,    64, 00510H,     8

; UNUSED (near layer?)
	ALIGN 4
bak0_MOD:
	SW 1073,    72
	SD 8, bak0_BLK - $, bak_HDR - $, bak_CLT - $

bak0_BLK:
	SW  44,    33,    64, 00D00H,    19
	SW 157,    19,    64, 00D00H,    36
	SW 276,    33,    64, 00D00H,    19
	SW 463,    33,    64, 00D10H,    19
	SW 519,    19,    64, 00D00H,    36
	SW 763,    33,    64, 00D10H,    19
	SW 802,    19,    64, 00D00H,    36
	SW 980,    33,    64, 00D10H,    19

	ALIGN 4
bak_HDR:
    ; img_[MOD]_[PAL]_[INDEX]
    SD img_bak4_E_0 - $
	SW   1,   230,    44,    20
    SD img_bak3_7_1 - $
	SW  77,   186,    48,    25
    SD img_bak6_0_2 - $
	SW 181,    71,    72,    13
    SD img_bak6_0_3 - $
	SW  97,   241,    40,     7
    SD img_bak7_9_4 - $
	SW   1,    92,   112,    46
    SD img_bak4_E_5 - $
	SW   1,   169,    52,    22
    SD img_bak3_7_6 - $
	SW  77,   159,    52,    27
    SD img_bak2_8_7 - $
	SW   1,     1,   144,    20
    SD img_bak1_5_8 - $
	SW 241,     1,    12,   191
    SD img_bak1_5_9 - $
	SW  85,    30,    36,   186
    SD img_bak5_6_10 - $
	SW 181,   204,    68,    18
    SD img_bak6_0_11 - $
	SW 165,     1,    76,    30
    SD img_bak4_E_12 - $
	SW 189,     1,    64,    15
    SD img_bak1_5_13 - $
	SW   1,     1,    32,   169
    SD img_bak5_C_14 - $
	SW  45,     1,    40,    97
    SD img_bak4_E_15 - $
	SW 113,   116,    32,    54
    SD img_bak7_9_16 - $
	SW 145,    19,   104,    56
    SD img_bak1_5_17 - $
	SW 113,   170,    32,    71
    SD img_bak1_5_18 - $
	SW 217,    96,    24,    77
    SD img_bak0_D_19 - $
	SW  85,   216,    32,    32
    SD img_bak2_A_20 - $
	SW 233,   191,    20,    19
    SD img_bak3_7_21 - $
	SW 145,   242,    36,    12
    SD img_bak3_7_22 - $
	SW 189,    16,    64,    27
    SD img_bak4_E_23 - $
	SW 117,    21,    28,    56
    SD img_bak4_E_24 - $
	SW   1,   154,    60,    15
    SD img_bak1_5_25 - $
	SW   1,   150,   100,    37
    SD img_bak5_C_26 - $
	SW   1,     1,    44,    91
    SD img_bak6_0_27 - $
	SW 181,    84,    72,    22
    SD img_bak5_6_28 - $
	SW  77,   144,    60,    15
    SD img_bak4_E_29 - $
	SW   1,    92,    36,    55
    SD img_bak2_8_30 - $
	SW 145,    75,   104,    30
    SD img_bak2_A_31 - $
	SW  33,     1,    32,    83
    SD img_bak3_7_32 - $
	SW 189,    43,    64,    28
    SD img_bak7_9_33 - $
	SW   1,    21,   116,    71
    SD img_bak6_0_34 - $
	SW  77,   131,    64,    13
    SD img_bak5_6_35 - $
	SW 145,   191,    88,    32
    SD img_bak0_D_36 - $
	SW  85,   196,    80,    46
    SD img_bak2_A_37 - $
	SW 233,   210,    20,    20
    SD img_bak1_5_38 - $
	SW 181,   222,    68,    20
    SD img_bak4_E_39 - $
	SW  85,   242,    60,    11
    SD img_bak3_7_40 - $
	SW 233,    95,    20,    82
    SD img_bak4_B_41 - $
	SW 177,   180,    20,    45
    SD img_bak6_0_42 - $
	SW  45,   230,    44,    14
    SD img_bak3_7_43 - $
	SW  61,   154,    16,    65
    SD img_bak2_8_44 - $
	SW 117,    77,    28,    39
    SD img_bak3_7_45 - $
	SW   1,    66,    76,    23
    SD img_bak2_8_46 - $
	SW 129,   180,    48,    16
    SD img_bak5_6_47 - $
	SW   1,   131,    84,    14
    SD img_bak1_5_48 - $
	SW 141,   134,    60,    15
    SD img_bak4_E_49 - $
	SW 165,   225,    28,    25
    SD img_bak5_6_50 - $
	SW 125,   196,    40,    40
    SD img_bak4_E_51 - $
	SW 229,   177,    20,    47
    SD img_bak2_4_52 - $
	SW 137,   149,    52,    31
    SD img_bak2_3_53 - $
	SW 181,   106,    72,    16
    SD img_bak2_2_54 - $
	SW 149,     1,    20,    43
    SD img_bak2_4_55 - $
	SW  85,     1,    40,    29
    SD img_bak2_1_56 - $
	SW 157,   188,    32,    33
    SD img_bak1_5_57 - $
	SW 145,   223,    88,    14
    SD img_bak3_7_58 - $
	SW 193,   181,    32,    55
    SD img_bak5_6_59 - $
	SW  37,    98,    36,    53
    SD img_bak2_4_60 - $
	SW 125,    21,    36,    48
    SD img_bak3_7_61 - $
	SW 201,   220,    52,    27
    SD img_bak4_E_62 - $
	SW 125,     1,    40,    20
    SD img_bak5_6_63 - $
	SW 181,   122,    72,    17
    SD img_bak2_4_64 - $
	SW   1,   210,    80,    20
    SD img_bak2_4_65 - $
	SW 101,   150,    12,    33
    SD img_bak2_4_66 - $
	SW   1,   138,   112,    12
    SD img_bak2_4_67 - $
	SW 121,   198,    32,    31
    SD img_bak2_4_68 - $
	SW  65,     1,    28,    71
    SD img_bak2_4_69 - $
	SW 217,   173,    24,    47
    SD img_bak4_E_70 - $
	SW 145,   105,   104,    21
    SD img_bak2_4_71 - $
	SW 101,   183,    12,    34
    SD img_bak3_7_72 - $
	SW   1,   191,    52,    39
    SD img_bak2_4_73 - $
	SW 161,    56,    36,    46
    SD img_bak2_4_74 - $
	SW 165,     1,    40,    55
    SD img_bak1_5_75 - $
	SW 137,   241,    84,    12
    SD img_bak2_4_76 - $
	SW 249,    19,     4,    12
    SD img_bak2_4_77 - $
	SW 205,     1,    40,    46
    SD img_bak2_4_78 - $
	SW 245,   126,     8,    13
    SD img_bak2_A_79 - $
	SW 153,    96,    64,    38
    SD img_bak3_7_80 - $
	SW 205,    47,    36,    48
    SD img_bak3_7_81 - $
	SW  93,     1,    28,    76
    SD img_bak2_8_82 - $
	SW   1,   230,    80,    23
    SD img_bak3_7_83 - $
	SW 233,   230,    20,    21
    SD img_bak2_8_84 - $
	SW 201,   134,    16,    86
    SD img_bak2_8_85 - $
	SW 169,     1,    20,    86
    SD img_bak2_8_86 - $
	SW 145,     1,   108,    18
    SD img_bak2_8_87 - $
	SW 121,     1,    28,    52

    ALIGN 4
bak_CLT:
    SD pal_bak6_0   - $
    SD pal_bak2_1   - $
    SD pal_bak2_2   - $
    SD pal_bak2_3   - $
    SD pal_bak2_4   - $
    SD pal_bak1_5   - $
    SD pal_bak5_6   - $
    SD pal_bak3_7   - $
    SD pal_bak2_8   - $
    SD pal_bak7_9   - $
    SD pal_bak2_A   - $
    SD pal_bak4_B   - $
    SD pal_bak5_C   - $
    SD pal_bak0_D   - $
    SD pal_bak4_E   - $

    PUBLIC _grave_module
_grave_module:
    SW (32*32*4) + (32*0) + 0          ; autoerase color
    SW 000H                            ; initial world y
    SW 0e0H                            ; ground y offset
    SW 320                             ; initial world x
    SW 0                               ; scroll left limit
    SW 580                             ; scroll right limit

    SD calla_grave + scroll_grave + dlists_grave

    ; TODO restore somehow
    ;SD bak0_MOD - $   ; _baklst0 = near layer
    ;SW 000H,000H
    SD bak1_MOD - $   ; _baklst1 = front grass
    SW 000H,009H
    SD bak2_MOD - $   ; _baklst2 = shovel
    SW 0fff8H,0ffe0H
    SD bak3_MOD - $   ; _baklst3 = tomb stones (cross)
    SW 008H,043H
    SD bak4_MOD - $   ; _baklst4 = big house
    SW 000H,04bH
    SD bak5_MOD - $   ; _baklst5 = small tree
    SW 0140H,02aH
    SD bak6_MOD - $   ; _baklst6 = death w/scyth
    SW 0ffe0H,068H
    SD bak7_MOD - $   ; _baklst7 = mountains
    SW 000H,039H

    SD CENTER_X
    SD bak1_MOD - $, worldtlx1
    SD bak2_MOD - $, worldtlx2
    SD bak3_MOD - $, worldtlx3
    SD bak4_MOD - $, worldtlx4
    SD bak6_MOD - $, worldtlx6
    SD bak7_MOD - $, worldtlx7
    SD END_LIST

    SD img_floor - $    ; sag
    SD pal_floor - $    ; palette for floor
    SD 36               ; floor height
    SD scrollx1         ; which scroll variable to follow
    SD skew_7
    
    PUBLIC _tomb_table
_tomb_table:
    ; tomb_stones1
    SD _BOON        - $
    SD _BERAN       - $
    SD _TOBIAS      - $
    SD _GOSKIE      - $
    ; tomb_stones2:
	SD _GOSKIE      - $
	SD _BOON        - $
	SD _VOGEL       - $
	SD _MICHIC      - $
    ; tomb_stones3
	SD _BERAN       - $
	SD _MILLER      - $
	SD _TOBIAS      - $
	SD _MICHIC      - $
    ; tomb_stones4
	SD _GUIDO       - $
	SD _MAY         - $
	SD _SCHWARTZ    - $
	SD _MILLER      - $
    ; tomb_stones5
	SD _GUIDO       - $
	SD _BOON        - $
	SD _SCHWARTZ    - $
	SD _TOBIAS      - $
    ; tomb_stones6
	SD _MILLER      - $
	SD _MAY         - $
	SD _VOGEL       - $
	SD _BERAN       - $

    include BKGDGRAV.ANI

PAL
    include BKGDGRAV.PAL

IMG
    include BKGDGRAV.IMG

END_BKGD
