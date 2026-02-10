    ALIGN 4
MKSELECTBMOD:
    SW 361,   279
    SD 22, MKSELECT_BLK - MKSELECTBMOD, nusel1_HDR - MKSELECTBMOD, nusel1_CLT - MKSELECTBMOD

    ALIGN 4
MKSELECT_BLK:
    SW 17,    59,    64, 00000h,     0
    SW 17,   157,    64, 00200h,     1
    SW 18,    13,    64, 00000h,     2
    SW 18,   225,    64, 00200h,     3
    SW 72,    59,    64, 00400h,     4
    SW 72,   112,    64, 00400h,     6
    SW 72,   167,    64, 00400h,     7
    SW 72,   222,    64, 00400h,     5
    SW 73,    59,    64, 00400h,     8
    SW 113,    59,    65, 00400h,     9
    SW 157,    59,    65, 00400h,    10
    SW 175,    25,    64, 00100h,    11
    SW 175,    47,    64, 00000h,    12
    SW 181,    13,    64, 00100h,    13
    SW 181,   225,    64, 00300h,    14
    SW 186,    45,    64, 00100h,    15
    SW 199,    59,    65, 00400h,    16
    SW 200,    50,    64, 00100h,    17
    SW 240,    59,    65, 00400h,    18
    SW 281,    59,    64, 00400h,    19
    SW 286,    58,    64, 00100h,    20
    SW 286,   122,    64, 00300h,    21

    ALIGN 4
nusel1_HDR:
    SW 4,     1,     1,    56,   100
    SW 2,   157,   166,    56,    68
    SW 0,     1,   184,   164,    46
    SW 1,     1,    79,   164,    41
    SW 0,     1,     1,   216,     4
    SW 0,     1,     5,   216,     3
    SW 0,     1,     8,   216,     5
    SW 0,     1,    13,   216,     5
    SW 1,   249,     1,     4,   166
    SW 3,   121,    83,     8,   167
    SW 3,   137,    83,     4,   167
    SW 0,    33,   238,    16,    14
    SW 0,    77,   238,    12,    12
    SW 1,     1,   120,   164,    46
    SW 1,     1,   166,   164,    41
    SW 0,    49,   238,    16,    14
    SW 4,   237,     1,     4,   167
    SW 0,   249,   179,     4,     3
    SW 3,   129,    83,     8,   167
    SW 4,   229,     1,     8,   167
    SW 1,   165,   141,    60,    64
    SW 3,    61,    83,    60,   104

    ALIGN 4
nusel1_CLT:
    SD SEL_P1P - nusel1_CLT
    SD SEL_P2P - nusel1_CLT
    SD SEL_P3P - nusel1_CLT
    SD SEL_P4P - nusel1_CLT
    SD SEL_BEVP - nusel1_CLT

    ALIGN 4
    PUBLIC _psel_module
_psel_module:
    SW 000h                 ; autoerase color
    SW 0                    ; initial _world y
    SW 0edh-32              ; ground y
    SW 0                    ; initial _worldx
    SW -050h                ; scroll left limit
    SW 0fffh                ; scroll right limit

    SD calla_return
    SD scroll_no            ; scroll table
    SD dlists_psel

    SD bakmods
    SD MKSELECTBMOD - _psel_module
    SW 0ffe8h,0ffe8h
    SD 0ffffffffh
    SD END_LIST

    ALIGN 4
    PUBLIC _psel_perm_list
_psel_perm_list:
    SD _HDSHANG    - _psel_perm_list
    SD _HDSUBZERO  - _psel_perm_list
    SD _HDSWAT     - _psel_perm_list
    SD _HDBRIDE    - _psel_perm_list
    SD _HDJAX      - _psel_perm_list
    SD _HDLAO      - _psel_perm_list
    SD _HDSONYA    - _psel_perm_list
    SD _HDKANO     - _psel_perm_list
    SD _HDMUSTARD  - _psel_perm_list
    SD _HDLIUKANG  - _psel_perm_list
    SD _HDSHEGORO  - _psel_perm_list
    SD _HDINDIAN   - _psel_perm_list
    SD _HDKETCHUP  - _psel_perm_list
    SD _HDTUSKAN   - _psel_perm_list
    SD _HDSHAO     - _psel_perm_list
    SD _HDMOTARO   - _psel_perm_list
    SD _HDSMOKE    - _psel_perm_list
    SD _HDQUESTION - _psel_perm_list
    SD _BOX_01     - _psel_perm_list
    SD _BOX_02     - _psel_perm_list
    SD _BOX_03     - _psel_perm_list
    SD _BOX_04     - _psel_perm_list
    SD _BOX_05     - _psel_perm_list
    SD _BOX_06     - _psel_perm_list
    SD _BOX_07     - _psel_perm_list
    SD _BOX_08     - _psel_perm_list
    SD _BOX_09     - _psel_perm_list
    SD _SCURSOR    - _psel_perm_list
    SD _MKCOIN_01  - _psel_perm_list
    SD _MKCOIN_02  - _psel_perm_list
    SD _MKCOIN_03  - _psel_perm_list
    SD _MKCOIN_04  - _psel_perm_list
    SD _MKCOIN_05  - _psel_perm_list
    SD _MKCOIN_06  - _psel_perm_list
    SD _MKCOIN_07  - _psel_perm_list
    SD _MKCOIN_08  - _psel_perm_list
    SD _MKCOIN_09  - _psel_perm_list
    SD 0


    ALIGN 4
