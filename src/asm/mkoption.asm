;******************************************************************************
; File: mkoption.s
;
; By: David Schwartz
;
; Date: March 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III option Animation Tables
;******************************************************************************/

    include mkchar.i
    include mkbkgd.i

    PUBLIC _FRAME01
    PUBLIC _POLE01

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

    PUBLIC _MKOPTION_START
    PUBLIC _MKOPTION_END
_MKOPTION_START:
_START:

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
logomodBMOD:
    DW   339,   253
    DD     6, logomod_BLK - logomodBMOD, logobg_HDR - logomodBMOD, logobg_CLT - logomodBMOD

    ALIGN  4
logomod_BLK:
    DW     8,     5,    64, 00000h,     2
    DW     8,    85,    64, 00000h,     0
    DW     8,   165,    64, 00000h,     1
    DW   168,     5,    64, 00000h,     4
    DW   168,    85,    64, 00000h,     3
    DW   168,   165,    64, 00000h,     5

    ALIGN  4
logobg_HDR:
    DW     0,     1,    49,   160,    80
    DW     0,     1,   129,   160,    79
    DW     1,     1,     1,   160,    80
    DW     1,     1,    81,   160,    80
    DW     1,     1,   161,   160,    80
    DW     2,     1,     1,   160,    79

logobg_CLT:
    DD DBG1BOB - logobg_CLT

    ALIGN 4
    PUBLIC _options_module
_options_module:
    DW 0                    ; autoerase color
    DW 000h                 ; initial world y
    DW 000h                 ; ground y
    DW 000h                 ; initial worldx
    DW -0500h               ; scroll left limit
    DW 0500h                ; scroll right limit
    DD _calla_return
    DD _no_scroll           ; scroll table
    DD _dlists_bogus
    DD _bakmods
    DD logomodBMOD - _options_module
    DW 0fff6h,0fff0h
    DD 0ffffffffh
    DD 0                    ; no floor here !!

;*********************************
;**  MODULE DATA                **
;*********************************
    ALIGN 4
coinmodBMOD:
    DW   426,   671
    DD    28, coinmod_BLK - coinmodBMOD, mk3coin_HDR - coinmodBMOD, _mk3coin_CLT - coinmodBMOD

    ALIGN  4
coinmod_BLK:
    DW     8,     8,    64, 00000h,     0
    DW     8,   117,    64, 00000h,     0
    DW     8,   226,    64, 00000h,     0
    DW     8,   335,    64, 00000h,     0
    DW     8,   444,    64, 00000h,     0
    DW     8,   553,    64, 00000h,     0
    DW   110,     8,    64, 00000h,     0
    DW   110,   117,    64, 00000h,     0
    DW   110,   226,    64, 00000h,     0
    DW   110,   335,    64, 00000h,     0
    DW   110,   444,    64, 00000h,     0
    DW   110,   553,    64, 00000h,     0
    DW   212,     8,    64, 00000h,     0
    DW   212,   117,    64, 00000h,     0
    DW   212,   226,    64, 00000h,     0
    DW   212,   335,    64, 00000h,     0
    DW   212,   444,    64, 00000h,     0
    DW   212,   553,    64, 00000h,     0
    DW   314,     8,    64, 00000h,     0
    DW   314,   117,    64, 00000h,     0
    DW   314,   226,    64, 00000h,     0
    DW   314,   335,    64, 00000h,     0
    DW   314,   444,    64, 00000h,     0
    DW   314,   553,    64, 00000h,     0
    DW    77,   144,    70, 00100h,     1
    DW    79,   148,    69, 00000h,     2
    DW   218,   143,    69, 00000h,     4
    DW   200,   141,    70, 00100h,     3

    ALIGN  4
mk3coin_HDR:
    DW     2,   125,   130,   104,   109
    DW     2,     1,   130,   124,    39
    DW     0,     1,   208,   140,    45
    DW     0,     1,     1,   172,    48
    DW     2,     1,    80,   156,    50

    ALIGN 4
