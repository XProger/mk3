    ALIGN 4
    PUBLIC _options_module
_options_module:
    DW 0                    ; autoerase color
    DW 000h                 ; initial world y
    DW 000h                 ; ground y
    DW 000h                 ; initial worldx
    DW -0500h               ; scroll left limit
    DW 0500h                ; scroll right limit
    DD calla_return
    DD scroll_no            ; scroll table
    DD dlists_bogus
    DD bakmods
    DD logomodBMOD - _options_module
    DW 0fff6h,0fff0h
    DD 0ffffffffh
    DD 0                    ; no floor here !!

    ALIGN 4
    PUBLIC _optcoin_module
_optcoin_module:
    DW NULL_IRQSKYE         ; autoerase color
    DW 0                    ; initial world y
    DW 0                    ; ground y
    DW 0                    ; initial worldx
    DW 0                    ; scroll left limit
    DW 0                    ; scroll right limit
    DD calla_return
    DD scroll_no            ; scroll table
    DD dlists_buyin
    DD bakmods
    DD coinmodBMOD - _optcoin_module
    DW 0ffbeh,0ff98h
    DD FORCE_EXIT
    DD 0

    ALIGN 4
logomodBMOD:
    DW   339,   253
    DD     6, logomod_BLK - logomodBMOD, logobg_HDR - logomodBMOD, logobg_CLT - logomodBMOD

    ALIGN 4
logomod_BLK:
    DW     8,     5,    64, 00000h,     2
    DW     8,    85,    64, 00000h,     0
    DW     8,   165,    64, 00000h,     1
    DW   168,     5,    64, 00000h,     4
    DW   168,    85,    64, 00000h,     3
    DW   168,   165,    64, 00000h,     5

    ALIGN 4
logobg_HDR:
    DW     0,     1,    49,   160,    80
    DW     0,     1,   129,   160,    79
    DW     1,     1,     1,   160,    80
    DW     1,     1,    81,   160,    80
    DW     1,     1,   161,   160,    80
    DW     2,     1,     1,   160,    79

    ALIGN 4
logobg_CLT:
    DD DBG1BOB - logobg_CLT


    ALIGN 4
coinmodBMOD:
    DW   426,   671
    DD    28, coinmod_BLK - coinmodBMOD, mk3coin_HDR - coinmodBMOD, _mk3coin_CLT - coinmodBMOD

    ALIGN 4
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

    ALIGN 4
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
