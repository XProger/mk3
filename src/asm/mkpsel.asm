;******************************************************************************
; File: mkpsel.s
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Mortal Kombat Player Select
;******************************************************************************/

    include mkchar.i
    include mkbkgd.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

    PUBLIC _MKPSEL_START
    PUBLIC _MKPSEL_END
_MKPSEL_START:
_START:

;*********************************
;**  MODULE DATA                **
;*********************************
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

    DD _calla_return
    DD _no_scroll           ; scroll table
    DD dlists_psel

    DD _bakmods
    DD MKSELECTBMOD - _psel_module
    DW 0ffe8h,0ffe8h
    DD 0ffffffffh
    DD END_LIST

    ALIGN 4
    PUBLIC _psel_vram_list
_psel_vram_list:
    DD _HDSHANG    - _psel_vram_list
    DD _HDSUBZERO  - _psel_vram_list
    DD _HDSWAT     - _psel_vram_list
    DD _HDBRIDE    - _psel_vram_list
    DD _HDJAX      - _psel_vram_list
    DD _HDLAO      - _psel_vram_list
    DD _HDSONYA    - _psel_vram_list
    DD _HDKANO     - _psel_vram_list
    DD _HDMUSTARD  - _psel_vram_list
    DD _HDLIUKANG  - _psel_vram_list
    DD _HDSHEGORO  - _psel_vram_list
    DD _HDINDIAN   - _psel_vram_list
    DD _HDKETCHUP  - _psel_vram_list
    DD _HDTUSKAN   - _psel_vram_list
    DD _HDSHAO     - _psel_vram_list
    DD _HDMOTARO   - _psel_vram_list
    DD _HDSMOKE    - _psel_vram_list
    DD _HDQUESTION - _psel_vram_list
    DD _BOX_01     - _psel_vram_list
    DD _BOX_02     - _psel_vram_list
    DD _BOX_03     - _psel_vram_list
    DD _BOX_04     - _psel_vram_list
    DD _BOX_05     - _psel_vram_list
    DD _BOX_06     - _psel_vram_list
    DD _BOX_07     - _psel_vram_list
    DD _BOX_08     - _psel_vram_list
    DD _BOX_09     - _psel_vram_list
    DD _SCURSOR    - _psel_vram_list
    DD _MKCOIN_01  - _psel_vram_list
    DD _MKCOIN_02  - _psel_vram_list
    DD _MKCOIN_03  - _psel_vram_list
    DD _MKCOIN_04  - _psel_vram_list
    DD _MKCOIN_05  - _psel_vram_list
    DD _MKCOIN_06  - _psel_vram_list
    DD _MKCOIN_07  - _psel_vram_list
    DD _MKCOIN_08  - _psel_vram_list
    DD _MKCOIN_09  - _psel_vram_list
    DD 0

;*********************************
;**  MODULE DATA                **
;*********************************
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

    DD _calla_return
    DD _no_scroll           ; scroll table
    DD dlists_ladder

    DD _bakmods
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
    PUBLIC _ladder_vram_list
_ladder_vram_list:
    DD _MKBRICK     - _ladder_vram_list
    DD _MKBRICK2    - _ladder_vram_list
    DD _UPEVILA     - _ladder_vram_list
    DD _UPEVILB     - _ladder_vram_list
    DD _HDSHANG     - _ladder_vram_list
    DD _HDSUBZERO   - _ladder_vram_list
    DD _HDSWAT      - _ladder_vram_list
    DD _HDBRIDE     - _ladder_vram_list
    DD _HDJAX       - _ladder_vram_list
    DD _HDLAO       - _ladder_vram_list
    DD _HDSONYA     - _ladder_vram_list
    DD _HDKANO      - _ladder_vram_list
    DD _HDMUSTARD   - _ladder_vram_list
    DD _HDLIUKANG   - _ladder_vram_list
    DD _HDSHEGORO   - _ladder_vram_list
    DD _HDINDIAN    - _ladder_vram_list
    DD _HDKETCHUP   - _ladder_vram_list
    DD _HDTUSKAN    - _ladder_vram_list
    DD _HDSMOKE     - _ladder_vram_list
    DD _HDSHAO      - _ladder_vram_list
    DD _HDMOTARO    - _ladder_vram_list
    DD _MKCOIN_01   - _ladder_vram_list
    DD _MKCOIN_02   - _ladder_vram_list
    DD _MKCOIN_03   - _ladder_vram_list
    DD _MKCOIN_04   - _ladder_vram_list
    DD _MKCOIN_05   - _ladder_vram_list
    DD _MKCOIN_06   - _ladder_vram_list
    DD _MKCOIN_07   - _ladder_vram_list
    DD _MKCOIN_08   - _ladder_vram_list
    DD _MKCOIN_09   - _ladder_vram_list
    DD _TXT_NOVICE  - _ladder_vram_list
    DD _TXT_MASTER  - _ladder_vram_list
    DD _TXT_WARRIOR - _ladder_vram_list
    DD 0

