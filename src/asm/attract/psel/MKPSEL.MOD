    ALIGN 4
MKSELECTBMOD:
    DW   361,   279
    DD    22, MKSELECT_BLK - MKSELECTBMOD, nusel1_HDR - MKSELECTBMOD, nusel1_CLT - MKSELECTBMOD

    ALIGN 4
MKSELECT_BLK:
    DW    17,    59,    64, 00000h,     0
    DW    17,   157,    64, 00200h,     1
    DW    18,    13,    64, 00000h,     2
    DW    18,   225,    64, 00200h,     3
    DW    72,    59,    64, 00400h,     4
    DW    72,   112,    64, 00400h,     6
    DW    72,   167,    64, 00400h,     7
    DW    72,   222,    64, 00400h,     5
    DW    73,    59,    64, 00400h,     8
    DW   113,    59,    65, 00400h,     9
    DW   157,    59,    65, 00400h,    10
    DW   175,    25,    64, 00100h,    11
    DW   175,    47,    64, 00000h,    12
    DW   181,    13,    64, 00100h,    13
    DW   181,   225,    64, 00300h,    14
    DW   186,    45,    64, 00100h,    15
    DW   199,    59,    65, 00400h,    16
    DW   200,    50,    64, 00100h,    17
    DW   240,    59,    65, 00400h,    18
    DW   281,    59,    64, 00400h,    19
    DW   286,    58,    64, 00100h,    20
    DW   286,   122,    64, 00300h,    21

    ALIGN 4
nusel1_HDR:
    DW     4,     1,     1,    56,   100
    DW     2,   157,   166,    56,    68
    DW     0,     1,   184,   164,    46
    DW     1,     1,    79,   164,    41
    DW     0,     1,     1,   216,     4
    DW     0,     1,     5,   216,     3
    DW     0,     1,     8,   216,     5
    DW     0,     1,    13,   216,     5
    DW     1,   249,     1,     4,   166
    DW     3,   121,    83,     8,   167
    DW     3,   137,    83,     4,   167
    DW     0,    33,   238,    16,    14
    DW     0,    77,   238,    12,    12
    DW     1,     1,   120,   164,    46
    DW     1,     1,   166,   164,    41
    DW     0,    49,   238,    16,    14
    DW     4,   237,     1,     4,   167
    DW     0,   249,   179,     4,     3
    DW     3,   129,    83,     8,   167
    DW     4,   229,     1,     8,   167
    DW     1,   165,   141,    60,    64
    DW     3,    61,    83,    60,   104

    ALIGN 4
nusel1_CLT:
    DD SEL_P1P - nusel1_CLT
    DD SEL_P2P - nusel1_CLT
    DD SEL_P3P - nusel1_CLT
    DD SEL_P4P - nusel1_CLT
    DD SEL_BEVP - nusel1_CLT

    ALIGN 4
    PUBLIC _psel_module
_psel_module:
    DW 000h                 ; autoerase color
    DW 0                    ; initial _world y
    DW 0edh-32              ; ground y
    DW 0                    ; initial _worldx
    DW -050h                ; scroll left limit
    DW 0fffh                ; scroll right limit

    DD calla_return
    DD scroll_no            ; scroll table
    DD dlists_psel

    DD bakmods
    DD MKSELECTBMOD - _psel_module
    DW 0ffe8h,0ffe8h
    DD 0ffffffffh
    DD END_LIST

    ALIGN 4
    PUBLIC _psel_perm_list
_psel_perm_list:
    DD _HDSHANG    - _psel_perm_list
    DD _HDSUBZERO  - _psel_perm_list
    DD _HDSWAT     - _psel_perm_list
    DD _HDBRIDE    - _psel_perm_list
    DD _HDJAX      - _psel_perm_list
    DD _HDLAO      - _psel_perm_list
    DD _HDSONYA    - _psel_perm_list
    DD _HDKANO     - _psel_perm_list
    DD _HDMUSTARD  - _psel_perm_list
    DD _HDLIUKANG  - _psel_perm_list
    DD _HDSHEGORO  - _psel_perm_list
    DD _HDINDIAN   - _psel_perm_list
    DD _HDKETCHUP  - _psel_perm_list
    DD _HDTUSKAN   - _psel_perm_list
    DD _HDSHAO     - _psel_perm_list
    DD _HDMOTARO   - _psel_perm_list
    DD _HDSMOKE    - _psel_perm_list
    DD _HDQUESTION - _psel_perm_list
    DD _BOX_01     - _psel_perm_list
    DD _BOX_02     - _psel_perm_list
    DD _BOX_03     - _psel_perm_list
    DD _BOX_04     - _psel_perm_list
    DD _BOX_05     - _psel_perm_list
    DD _BOX_06     - _psel_perm_list
    DD _BOX_07     - _psel_perm_list
    DD _BOX_08     - _psel_perm_list
    DD _BOX_09     - _psel_perm_list
    DD _SCURSOR    - _psel_perm_list
    DD _MKCOIN_01  - _psel_perm_list
    DD _MKCOIN_02  - _psel_perm_list
    DD _MKCOIN_03  - _psel_perm_list
    DD _MKCOIN_04  - _psel_perm_list
    DD _MKCOIN_05  - _psel_perm_list
    DD _MKCOIN_06  - _psel_perm_list
    DD _MKCOIN_07  - _psel_perm_list
    DD _MKCOIN_08  - _psel_perm_list
    DD _MKCOIN_09  - _psel_perm_list
    DD 0


    ALIGN 4
