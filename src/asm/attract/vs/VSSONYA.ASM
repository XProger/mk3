    include overlay.i

BEGIN_CHAR

pieces:
    SW 05eH,04fH,012dH,04fH
    SD bgsonya1a_ref-pieces,0
    SD bgsonya1b_ref-pieces,0
    SD bgsonya1c_ref-pieces,0
    SD bgsonya1d_ref-pieces,0
    SD bgsonya1e_ref-pieces,0
    SD bgsonya1f_ref-pieces,0
    SD bgsonya2a_ref-pieces,_BGSNBLU_P-pieces
    SD bgsonya2b_ref-pieces,_BGSNBLU_P-pieces
    SD bgsonya2c_ref-pieces,_BGSNBLU_P-pieces
    SD bgsonya2d_ref-pieces,_BGSNBLU_P-pieces
    SD bgsonya3a_ref-pieces,0
    SD bgsonya3b_ref-pieces,0
    SD bgsonya3c_ref-pieces,0
    SD bgsonya3d_ref-pieces,0
    SD bgsonya3e_ref-pieces,0
    SD bgsonya3f_ref-pieces,0
    SD bgsonya3g_ref-pieces,0
    SD 0

bgsonya1a_ref:
    SD BGSONYA1A-pieces,0
bgsonya1b_ref:
    SD BGSONYA1B-pieces,0
bgsonya1c_ref:
    SD BGSONYA1C-pieces,0
bgsonya1d_ref:
    SD BGSONYA1D-pieces,0
bgsonya1e_ref:
    SD BGSONYA1E-pieces,0
bgsonya1f_ref:
    SD BGSONYA1F-pieces,0
bgsonya2a_ref:
    SD BGSONYA2A-pieces,0
bgsonya2b_ref:
    SD BGSONYA2B-pieces,0
bgsonya2c_ref:
    SD BGSONYA2C-pieces,0
bgsonya2d_ref:
    SD BGSONYA2D-pieces,0
bgsonya3a_ref:
    SD BGSONYA3A-pieces,0
bgsonya3b_ref:
    SD BGSONYA3B-pieces,0
bgsonya3c_ref:
    SD BGSONYA3C-pieces,0
bgsonya3d_ref:
    SD BGSONYA3D-pieces,0
bgsonya3e_ref:
    SD BGSONYA3E-pieces,0
bgsonya3f_ref:
    SD BGSONYA3F-pieces,0
bgsonya3g_ref:
    SD BGSONYA3G-pieces,0

BGSONYA1A:
    SD BGSONYA1A_SUB-pieces,0
BGSONYA1A_SUB:
    SD BGSONYA1A_IMG-pieces
    SW 64, 104, 75, -5
    SD _BGSON1_P-pieces
BGSONYA1B:
    SD BGSONYA1B_SUB-pieces,0
BGSONYA1B_SUB:
    SD BGSONYA1B_IMG-pieces
    SW 26, 70, 11, -2
    SD _BGSON1_P-pieces
BGSONYA1C:
    SD BGSONYA1C_SUB-pieces,0
BGSONYA1C_SUB:
    SD BGSONYA1C_IMG-pieces
    SW 20, 53, -13, -9
    SD _BGSON1_P-pieces
BGSONYA1D:
    SD BGSONYA1D_SUB-pieces,0
BGSONYA1D_SUB:
    SD BGSONYA1D_IMG-pieces
    SW 53, 31, 37, -124
    SD _BGSON1_P-pieces
BGSONYA1E:
    SD BGSONYA1E_SUB-pieces,0
BGSONYA1E_SUB:
    SD BGSONYA1E_IMG-pieces
    SW 34, 59, -16, -73
    SD _BGSON1_P-pieces
BGSONYA1F:
    SD BGSONYA1F_SUB-pieces,0
BGSONYA1F_SUB:
    SD BGSONYA1F_IMG-pieces
    SW 36, 39, -49, -93
    SD _BGSON1_P-pieces
BGSONYA2A:
    SD BGSONYA2A_SUB-pieces,0
BGSONYA2A_SUB:
    SD BGSONYA2A_IMG-pieces
    SW 6, 3, 51, -78
    SD _BGSON2_P-pieces
BGSONYA2B:
    SD BGSONYA2B_SUB-pieces,0
BGSONYA2B_SUB:
    SD BGSONYA2B_IMG-pieces
    SW 30, 37, 61, -136
    SD _BGSON2_P-pieces
BGSONYA2C:
    SD BGSONYA2C_SUB-pieces,0
BGSONYA2C_SUB:
    SD BGSONYA2C_IMG-pieces
    SW 34, 64, 22, -64
    SD _BGSON2_P-pieces
BGSONYA2D:
    SD BGSONYA2D_SUB-pieces,0
BGSONYA2D_SUB:
    SD BGSONYA2D_IMG-pieces
    SW 18, 59, -11, -70
    SD _BGSON2_P-pieces
BGSONYA3A:
    SD BGSONYA3A_SUB-pieces,0
BGSONYA3A_SUB:
    SD BGSONYA3A_IMG-pieces
    SW 7, 32, 34, -92
    SD _BGSON3_P-pieces
BGSONYA3B:
    SD BGSONYA3B_SUB-pieces,0
BGSONYA3B_SUB:
    SD BGSONYA3B_IMG-pieces
    SW 20, 70, 30, -57
    SD _BGSON3_P-pieces
BGSONYA3C:
    SD BGSONYA3C_SUB-pieces,0
BGSONYA3C_SUB:
    SD BGSONYA3C_IMG-pieces
    SW 38, 36, 43, -137
    SD _BGSON3_P-pieces
BGSONYA3D:
    SD BGSONYA3D_SUB-pieces,0
BGSONYA3D_SUB:
    SD BGSONYA3D_IMG-pieces
    SW 10, 21, 5, -151
    SD _BGSON3_P-pieces
BGSONYA3E:
    SD BGSONYA3E_SUB-pieces,0
BGSONYA3E_SUB:
    SD BGSONYA3E_IMG-pieces
    SW 16, 84, 10, -29
    SD _BGSON3_P-pieces
BGSONYA3F:
    SD BGSONYA3F_SUB-pieces,0
BGSONYA3F_SUB:
    SD BGSONYA3F_IMG-pieces
    SW 37, 91, -5, -24
    SD _BGSON3_P-pieces
BGSONYA3G:
    SD BGSONYA3G_SUB-pieces,0
BGSONYA3G_SUB:
    SD BGSONYA3G_IMG-pieces
    SW 15, 26, -72, -85
    SD _BGSON3_P-pieces

    ALIGN 4
    include VSSONYA.PAL
    
    ALIGN 4
    include VSSONYA.IMG

END_CHAR