;*********************************
;**  ANIMATIONS                 **
;*********************************
    ALIGN 4
    PUBLIC _psel_anims
_psel_anims:

    ALIGN 4
    PUBLIC _a_box_flip
_a_box_flip:
    DD _BOX_01-_psel_anims
    DD _BOX_02-_psel_anims
    DD _BOX_03-_psel_anims
    DD _BOX_04-_psel_anims
    DD _BOX_05-_psel_anims
    DD _BOX_06-_psel_anims
    DD _BOX_07-_psel_anims
    DD _BOX_08-_psel_anims
    DD _BOX_09-_psel_anims
    DD 0
    DD _BOX_08-_psel_anims
    DD _BOX_07-_psel_anims
    DD _BOX_06-_psel_anims
    DD _BOX_05-_psel_anims
    DD _BOX_04-_psel_anims
    DD _BOX_03-_psel_anims
    DD _BOX_02-_psel_anims
    DD _BOX_01-_psel_anims
    DD 0

    PUBLIC _a_badge_spin
_a_badge_spin:
    DD _MKCOIN_01-_psel_anims
    DD _MKCOIN_02-_psel_anims
    DD _MKCOIN_03-_psel_anims
    DD _MKCOIN_04-_psel_anims
    DD _MKCOIN_05-_psel_anims
    DD _MKCOIN_06-_psel_anims
    DD _MKCOIN_07-_psel_anims
    DD _MKCOIN_08-_psel_anims
    DD _MKCOIN_09-_psel_anims
    DD ani_jump
    DD _a_badge_spin-_psel_anims

    ALIGN 4
    PUBLIC _MKCOIN_01
_MKCOIN_01:
    DD _MKCOIN_01_TPG-_psel_anims
    DW 35, 33, 0, 0
    DD _MKCOIN_P-_psel_anims
_MKCOIN_01_TPG:
    DW 0,   217,     1,    0

    ALIGN 4
_MKCOIN_02:
    DD _MKCOIN_02_TPG-_psel_anims
    DW 34, 33, 0, 0
_MKCOIN_02_TPG:
    DW 0,   217,    34,    0

    ALIGN 4
_MKCOIN_03:
    DD _MKCOIN_03_TPG-_psel_anims
    DW 30, 33, 0, 0
_MKCOIN_03_TPG:
    DW 0,   185,    18,    0

    ALIGN 4
_MKCOIN_04:
    DD _MKCOIN_04_TPG-_psel_anims
    DW 23, 33, -3, 0
_MKCOIN_04_TPG:
    DW 0,   185,   118,    0

    ALIGN 4
_MKCOIN_05:
    DD _MKCOIN_05_TPG-_psel_anims
    DW 14, 33, -9, 0
_MKCOIN_05_TPG:
    DW 0,   165,   129,    0

    ALIGN 4
_MKCOIN_06:
    DD _MKCOIN_06_TPG-_psel_anims
    DW 10, 33, -12, 0
_MKCOIN_06_TPG:
    DW 0,   165,   162,    0

    ALIGN 4
_MKCOIN_07:
    DD _MKCOIN_07_TPG-_psel_anims
    DW 21, 33, -8, 0
_MKCOIN_07_TPG:
    DW 0,   181,   151,    0

    ALIGN 4
_MKCOIN_08:
    DD _MKCOIN_08_TPG-_psel_anims
    DW 30, 33, -3, 0
_MKCOIN_08_TPG:
    DW 0,   217,   179,    0

    ALIGN 4
_MKCOIN_09:
    DD _MKCOIN_09_TPG-_psel_anims
    DW 34, 33, -1, 0
_MKCOIN_09_TPG:
    DW 0,   217,    67,    0

    ALIGN 4
_HDMOTARO:
    DD _HDMOTARO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDMOTA_P-_psel_anims
_HDMOTARO_TPG:
    DW 2,    45,   173,    0

    ALIGN 4
_HDSHANG:
    DD _HDSHANG_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSHAG_P-_psel_anims
_HDSHANG_TPG:
    DW 4,   109,     1,    0

    ALIGN 4
_HDSUBZERO:
    DD _HDSUBZERO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSUBZ_P-_psel_anims