LADDERBMOD:
    DW   340,   259
    DD    12, LADDER_BLK - LADDERBMOD, mkladder_HDR - LADDERBMOD, mkladder_CLT - LADDERBMOD

    ALIGN 4
LADDER_BLK:
    DW     6,     8,    64, 00200h,     0
    DW     6,   173,    64, 00100h,     1
    DW    19,   166,    65, 00300h,     2
    DW    85,   193,    65, 00300h,     3
    DW   102,     8,    64, 00200h,     4
    DW   102,    34,    64, 00000h,     5
    DW   109,   183,    65, 00300h,     6
    DW   161,    34,    64, 00000h,     7
    DW   167,   173,    64, 00100h,     8
    DW   193,   154,    65, 00300h,     9
    DW   219,     8,    64, 00200h,    10
    DW   267,   134,    65, 00300h,    11

    ALIGN 4
mkladder_HDR:
    DW     2,   157,     1,    96,   165
    DW     0,     1,   106,   164,    78
    DW     1,   225,     1,    24,    60
    DW     0,   165,   195,    12,    24
    DW     1,     1,   207,   120,    26
    DW     1,   165,     1,    60,   140
    DW     1,   225,    61,    24,    45
    DW     3,     1,    83,    60,   140
    DW     1,     1,     1,   164,    78
    DW     0,   217,   100,    36,    79
    DW     3,   141,     1,   112,   165
    DW     4,    57,     1,    52,   103

    ALIGN 4
mkladder_CLT:
    DD PORCEN_P - mkladder_CLT
    DD PORGRD_P - mkladder_CLT
    DD PORSKY_P - mkladder_CLT
    DD MONO_P - mkladder_CLT

    ALIGN 4
    PUBLIC _ladder_module
_ladder_module:
    DW 0                    ; autoerase color
    DW 000h                 ; initial _world y
    DW 000h                 ; ground y
    DW 000h                 ; initial _worldx
    DW -0500h               ; scroll left limit
    DW 0500h                ; scroll right limit

    DD calla_return
    DD scroll_no            ; scroll table
    DD dlists_ladder

    DD bakmods
    DD SKIP_BAKMOD          ; _baklst1 = lightning
    DD SKIP_BAKMOD          ; _baklst2 =
    DD SKIP_BAKMOD          ; _baklst3 =
    DD SKIP_BAKMOD          ; _baklst4 =
    DD SKIP_BAKMOD          ; _baklst5 =
    DD SKIP_BAKMOD          ; _baklst6 =

    DD LADDERBMOD - _ladder_module       ; _baklst7
    DW 0fff8h,0fff7h
    DD 0ffffffffh
    DD 0                    ; no floor here !!

    ALIGN 4
    PUBLIC _ladder_perm_list
_ladder_perm_list:
    DD _MKBRICK     - _ladder_perm_list
    DD _MKBRICK2    - _ladder_perm_list
    DD _UPEVILA     - _ladder_perm_list
    DD _UPEVILB     - _ladder_perm_list
    DD _HDSHANG     - _ladder_perm_list
    DD _HDSUBZERO   - _ladder_perm_list
    DD _HDSWAT      - _ladder_perm_list
    DD _HDBRIDE     - _ladder_perm_list
    DD _HDJAX       - _ladder_perm_list
    DD _HDLAO       - _ladder_perm_list
    DD _HDSONYA     - _ladder_perm_list
    DD _HDKANO      - _ladder_perm_list
    DD _HDMUSTARD   - _ladder_perm_list
    DD _HDLIUKANG   - _ladder_perm_list
    DD _HDSHEGORO   - _ladder_perm_list
    DD _HDINDIAN    - _ladder_perm_list
    DD _HDKETCHUP   - _ladder_perm_list
    DD _HDTUSKAN    - _ladder_perm_list
    DD _HDSMOKE     - _ladder_perm_list
    DD _HDSHAO      - _ladder_perm_list
    DD _HDMOTARO    - _ladder_perm_list
    DD _MKCOIN_01   - _ladder_perm_list
    DD _MKCOIN_02   - _ladder_perm_list
    DD _MKCOIN_03   - _ladder_perm_list
    DD _MKCOIN_04   - _ladder_perm_list
    DD _MKCOIN_05   - _ladder_perm_list
    DD _MKCOIN_06   - _ladder_perm_list
    DD _MKCOIN_07   - _ladder_perm_list
    DD _MKCOIN_08   - _ladder_perm_list
    DD _MKCOIN_09   - _ladder_perm_list
    DD _TXT_NOVICE  - _ladder_perm_list
    DD _TXT_MASTER  - _ladder_perm_list
    DD _TXT_WARRIOR - _ladder_perm_list
    DD 0
