    include overlay.i

BEGIN_CHAR

pieces:
    SW 05eH,04dH,012dH,04dH
    SD bgkano1a_ref-pieces,0
    SD bgkano1b_ref-pieces,0
    SD bgkano1c_ref-pieces,0
    SD bgkano1d_ref-pieces,0
    SD bgkano2a_ref-pieces,_BGKNBLU_P-pieces
    SD bgkano2b_ref-pieces,_BGKNBLU_P-pieces
    SD bgkano2c_ref-pieces,_BGKNBLU_P-pieces
    SD bgkano2d_ref-pieces,_BGKNBLU_P-pieces
    SD bgkano2e_ref-pieces,_BGKNBLU_P-pieces
    SD bgkano3a_ref-pieces,0
    SD bgkano3b_ref-pieces,0
    SD bgkano3c_ref-pieces,0
    SD bgkano3d_ref-pieces,0
    SD bgkano4a_ref-pieces,0
    SD 0

bgkano1a_ref:
    SD BGKANO1A-pieces,0
bgkano1b_ref:
    SD BGKANO1B-pieces,0
bgkano1c_ref:
    SD BGKANO1C-pieces,0
bgkano1d_ref:
    SD BGKANO1D-pieces,0
bgkano2a_ref:
    SD BGKANO2A-pieces,0
bgkano2b_ref:
    SD BGKANO2B-pieces,0
bgkano2c_ref:
    SD BGKANO2C-pieces,0
bgkano2d_ref:
    SD BGKANO2D-pieces,0
bgkano2e_ref:
    SD BGKANO2E-pieces,0
bgkano3a_ref:
    SD BGKANO3A-pieces,0
bgkano3b_ref:
    SD BGKANO3B-pieces,0
bgkano3c_ref:
    SD BGKANO3C-pieces,0
bgkano3d_ref:
    SD BGKANO3D-pieces,0
bgkano4a_ref:
    SD BGKANO4A-pieces,0


BGKANO1A:
    SD BGKANO1A_SUB-pieces,0
BGKANO1A_SUB:
    SD BGKANO1A_IMG-pieces
    SW 45, 67, 66, -35
    SD _BGKANO1_P-pieces
BGKANO1B:
    SD BGKANO1B_SUB-pieces,0
BGKANO1B_SUB:
    SD BGKANO1B_IMG-pieces
    SW 43, 82, -2, -7
    SD _BGKANO1_P-pieces
BGKANO1C:
    SD BGKANO1C_SUB-pieces,0
BGKANO1C_SUB:
    SD BGKANO1C_IMG-pieces
    SW 12, 60, -45, -9
    SD _BGKANO1_P-pieces
BGKANO1D:
    SD BGKANO1D_SUB-pieces,0
BGKANO1D_SUB:
    SD BGKANO1D_IMG-pieces
    SW 38, 65, -31, -93
    SD _BGKANO1_P-pieces
BGKANO2A:
    SD BGKANO2A_SUB-pieces,0
BGKANO2A_SUB:
    SD BGKANO2A_IMG-pieces
    SW 28, 44, 70, -55
    SD _BGKANO2_P-pieces
BGKANO2B:
    SD BGKANO2B_SUB-pieces,0
BGKANO2B_SUB:
    SD BGKANO2B_IMG-pieces
    SW 22, 67, 24, -30
    SD _BGKANO2_P-pieces
BGKANO2C:
    SD BGKANO2C_SUB-pieces,0
BGKANO2C_SUB:
    SD BGKANO2C_IMG-pieces
    SW 2, 9, -1, -79
    SD _BGKANO2_P-pieces
BGKANO2D:
    SD BGKANO2D_SUB-pieces,0
BGKANO2D_SUB:
    SD BGKANO2D_IMG-pieces
    SW 16, 37, 68, -137
    SD _BGKANO2_P-pieces
BGKANO2E:
    SD BGKANO2E_SUB-pieces,0
BGKANO2E_SUB:
    SD BGKANO2E_IMG-pieces
    SW 78, 93, 3, -81
    SD _BGKANO2_P-pieces
BGKANO3A:
    SD BGKANO3A_SUB-pieces,0
BGKANO3A_SUB:
    SD BGKANO3A_IMG-pieces
    SW 25, 36, 68, -59
    SD _BGKANO3_P-pieces
BGKANO3B:
    SD BGKANO3B_SUB-pieces,0
BGKANO3B_SUB:
    SD BGKANO3B_IMG-pieces
    SW 77, 137, 64, -37
    SD _BGKANO3_P-pieces
BGKANO3C:
    SD BGKANO3C_SUB-pieces,0
BGKANO3C_SUB:
    SD BGKANO3C_IMG-pieces
    SW 28, 36, -44, -114
    SD _BGKANO3_P-pieces
BGKANO3D:
    SD BGKANO3D_SUB-pieces,0
BGKANO3D_SUB:
    SD BGKANO3D_IMG-pieces
    SW 46, 117, -12, -23
    SD _BGKANO3_P-pieces
BGKANO4A:
    SD BGKANO4A_SUB-pieces,0
BGKANO4A_SUB:
    SD BGKANO4A_IMG-pieces
    SW 63, 72, 10, -39
    SD _BGKANO4_P-pieces

    ALIGN 4
    include VSKANO.PAL
    
    ALIGN 4
    include VSKANO.IMG

END_CHAR


