    ALIGN 4
blumodBMOD:
    SW 500,   256
    SD 6, blumod_BLK - blumodBMOD, gradient_HDR - blumodBMOD, _gradientb_CLT - blumodBMOD

    ALIGN 4
greenmodBMOD:
    SW 500,   256
    SD 6, blumod_BLK - greenmodBMOD, gradient_HDR - greenmodBMOD, _gradientg_CLT - greenmodBMOD

    ALIGN 4
redmodBMOD:
    SW 500,   256
    SD 6, blumod_BLK - redmodBMOD, gradient_HDR - redmodBMOD, _gradientr_CLT - redmodBMOD

    ALIGN 4
blumod_BLK:
    SW 9,     8,    64, 00200H,     0
    SW 9,   128,    64, 00220H,     0
    SW 169,     8,    64, 00200H,     0
    SW 169,   128,    64, 00220H,     0
    SW 329,     8,    64, 00200H,     0
    SW 329,   128,    64, 00220H,     0

    ALIGN 4
gradient_HDR:
    SW 0,     1,     1,   160,   120
