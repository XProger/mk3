    include overlay.i

BEGIN_CHAR

pieces:
    DW  05eH,04fH,012dH,04fH
    DD bgsonya1a_ref-pieces,0
    DD bgsonya1b_ref-pieces,0
    DD bgsonya1c_ref-pieces,0
    DD bgsonya1d_ref-pieces,0
    DD bgsonya1e_ref-pieces,0
    DD bgsonya1f_ref-pieces,0
    DD bgsonya2a_ref-pieces,_BGSNBLU_P-pieces
    DD bgsonya2b_ref-pieces,_BGSNBLU_P-pieces
    DD bgsonya2c_ref-pieces,_BGSNBLU_P-pieces
    DD bgsonya2d_ref-pieces,_BGSNBLU_P-pieces
    DD bgsonya3a_ref-pieces,0
    DD bgsonya3b_ref-pieces,0
    DD bgsonya3c_ref-pieces,0
    DD bgsonya3d_ref-pieces,0
    DD bgsonya3e_ref-pieces,0
    DD bgsonya3f_ref-pieces,0
    DD bgsonya3g_ref-pieces,0
    DD 0

bgsonya1a_ref:
    DD  BGSONYA1A-pieces,0
bgsonya1b_ref:
    DD  BGSONYA1B-pieces,0
bgsonya1c_ref:
    DD  BGSONYA1C-pieces,0
bgsonya1d_ref:
    DD  BGSONYA1D-pieces,0
bgsonya1e_ref:
    DD  BGSONYA1E-pieces,0
bgsonya1f_ref:
    DD  BGSONYA1F-pieces,0
bgsonya2a_ref:
    DD  BGSONYA2A-pieces,0
bgsonya2b_ref:
    DD  BGSONYA2B-pieces,0
bgsonya2c_ref:
    DD  BGSONYA2C-pieces,0
bgsonya2d_ref:
    DD  BGSONYA2D-pieces,0
bgsonya3a_ref:
    DD  BGSONYA3A-pieces,0
bgsonya3b_ref:
    DD  BGSONYA3B-pieces,0
bgsonya3c_ref:
    DD  BGSONYA3C-pieces,0
bgsonya3d_ref:
    DD  BGSONYA3D-pieces,0
bgsonya3e_ref:
    DD  BGSONYA3E-pieces,0
bgsonya3f_ref:
    DD  BGSONYA3F-pieces,0
bgsonya3g_ref:
    DD  BGSONYA3G-pieces,0

BGSONYA1A:
    DD  BGSONYA1A_SUB-pieces,0
BGSONYA1A_SUB:
    DD BGSONYA1A_IMG-pieces
    DW 64, 104, 75, -5
    DD _BGSON1_P-pieces
BGSONYA1B:
    DD  BGSONYA1B_SUB-pieces,0
BGSONYA1B_SUB:
    DD BGSONYA1B_IMG-pieces
    DW 26, 70, 11, -2
    DD _BGSON1_P-pieces
BGSONYA1C:
    DD  BGSONYA1C_SUB-pieces,0
BGSONYA1C_SUB:
    DD BGSONYA1C_IMG-pieces
    DW 20, 53, -13, -9
    DD _BGSON1_P-pieces
BGSONYA1D:
    DD  BGSONYA1D_SUB-pieces,0
BGSONYA1D_SUB:
    DD BGSONYA1D_IMG-pieces
    DW 53, 31, 37, -124
    DD _BGSON1_P-pieces
BGSONYA1E:
    DD  BGSONYA1E_SUB-pieces,0
BGSONYA1E_SUB:
    DD BGSONYA1E_IMG-pieces
    DW 34, 59, -16, -73
    DD _BGSON1_P-pieces
BGSONYA1F:
    DD  BGSONYA1F_SUB-pieces,0
BGSONYA1F_SUB:
    DD BGSONYA1F_IMG-pieces
    DW 36, 39, -49, -93
    DD _BGSON1_P-pieces
BGSONYA2A:
    DD  BGSONYA2A_SUB-pieces,0
BGSONYA2A_SUB:
    DD BGSONYA2A_IMG-pieces
    DW 6, 3, 51, -78
    DD _BGSON2_P-pieces
BGSONYA2B:
    DD  BGSONYA2B_SUB-pieces,0
BGSONYA2B_SUB:
    DD BGSONYA2B_IMG-pieces
    DW 30, 37, 61, -136
    DD _BGSON2_P-pieces
BGSONYA2C:
    DD  BGSONYA2C_SUB-pieces,0
BGSONYA2C_SUB:
    DD BGSONYA2C_IMG-pieces
    DW 34, 64, 22, -64
    DD _BGSON2_P-pieces
BGSONYA2D:
    DD  BGSONYA2D_SUB-pieces,0
BGSONYA2D_SUB:
    DD BGSONYA2D_IMG-pieces
    DW 18, 59, -11, -70
    DD _BGSON2_P-pieces
BGSONYA3A:
    DD  BGSONYA3A_SUB-pieces,0
BGSONYA3A_SUB:
    DD BGSONYA3A_IMG-pieces
    DW 7, 32, 34, -92
    DD _BGSON3_P-pieces
BGSONYA3B:
    DD  BGSONYA3B_SUB-pieces,0
BGSONYA3B_SUB:
    DD BGSONYA3B_IMG-pieces
    DW 20, 70, 30, -57
    DD _BGSON3_P-pieces
BGSONYA3C:
    DD  BGSONYA3C_SUB-pieces,0
BGSONYA3C_SUB:
    DD BGSONYA3C_IMG-pieces
    DW 38, 36, 43, -137
    DD _BGSON3_P-pieces
BGSONYA3D:
    DD  BGSONYA3D_SUB-pieces,0
BGSONYA3D_SUB:
    DD BGSONYA3D_IMG-pieces
    DW 10, 21, 5, -151
    DD _BGSON3_P-pieces
BGSONYA3E:
    DD  BGSONYA3E_SUB-pieces,0
BGSONYA3E_SUB:
    DD BGSONYA3E_IMG-pieces
    DW 16, 84, 10, -29
    DD _BGSON3_P-pieces
BGSONYA3F:
    DD  BGSONYA3F_SUB-pieces,0
BGSONYA3F_SUB:
    DD BGSONYA3F_IMG-pieces
    DW 37, 91, -5, -24
    DD _BGSON3_P-pieces
BGSONYA3G:
    DD  BGSONYA3G_SUB-pieces,0
BGSONYA3G_SUB:
    DD BGSONYA3G_IMG-pieces
    DW 15, 26, -72, -85
    DD _BGSON3_P-pieces

    ALIGN 4
    include VSSONYA.PAL
    
    ALIGN 4
    include VSSONYA.IMG

END_CHAR