_mk3coin_CLT:
    DD CRUMP_P - _mk3coin_CLT
    DD MORTKOM_P - _mk3coin_CLT

    ALIGN 4
    PUBLIC _optcoin_module
_optcoin_module:
    DW NULL_IRQSKYE         ; autoerase color
    DW 0                    ; initial world y
    DW 0                    ; ground y
    DW 0                    ; initial worldx
    DW 0                    ; scroll left limit
    DW 0                    ; scroll right limit
    DD _calla_return
    DD _no_scroll           ; scroll table
    DD _dlists_buyin
    DD _bakmods
    DD coinmodBMOD - _optcoin_module
    DW 0ffbeh,0ff98h
    DD FORCE_EXIT
    DD 0

;*********************************
;**  ANIMATIONS                 **
;*********************************
     PUBLIC _options_anims
_options_anims:

    ALIGN 4
    PUBLIC _a_opt_dragon
_a_opt_dragon:
    DD ani_swpal
    DD _POLE01-_options_anims
    DD ani_swpal
    DD POLE02-_options_anims
    DD ani_swpal
    DD POLE03-_options_anims
    DD ani_swpal
    DD POLE04-_options_anims
    DD ani_swpal
    DD POLE05-_options_anims
    DD ani_swpal
    DD POLE06-_options_anims
    DD ani_swpal
    DD POLE07-_options_anims
    DD ani_swpal
    DD POLE08-_options_anims
    DD ani_swpal
    DD POLE09-_options_anims
    DD ani_swpal
    DD POLE10-_options_anims
    DD ani_swpal
    DD POLE11-_options_anims
    DD ani_swpal
    DD POLE12-_options_anims
    DD ani_swpal
    DD POLE13-_options_anims
    DD ani_swpal
    DD POLE14-_options_anims
    DD ani_swpal
    DD POLE15-_options_anims
    DD ani_swpal
    DD POLE16-_options_anims
    DD ani_swpal
    DD POLE17-_options_anims
    DD ani_swpal
    DD POLE18-_options_anims
    DD ani_swpal
    DD POLE19-_options_anims
    DD ani_swpal
    DD POLE20-_options_anims
    DD ani_swpal
    DD POLE21-_options_anims
    DD ani_swpal
    DD POLE22-_options_anims
    DD ani_swpal
    DD POLE23-_options_anims
    DD ani_swpal
    DD POLE24-_options_anims
    DD 0

    PUBLIC _a_logo
_a_logo:
    DD ani_swpal                    ; start
    DD _FRAME01-_options_anims
    DD ani_swpal
    DD FRAME02-_options_anims
    DD ani_swpal
    DD FRAME03-_options_anims
    DD ani_swpal
    DD FRAME04-_options_anims
    DD ani_swpal
    DD FRAME05-_options_anims
    DD 0

    DD ani_swpal                    ; game configure
    DD FRAME05-_options_anims
    DD ani_swpal
    DD FRAME06-_options_anims
    DD ani_swpal
    DD FRAME07-_options_anims
    DD ani_swpal
    DD FRAME08-_options_anims
    DD ani_swpal
    DD FRAME09-_options_anims
    DD 0

    DD ani_swpal                    ; control config
    DD FRAME09-_options_anims
    DD ani_swpal
    DD FRAME10-_options_anims
    DD ani_swpal
    DD FRAME11-_options_anims
    DD ani_swpal
    DD FRAME12-_options_anims
    DD ani_swpal
    DD FRAME13-_options_anims
    DD 0

    DD ani_swpal                    ; sound & music
    DD FRAME13-_options_anims
    DD ani_swpal
    DD FRAME14-_options_anims
    DD ani_swpal
    DD FRAME15-_options_anims
    DD ani_swpal
    DD FRAME16-_options_anims
    DD ani_swpal
    DD _FRAME01-_options_anims
    DD 0

    DD ani_swpal                    ; start
    DD FRAME05-_options_anims
    DD ani_swpal
    DD FRAME04-_options_anims
    DD ani_swpal
    DD FRAME03-_options_anims
    DD ani_swpal
    DD FRAME02-_options_anims
    DD ani_swpal
    DD _FRAME01-_options_anims
    DD 0

    DD ani_swpal                    ; game configure
    DD FRAME09-_options_anims
    DD ani_swpal
    DD FRAME08-_options_anims
    DD ani_swpal
    DD FRAME07-_options_anims
    DD ani_swpal
    DD FRAME06-_options_anims
    DD ani_swpal
    DD FRAME05-_options_anims
    DD 0

    DD ani_swpal                    ; control config
    DD FRAME13-_options_anims
    DD ani_swpal
    DD FRAME12-_options_anims
    DD ani_swpal
    DD FRAME11-_options_anims
    DD ani_swpal
    DD FRAME10-_options_anims
    DD ani_swpal
    DD FRAME09-_options_anims
    DD 0

    DD ani_swpal                    ; sound & music
    DD _FRAME01-_options_anims
    DD ani_swpal
    DD FRAME16-_options_anims
    DD ani_swpal
    DD FRAME15-_options_anims
    DD ani_swpal
    DD FRAME14-_options_anims
    DD ani_swpal
    DD FRAME13-_options_anims
    DD 0

    PUBLIC _a_credit
