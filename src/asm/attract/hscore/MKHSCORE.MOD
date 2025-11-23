    ALIGN 4
STEELMODBMOD:
    SW 333,   248
    SD 4, STEELMOD_BLK - STEELMODBMOD, steelvsx_HDR - STEELMODBMOD, steelvsx_CLT - STEELMODBMOD

    ALIGN 4
STEELMOD_BLK:
    SW 2,     2,    64, 00000h,     0
    SW 2,   115,    64, 00000h,     1
    SW 162,     2,    64, 00010h,     0
    SW 162,   115,    64, 00010h,     1

    ALIGN 4
steelvsx_HDR:
    SW 0,     1,     1,   164,   113
    SW 0,     1,   114,   164,   126
