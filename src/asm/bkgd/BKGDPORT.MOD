    ALIGN 4
HIDDEN1BMOD:
    SW 1072,    66
    SD 11, HIDDEN1_BLK - HIDDEN1BMOD, MKHIDx_HDR - HIDDEN1BMOD, _MKHIDDEN_CLT - HIDDEN1BMOD

    ALIGN 4
HIDDEN1_BLK:
    SW 15,    14,    64, 00400H,     5
    SW 109,    14,    64, 00410H,     5
    SW 205,    14,    64, 00400H,     5
    SW 299,    14,    64, 00410H,     5
    SW 395,    14,    64, 00400H,     5
    SW 489,    14,    64, 00410H,     5
    SW 585,    14,    64, 00400H,     5
    SW 679,    14,    64, 00410H,     5
    SW 775,    14,    64, 00400H,     5
    SW 869,    14,    64, 00410H,     5
    SW 965,    14,    64, 00400H,     5

    ALIGN 4
HIDDEN2BMOD:
    SW 337,   245
    SD 16, HIDDEN2_BLK - HIDDEN2BMOD, MKHIDx_HDR - HIDDEN2BMOD, _MKHIDDEN_CLT - HIDDEN2BMOD

    ALIGN 4
HIDDEN2_BLK:
    SW 4,     5,    70, 00220H,     0
    SW 5,    14,    64, 00200H,     1
    SW 5,   161,    64, 00100H,     2
    SW 5,   230,    64, 00120H,     3
    SW 7,   155,    65, 00300H,     4
    SW 86,   180,    65, 00300H,     6
    SW 101,    14,    64, 00200H,     8
    SW 101,    36,    64, 00000H,     7
    SW 112,   166,    65, 00300H,     9
    SW 155,     5,    70, 00220H,    10
    SW 160,    36,    64, 00000H,    11
    SW 166,   161,    64, 00100H,    12
    SW 185,   230,    64, 00120H,    13
    SW 192,   144,    65, 00300H,    14
    SW 218,    14,    64, 00200H,    15
    SW 277,   127,    65, 00300H,    16

    ALIGN 4
MKHIDx_HDR:
    SW 1,     1,     1,   156,    10
    SW 1,   157,     1,    96,   148
    SW 0,     1,   108,   164,    70
    SW 0,     1,     1,   184,     9
    SW 1,   121,   192,    24,    54
    SW 1,   157,   149,    96,    43
    SW 0,   165,   154,    12,    21
    SW 0,   185,     1,    60,   125
    SW 1,     1,   192,   120,    23
    SW 2,    89,    83,    24,    40
;WIN95: PSX ROUNDING ERROR IN THEIR FAVOR HIEGHT WRONG
;   SW 0,     1,    98,   176,    10
    SW 0,     1,    99,   176,    9
    SW 0,   185,   126,    60,   125
    SW 0,     1,   178,   164,    70
    SW 1,     1,   183,   144,     9
    SW 2,    53,    83,    36,    71
    SW 2,   141,     1,   112,   148
    SW 2,     1,    83,    52,    92