_a_credit:
    DD ani_swpal                    ; start -> credits
    DD _FRAME01-_options_anims
    DD ani_swpal
    DD QUEST1-_options_anims
    DD ani_swpal
    DD QUEST2-_options_anims
    DD ani_swpal
    DD QUEST4-_options_anims
    DD 0

    DD ani_swpal                    ; credits -> start
    DD QUEST4-_options_anims
    DD ani_swpal
    DD QUEST2-_options_anims
    DD ani_swpal
    DD QUEST1-_options_anims
    DD ani_swpal
    DD _FRAME01-_options_anims
    DD 0

QUEST1:
    DD QUEST1_IMG-_options_anims
    DW 86, 71, 43, 70
    DD QUEST1P-_options_anims
QUEST2:
    DD QUEST2_IMG-_options_anims
    DW 88, 78, 44, 70
    DD QUEST2P-_options_anims
QUEST4:
    DD QUEST4_IMG-_options_anims
    DW 87, 71, 44, 69
    DD QUEST4P-_options_anims
_FRAME01:
    DD _FRAME01_IMG-_options_anims
    DW 87, 71, 44, 69
    DD FRAME01P-_options_anims
FRAME02:
    DD FRAME02_IMG-_options_anims
    DW 102, 77, 51, 70
    DD FRAME02P-_options_anims
FRAME03:
    DD FRAME03_IMG-_options_anims
    DW 109, 79, 54, 71
    DD FRAME03P-_options_anims
FRAME04:
    DD FRAME04_IMG-_options_anims
    DW 102, 77, 51, 70
    DD FRAME04P-_options_anims
FRAME05:
    DD FRAME05_IMG-_options_anims
    DW 87, 71, 44, 69
    DD FRAME05P-_options_anims
FRAME06:
    DD FRAME06_IMG-_options_anims
    DW 102, 77, 51, 70
    DD FRAME06P-_options_anims
FRAME07:
    DD FRAME07_IMG-_options_anims
    DW 109, 80, 54, 71
    DD FRAME07P-_options_anims
FRAME08:
    DD FRAME08_IMG-_options_anims
    DW 100, 77, 51, 70
    DD FRAME08P-_options_anims
FRAME09:
    DD FRAME09_IMG-_options_anims
    DW 88, 71, 44, 69
    DD FRAME09P-_options_anims
FRAME10:
    DD FRAME10_IMG-_options_anims
    DW 102, 77, 51, 70
    DD FRAME10P-_options_anims
FRAME11:
    DD FRAME11_IMG-_options_anims
    DW 109, 80, 54, 71
    DD FRAME11P-_options_anims
FRAME12:
    DD FRAME12_IMG-_options_anims
    DW 100, 77, 51, 70
    DD FRAME12P-_options_anims
