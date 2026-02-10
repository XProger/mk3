    ALIGN 4
    PUBLIC _options_module
_options_module:
    SW 0                    ; autoerase color
    SW 000h                 ; initial world y
    SW 000h                 ; ground y
    SW 000h                 ; initial worldx
    SW -0500h               ; scroll left limit
    SW 0500h                ; scroll right limit
    SD calla_return
    SD scroll_no            ; scroll table
    SD dlists_bogus
    SD bakmods
    SD logomodBMOD - _options_module
    SW 0fff6h,0fff0h
    SD 0ffffffffh
    SD 0                    ; no floor here !!

    ALIGN 4
    PUBLIC _optcoin_module
_optcoin_module:
    SW NULL_IRQSKYE         ; autoerase color
    SW 0                    ; initial world y
    SW 0                    ; ground y
    SW 0                    ; initial worldx
    SW 0                    ; scroll left limit
    SW 0                    ; scroll right limit
    SD calla_return
    SD scroll_no            ; scroll table
    SD dlists_buyin
    SD bakmods
    SD coinmodBMOD - _optcoin_module
    SW 0ffbeh,0ff98h
    SD FORCE_EXIT
    SD 0

    ALIGN 4
logomodBMOD:
    SW 339,   253
    SD 6, logomod_BLK - logomodBMOD, logobg_HDR - logomodBMOD, logobg_CLT - logomodBMOD

    ALIGN 4
logomod_BLK:
    SW 8,     5,    64, 00000h,     2
    SW 8,    85,    64, 00000h,     0
    SW 8,   165,    64, 00000h,     1
    SW 168,     5,    64, 00000h,     4
    SW 168,    85,    64, 00000h,     3
    SW 168,   165,    64, 00000h,     5

    ALIGN 4
logobg_HDR:
    SW 0,     1,    49,   160,    80
    SW 0,     1,   129,   160,    79
    SW 1,     1,     1,   160,    80
    SW 1,     1,    81,   160,    80
    SW 1,     1,   161,   160,    80
    SW 2,     1,     1,   160,    79

    ALIGN 4
logobg_CLT:
    SD DBG1BOB - logobg_CLT


    ALIGN 4
coinmodBMOD:
    SW 426,   671
    SD 28, coinmod_BLK - coinmodBMOD, mk3coin_HDR - coinmodBMOD, _mk3coin_CLT - coinmodBMOD

    ALIGN 4
coinmod_BLK:
    SW 8,     8,    64, 00000h,     0
    SW 8,   117,    64, 00000h,     0
    SW 8,   226,    64, 00000h,     0
    SW 8,   335,    64, 00000h,     0
    SW 8,   444,    64, 00000h,     0
    SW 8,   553,    64, 00000h,     0
    SW 110,     8,    64, 00000h,     0
    SW 110,   117,    64, 00000h,     0
    SW 110,   226,    64, 00000h,     0
    SW 110,   335,    64, 00000h,     0
    SW 110,   444,    64, 00000h,     0
    SW 110,   553,    64, 00000h,     0
    SW 212,     8,    64, 00000h,     0
    SW 212,   117,    64, 00000h,     0
    SW 212,   226,    64, 00000h,     0
    SW 212,   335,    64, 00000h,     0
    SW 212,   444,    64, 00000h,     0
    SW 212,   553,    64, 00000h,     0
    SW 314,     8,    64, 00000h,     0
    SW 314,   117,    64, 00000h,     0
    SW 314,   226,    64, 00000h,     0
    SW 314,   335,    64, 00000h,     0
    SW 314,   444,    64, 00000h,     0
    SW 314,   553,    64, 00000h,     0
    SW 77,   144,    70, 00100h,     1
    SW 79,   148,    69, 00000h,     2
    SW 218,   143,    69, 00000h,     4
    SW 200,   141,    70, 00100h,     3

    ALIGN 4
mk3coin_HDR:
    SW 2,   125,   130,   104,   109
    SW 2,     1,   130,   124,    39
    SW 0,     1,   208,   140,    45
    SW 0,     1,     1,   172,    48
    SW 2,     1,    80,   156,    50

    ALIGN 4
_mk3coin_CLT:
    SD CRUMP_P - _mk3coin_CLT
    SD MORTKOM_P - _mk3coin_CLT