_HDSUBZERO_TPG:
    DW 4,   149,    51,    0

    ALIGN 4
_HDSWAT:
    DD _HDSWAT_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSWAT_P-_psel_anims
_HDSWAT_TPG:
    DW 4,    81,   104,    0

    ALIGN 4
_HDBRIDE:
    DD _HDBRIDE_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDBRDE_P-_psel_anims
_HDBRIDE_TPG:
    DW 4,   161,   151,    0

    ALIGN 4
_HDJAX:
    DD _HDJAX_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDJAX_P-_psel_anims
_HDJAX_TPG:
    DW 2,    85,   173,    0

    ALIGN 4
_HDLAO:
    DD _HDLAO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDLAO_P-_psel_anims
_HDLAO_TPG:
    DW 4,   149,     1,    0

    ALIGN 4
_HDSONYA:
    DD _HDSONYA_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSOYN_P-_psel_anims
_HDSONYA_TPG:
    DW 4,   189,    51,    0

    ALIGN 4
_HDKANO:
    DD _HDKANO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDKANO_P-_psel_anims
_HDKANO_TPG:
    DW 4,   121,   101,    0

    ALIGN 4
_HDMUSTARD:
    DD _HDMUSTARD_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDMUST_P-_psel_anims
_HDMUSTARD_TPG:
    DW 4,    81,   154,    0

    ALIGN 4
_HDLIUKANG:
    DD _HDLIUKANG_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDKANG_P-_psel_anims
_HDLIUKANG_TPG:
    DW 3,   141,   166,    0

    ALIGN 4
_HDSHEGORO:
    DD _HDSHEGORO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDGORO_P-_psel_anims
_HDSHEGORO_TPG:
    DW 4,   189,     1,    0

    ALIGN 4
_HDINDIAN:
    DD _HDINDIAN_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDINDY_P-_psel_anims
_HDINDIAN_TPG:
    DW 4,     1,   151,    0

    ALIGN 4
_HDKETCHUP:
    DD _HDKETCHUP_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDKETC_P-_psel_anims
_HDKETCHUP_TPG:
    DW 4,     1,   201,    0

    ALIGN 4
_HDTUSKAN:
    DD _HDTUSKAN_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSAND_P-_psel_anims
_HDTUSKAN_TPG:
    DW 4,   201,   168,    0

    ALIGN 4
_HDSMOKE:
    DD _HDSMOKE_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSMOK_P-_psel_anims
_HDSMOKE_TPG:
    DW 3,   181,   166,    0

    ALIGN 4
_HDSHAO:
    DD _HDSHAO_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _HDSHAO_P-_psel_anims
_HDSHAO_TPG:
    DW 4,    41,   104,    0

    ALIGN 4
_HDQUESTION:
    DD _HDQUESTION_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD _REDQ_P-_psel_anims
_HDQUESTION_TPG:
    DW 4,   161,   101,    0

    ALIGN 4
    PUBLIC _BOX_01
_BOX_01:
    DD _BOX_01_TPG-_psel_anims
    DW 38, 50, 0, 0
    DD bOX_p-_psel_anims
_BOX_01_TPG:
    DW 4,   121,   151,    0

    ALIGN 4
_BOX_02:
    DD _BOX_02_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_02_TPG:
    DW 0,   177,   184,    0

    ALIGN 4
_BOX_03:
    DD _BOX_03_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_03_TPG:
    DW 4,     1,   101,    0

    ALIGN 4
_BOX_04:
    DD _BOX_04_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_04_TPG:
    DW 4,    41,   154,    0

    ALIGN 4
_BOX_05:
    DD _BOX_05_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_05_TPG:
    DW 4,    41,   204,    0

    ALIGN 4
_BOX_06:
    DD _BOX_06_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_06_TPG:
    DW 4,    81,   204,    0

    ALIGN 4
_BOX_07:
    DD _BOX_07_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_07_TPG:
    DW 2,   213,   166,    0

    ALIGN 4
_BOX_08:
    DD _BOX_08_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_08_TPG:
    DW 3,    61,   187,    0

    ALIGN 4
_BOX_09:
    DD _BOX_09_TPG-_psel_anims
    DW 38, 50, 0, 0
_BOX_09_TPG:
    DW 4,   109,    51,    0

    ALIGN 4
    PUBLIC _SCURSOR
_SCURSOR:
    DD _SCURSOR_TPG-_psel_anims
    DW 42, 54, 0, 0
_SCURSOR_TPG:
    DW 2,     1,   173,    0

    ALIGN 4
    PUBLIC _MKBRICK
