    ALIGN 4
citymodBMOD:
    SW 355,   161
    SD 4, citymod_BLK - citymodBMOD, MKSHAO1_HDR - citymodBMOD, _MKSHAO1_CLT - citymodBMOD

    ALIGN 4
citymod_BLK:
    SW 11,    72,    65, 00000H,     0
    SW 74,    84,    66, 00400H,     4
    SW 200,   107,    66, 00700H,     9
    SW 287,    10,    65, 00800H,    10

    ALIGN 4
towermodBMOD:
    SW 355,   143
    SD 2, towermod_BLK - towermodBMOD, MKSHAO1_HDR - towermodBMOD, _MKSHAO1_CLT - towermodBMOD

    ALIGN 4
towermod_BLK:
    SW 133,    85,    65, 00600H,     5
    SW 147,     5,    65, 00500H,     6

    ALIGN 4
bgcityBMOD:
    SW 355,   120
    SD 5, bgcity_BLK - bgcityBMOD, MKSHAO1_HDR - bgcityBMOD, _MKSHAO1_CLT - bgcityBMOD

    ALIGN 4
bgcity_BLK:
    SW 29,     8,    64, 00200H,     1
    SW 29,    62,    64, 00100H,     2
    SW 65,    58,    65, 00000H,     3
    SW 179,    27,    64, 00300H,     7
    SW 179,    75,    64, 00100H,     8

    ALIGN 4
MKSHAO1_HDR:
    SW 1,   173,     1,    60,    82
    SW 2,     1,   117,   152,    54
    SW 2,     1,   171,   152,    55
    SW 0,   185,     1,    64,    59
    SW 0,   173,   181,    60,    70
    SW 3,     1,    62,   128,    51
    SW 3,   153,     1,   100,    80
    SW 0,     1,   181,   172,    48
    SW 1,     1,     1,   172,    42
    SW 2,   165,     1,    88,    47
    SW 4,     1,     1,    48,   144


    ALIGN 4
MKPIT4BMOD:
    SW 391,   202
    SD 4, MKPIT4_BLK - MKPIT4BMOD, shaodie_HDR - MKPIT4BMOD, _shaodie_CLT - MKPIT4BMOD

    ALIGN 4
MKPIT4_BLK:
    SW 17,   126,    64, 00100H,     8
    SW 29,     5,    64, 00010H,    11
    SW 199,   126,    64, 00110H,     8
    SW 201,     5,    64, 00000H,    11

    ALIGN 4
MKPIT3BMOD:
    SW 189,    46
    SD 2, MKPIT3_BLK - MKPIT3BMOD, shaodie_HDR - MKPIT3BMOD, _shaodie_CLT - MKPIT3BMOD

    ALIGN 4
MKPIT3_BLK:
    SW 30,    11,    64, 00200H,    17
    SW 137,    11,    64, 00200H,    17

    ALIGN 4
MKPIT2BMOD:
    SW 659,   467
    SD 16, MKPIT2_BLK - MKPIT2BMOD, shaodie_HDR - MKPIT2BMOD, _shaodie_CLT - MKPIT2BMOD

    ALIGN 4
MKPIT2_BLK:
    SW 67,    94,    64, 00510H,     0
    SW 68,    11,    64, 00410H,     1
    SW 69,   131,    64, 00510H,     2
    SW 69,   196,    64, 00610H,     3
    SW 101,    11,    64, 00510H,     6
    SW 111,   131,    64, 00910H,     7
    SW 119,   156,    64, 00710H,    10
    SW 131,    80,    64, 00910H,    12
    SW 461,    80,    64, 00900H,    12
    SW 461,   156,    64, 00700H,    10
    SW 466,    11,    64, 00500H,     6
    SW 509,    94,    64, 00500H,     0
    SW 509,   131,    64, 00900H,     7
    SW 518,   196,    64, 00600H,     3
    SW 529,   131,    64, 00500H,     2
    SW 535,    11,    64, 00400H,     1

    ALIGN 4
MKPIT1BMOD:
    SW 1245,  2529
    SD 17, MKPIT1_BLK - MKPIT1BMOD, shaodie_HDR - MKPIT1BMOD, _shaodie_CLT - MKPIT1BMOD

    ALIGN 4
MKPIT1_BLK:
    SW 404,   259,    64, 00300H,     4
    SW 407,   216,    64, 01000H,     5
    SW 419,   302,    64, 00300H,     9
    SW 454,   216,    64, 01000H,    13
    SW 461,   259,    64, 00300H,    14
    SW 462,   302,    64, 00300H,    15
    SW 506,   216,    64, 01000H,    16
    SW 561,   216,    64, 01000H,    18
    SW 601,   216,    64, 01000H,    19
    SW 657,   216,    64, 01000H,    20
    SW 676,   259,    64, 00300H,     4
    SW 691,   302,    64, 00300H,     9
    SW 700,   216,    64, 01000H,    21
    SW 733,   259,    64, 00300H,    14
    SW 734,   302,    64, 00300H,    15
    SW 750,   216,    64, 01000H,    22
    SW 795,   216,    64, 00A00H,    23

    ALIGN 4
shaodie_HDR:
    SW 0,   185,    60,    64,    37
    SW 2,   217,    48,    36,    83
    SW 2,   209,   174,    44,    65
    SW 3,   129,    81,    52,    76
    SW 1,   173,    83,    60,    43
    SW 3,     1,   113,    48,    43
    SW 0,   181,    97,    72,    84
    SW 0,   233,   181,    20,    65
    SW 0,     1,     1,   184,    71
    SW 3,     1,   156,    44,    46
    SW 1,   173,   126,    60,   116
    SW 1,     1,    43,   172,   121
    SW 3,    49,   113,    48,    77
    SW 2,   153,   181,    52,    43
    SW 2,   157,    52,    60,    43
    SW 3,    45,   190,    44,    46
    SW 2,   157,    95,    56,    43
    SW 1,     1,   216,    28,    30
    SW 2,   213,   131,    40,    43
    SW 2,   153,   138,    56,    43
    SW 3,   125,   200,    44,    43
    SW 3,   181,    81,    52,    43
    SW 3,   125,   157,    48,    43
    SW 3,   181,   124,    48,    43