FRAME13:
    DD FRAME13_IMG-_options_anims
    DW 87, 71, 44, 69
    DD FRAME13P-_options_anims
FRAME14:
    DD FRAME14_IMG-_options_anims
    DW 103, 77, 51, 70
    DD FRAME14P-_options_anims
FRAME15:
    DD FRAME15_IMG-_options_anims
    DW 109, 80, 54, 71
    DD FRAME15P-_options_anims
FRAME16:
    DD FRAME16_IMG-_options_anims
    DW 100, 77, 50, 70
    DD FRAME16P-_options_anims
_POLE01:
    DD _POLE01_IMG-_options_anims
    DW 114, 100, 58, 100
    DD POLE01P-_options_anims
POLE02:
    DD POLE02_IMG-_options_anims
    DW 112, 100, 57, 100
    DD POLE02P-_options_anims
POLE03:
    DD POLE03_IMG-_options_anims
    DW 102, 100, 52, 100
    DD POLE03P-_options_anims
POLE04:
    DD POLE04_IMG-_options_anims
    DW 84, 100, 43, 100
    DD POLE04P-_options_anims
POLE05:
    DD POLE05_IMG-_options_anims
    DW 62, 100, 32, 100
    DD POLE05P-_options_anims
POLE06:
    DD POLE06_IMG-_options_anims
    DW 35, 100, 18, 100
    DD POLE06P-_options_anims
POLE07:
    DD POLE07_IMG-_options_anims
    DW 16, 100, 8, 100
    DD POLE07P-_options_anims
POLE08:
    DD POLE08_IMG-_options_anims
    DW 36, 100, 18, 100
    DD POLE08P-_options_anims
POLE09:
    DD POLE09_IMG-_options_anims
    DW 63, 100, 31, 100
    DD POLE09P-_options_anims
POLE10:
    DD POLE10_IMG-_options_anims
    DW 85, 101, 42, 100
    DD POLE10P-_options_anims
POLE11:
    DD POLE11_IMG-_options_anims
    DW 101, 100, 50, 100
    DD POLE11P-_options_anims
POLE12:
    DD POLE12_IMG-_options_anims
    DW 111, 100, 55, 100
    DD POLE12P-_options_anims
POLE13:
    DD POLE13_IMG-_options_anims
    DW 114, 100, 56, 100
    DD POLE13P-_options_anims
POLE14:
    DD POLE14_IMG-_options_anims
    DW 111, 100, 55, 100
    DD POLE14P-_options_anims
POLE15:
    DD POLE15_IMG-_options_anims
    DW 101, 100, 50, 100
    DD POLE15P-_options_anims
POLE16:
    DD POLE16_IMG-_options_anims
    DW 85, 100, 42, 100
    DD POLE16P-_options_anims
POLE17:
    DD POLE17_IMG-_options_anims
    DW 62, 100, 31, 100
    DD POLE17P-_options_anims
POLE18:
    DD POLE18_IMG-_options_anims
    DW 36, 100, 18, 100
    DD POLE18P-_options_anims
POLE19:
    DD POLE19_IMG-_options_anims
    DW 16, 100, 8, 100
    DD POLE19P-_options_anims
POLE20:
    DD POLE20_IMG-_options_anims
    DW 36, 100, 18, 100
    DD POLE20P-_options_anims
POLE21:
    DD POLE21_IMG-_options_anims
    DW 62, 101, 31, 100
    DD POLE21P-_options_anims
POLE22:
    DD POLE22_IMG-_options_anims
    DW 85, 100, 43, 100
    DD POLE22P-_options_anims
POLE23:
    DD POLE23_IMG-_options_anims
    DW 101, 100, 51, 100
    DD POLE23P-_options_anims
POLE24:
    DD POLE24_IMG-_options_anims
    DW 112, 100, 57, 100
    DD POLE24P-_options_anims

_IMG:
    include data\option.img

_PAL:
    include data\option.pal

_END:

    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START

_MKOPTION_END:

    _DATA ENDS
    end