_MKBRICK:
    DD _MKBRICK_TPG-_psel_anims
    DW 154, 82, -41, -17
    DD _LADBRK_P-_psel_anims
_MKBRICK_TPG:
    DW  2,     1,    91,   0

    ALIGN 4
    PUBLIC _MKBRICK2
_MKBRICK2:
    DD _MKBRICK2_TPG-_psel_anims
    DW 154, 90, 0, 0
    DD _LADBRK_P-_psel_anims
_MKBRICK2_TPG:
    DW  2,     1,     1,   0

    ALIGN 4
    PUBLIC _UPEVILA
_UPEVILA:
    DD _UPEVILA_TPG-_psel_anims
    DW 181, 88, 0, 0
    DD _LADGND_P-_psel_anims
_UPEVILA_TPG:
    DW  0,     1,    18,   0

    ALIGN 4
    PUBLIC _UPEVILB
_UPEVILB:
    DD _UPEVILB_TPG-_psel_anims
    DW 140, 82, 0, 0
    DD _LADGND_P-_psel_anims
_UPEVILB_TPG:
    DW  3,     1,     1,   0

    ALIGN 4
_TXT_WARRIOR:
    DD _TXT_WARRIOR_TPG-_psel_anims
    DW 46, 8, 0, 0
    DD _boonpal-_psel_anims
_TXT_WARRIOR_TPG:
    DW 0,     1,   230,    0

    ALIGN 4
_TXT_NOVICE:
    DD _TXT_NOVICE_TPG-_psel_anims
    DW 37, 8, 0, 0
    DD _boonpal-_psel_anims
_TXT_NOVICE_TPG:
    DW 0,    93,   230,    0

    ALIGN 4
_TXT_MASTER:
    DD _TXT_MASTER_TPG-_psel_anims
    DW 41, 8, 0, 0
    DD _boonpal-_psel_anims
_TXT_MASTER_TPG:
    DW 0,    49,   230,    0

    ALIGN 4
    PUBLIC _ochar_order_mugs
_ochar_order_mugs:
    DD _HDKANO    - _ochar_order_mugs
    DD _HDSONYA   - _ochar_order_mugs
    DD _HDJAX     - _ochar_order_mugs
    DD _HDINDIAN  - _ochar_order_mugs
    DD _HDSUBZERO - _ochar_order_mugs
    DD _HDSWAT    - _ochar_order_mugs
    DD _HDBRIDE   - _ochar_order_mugs
    DD _HDKETCHUP - _ochar_order_mugs
    DD _HDMUSTARD - _ochar_order_mugs
    DD _HDLAO     - _ochar_order_mugs
    DD _HDTUSKAN  - _ochar_order_mugs
    DD _HDSHEGORO - _ochar_order_mugs
    DD _HDSHANG   - _ochar_order_mugs
    DD _HDLIUKANG - _ochar_order_mugs
    DD _HDSMOKE   - _ochar_order_mugs
    DD _HDMOTARO  - _ochar_order_mugs
    DD _HDSHAO    - _ochar_order_mugs

    ALIGN 4
    PUBLIC _ochar_picked_palettes
_ochar_picked_palettes:
    DD _HDKANOD_P - _ochar_picked_palettes
    DD _HDSOYND_P - _ochar_picked_palettes
    DD _HDJAXD_P  - _ochar_picked_palettes
    DD _HDINDYD_P - _ochar_picked_palettes
    DD _HDSUBZD_P - _ochar_picked_palettes
    DD _HDSWATD_P - _ochar_picked_palettes
    DD _HDBRDED_P - _ochar_picked_palettes
    DD _HDKETCD_P - _ochar_picked_palettes
    DD _HDMUSTD_P - _ochar_picked_palettes
    DD _HDLAOD_P  - _ochar_picked_palettes
    DD _HDSANDD_P - _ochar_picked_palettes
    DD _HDGOROD_P - _ochar_picked_palettes
    DD _HDSHAGD_P - _ochar_picked_palettes
    DD _HDKANGD_P - _ochar_picked_palettes
    DD _HDSMOKD_P - _ochar_picked_palettes
    DD _HDMOTAD_P - _ochar_picked_palettes
    DD _HDSHAOD_P - _ochar_picked_palettes

    ALIGN 4
    PUBLIC _emh_images
_emh_images:
    DD _TXT_WARRIOR - _emh_images
    DD _TXT_MASTER  - _emh_images
    DD _TXT_NOVICE  - _emh_images

_IMG:
    include data\psel.img

_PAL:
    include data\psel.pal

_END:

    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START

_MKPSEL_END:

    _DATA ENDS
    end
