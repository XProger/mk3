    ALIGN 4
    PUBLIC _buyin_module
_buyin_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 4                   ; initial world y
    SW 0e8H                ; ground y
    SW 6                   ; initial worldx
    SW -050H               ; scroll left limit
    SW 0fffH               ; scroll right limit

    SD calla_return
    SD scroll_no           ; scroll table
    SD dlists_buyin

    SD bakmods
    SD buyintopBMOD - _buyin_module
    SW 0fff7H,-24+5
    SD buyinbotBMOD - _buyin_module
    SW 0fff4H,060H+5

    SD FORCE_EXIT
    SD 0

    ALIGN 4
buyintopBMOD:
    SW 350,   159
    SD 13, buyintop_BLK - buyintopBMOD, mkbuyin_HDR - buyintopBMOD, _mkbuyin_CLT - buyintopBMOD

    ALIGN 4
buyintop_BLK:
    SW 15,     8,    64, 00000H,     2
    SW 15,   123,   100, 00000H,     3
    SW 53,     8,    64, 00000H,     5
    SW 57,   123,   100, 00000H,     6
    SW 84,   123,   100, 00000H,     7
    SW 135,     8,    64, 00000H,    10
    SW 137,   123,   100, 00000H,     6
    SW 177,   123,   100, 00000H,    13
    SW 214,     8,    64, 00000H,    15
    SW 214,   123,   100, 00000H,    14
    SW 252,   123,   100, 00000H,    17
    SW 291,   123,   100, 00000H,    19
    SW 294,     8,    64, 00000H,    20

    ALIGN 4
buyinbotBMOD:
    SW 354,   161
    SD 10, buyinbot_BLK - buyinbotBMOD, mkbuyin_HDR - buyinbotBMOD, _mkbuyin_CLT - buyinbotBMOD

    ALIGN 4
buyinbot_BLK:
    SW 18,    16,    64, 00000H,     1
    SW 18,    33,   100, 00000H,     0
    SW 47,    13,    64, 00000H,     4
    SW 97,    16,    64, 00000H,     8
    SW 126,    13,    64, 00000H,     9
    SW 177,    16,    64, 00000H,    11
    SW 180,    13,    64, 00000H,    12
    SW 243,    13,    64, 00000H,    16
    SW 258,    16,    64, 00000H,    18
    SW 323,    33,    64, 00000H,    21

    ALIGN 4
mkbuyin_HDR:
    SW 0,   233,   162,    20,     4
    SW 0,   169,     1,    80,   136
    SW 2,   125,     1,    40,   137
    SW 0,   137,   137,    56,    25
    SW 0,     1,   137,    68,    25
    SW 0,     1,     1,    84,   136
    SW 0,   153,   162,    40,    25
    SW 0,   193,   137,    56,    25
    SW 1,     1,     1,    80,   136
    SW 0,     1,   162,    56,    25
    SW 1,    81,     1,    80,   136
    SW 0,    85,     1,    84,   136
    SW 0,    57,   162,    52,    25
    SW 0,   193,   162,    40,    25
    SW 0,     1,   187,    40,    25
    SW 1,   161,     1,    80,   136
    SW 0,    69,   137,    68,    25
    SW 0,    41,   187,    40,    25
    SW 2,     1,     1,    80,   136
    SW 0,   109,   162,    44,    25
    SW 2,    81,     1,    44,   136
    SW 0,    81,   187,    16,     4

    ALIGN 4
_mkbuyin_CLT:
    SD BUYIN_p - _mkbuyin_CLT