LADDERBMOD:
    SW 340,   259
    SD 12, LADDER_BLK - LADDERBMOD, mkladder_HDR - LADDERBMOD, mkladder_CLT - LADDERBMOD

    ALIGN 4
LADDER_BLK:
    SW 6,     8,    64, 00200h,     0
    SW 6,   173,    64, 00100h,     1
    SW 19,   166,    65, 00300h,     2
    SW 85,   193,    65, 00300h,     3
    SW 102,     8,    64, 00200h,     4
    SW 102,    34,    64, 00000h,     5
    SW 109,   183,    65, 00300h,     6
    SW 161,    34,    64, 00000h,     7
    SW 167,   173,    64, 00100h,     8
    SW 193,   154,    65, 00300h,     9
    SW 219,     8,    64, 00200h,    10
    SW 267,   134,    65, 00300h,    11

    ALIGN 4
mkladder_HDR:
    SW 2,   157,     1,    96,   165
    SW 0,     1,   106,   164,    78
    SW 1,   225,     1,    24,    60
    SW 0,   165,   195,    12,    24
    SW 1,     1,   207,   120,    26
    SW 1,   165,     1,    60,   140
    SW 1,   225,    61,    24,    45
    SW 3,     1,    83,    60,   140
    SW 1,     1,     1,   164,    78
    SW 0,   217,   100,    36,    79
    SW 3,   141,     1,   112,   165
    SW 4,    57,     1,    52,   103

    ALIGN 4
mkladder_CLT:
    SD PORCEN_P - mkladder_CLT
    SD PORGRD_P - mkladder_CLT
    SD PORSKY_P - mkladder_CLT
    SD MONO_P - mkladder_CLT

    ALIGN 4
    PUBLIC _ladder_module
_ladder_module:
    SW 0                    ; autoerase color
    SW 000h                 ; initial _world y
    SW 000h                 ; ground y
    SW 000h                 ; initial _worldx
    SW -0500h               ; scroll left limit
    SW 0500h                ; scroll right limit

    SD calla_return
    SD scroll_no            ; scroll table
    SD dlists_ladder

    SD bakmods
    SD SKIP_BAKMOD          ; _baklst1 = lightning
    SD SKIP_BAKMOD          ; _baklst2 =
    SD SKIP_BAKMOD          ; _baklst3 =
    SD SKIP_BAKMOD          ; _baklst4 =
    SD SKIP_BAKMOD          ; _baklst5 =
    SD SKIP_BAKMOD          ; _baklst6 =

    SD LADDERBMOD - _ladder_module       ; _baklst7
    SW 0fff8h,0fff7h
    SD 0ffffffffh
    SD 0                    ; no floor here !!

    ALIGN 4
    PUBLIC _ladder_perm_list
_ladder_perm_list:
    SD _MKBRICK     - _ladder_perm_list
    SD _MKBRICK2    - _ladder_perm_list
    SD _UPEVILA     - _ladder_perm_list
    SD _UPEVILB     - _ladder_perm_list
    SD _HDSHANG     - _ladder_perm_list
    SD _HDSUBZERO   - _ladder_perm_list
    SD _HDSWAT      - _ladder_perm_list
    SD _HDBRIDE     - _ladder_perm_list
    SD _HDJAX       - _ladder_perm_list
    SD _HDLAO       - _ladder_perm_list
    SD _HDSONYA     - _ladder_perm_list
    SD _HDKANO      - _ladder_perm_list
    SD _HDMUSTARD   - _ladder_perm_list
    SD _HDLIUKANG   - _ladder_perm_list
    SD _HDSHEGORO   - _ladder_perm_list
    SD _HDINDIAN    - _ladder_perm_list
    SD _HDKETCHUP   - _ladder_perm_list
    SD _HDTUSKAN    - _ladder_perm_list
    SD _HDSMOKE     - _ladder_perm_list
    SD _HDSHAO      - _ladder_perm_list
    SD _HDMOTARO    - _ladder_perm_list
    SD _MKCOIN_01   - _ladder_perm_list
    SD _MKCOIN_02   - _ladder_perm_list
    SD _MKCOIN_03   - _ladder_perm_list
    SD _MKCOIN_04   - _ladder_perm_list
    SD _MKCOIN_05   - _ladder_perm_list
    SD _MKCOIN_06   - _ladder_perm_list
    SD _MKCOIN_07   - _ladder_perm_list
    SD _MKCOIN_08   - _ladder_perm_list
    SD _MKCOIN_09   - _ladder_perm_list
    SD _TXT_NOVICE  - _ladder_perm_list
    SD _TXT_MASTER  - _ladder_perm_list
    SD _TXT_WARRIOR - _ladder_perm_list
    SD 0
