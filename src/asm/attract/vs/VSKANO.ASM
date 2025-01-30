    include overlay.i

BEGIN_CHAR

pieces:
    DW  05eH,04dH,012dH,04dH
    DD bgkano1a_ref-pieces,0
    DD bgkano1b_ref-pieces,0
    DD bgkano1c_ref-pieces,0
    DD bgkano1d_ref-pieces,0
    DD bgkano2a_ref-pieces,_BGKNBLU_P-pieces
    DD bgkano2b_ref-pieces,_BGKNBLU_P-pieces
    DD bgkano2c_ref-pieces,_BGKNBLU_P-pieces
    DD bgkano2d_ref-pieces,_BGKNBLU_P-pieces
    DD bgkano2e_ref-pieces,_BGKNBLU_P-pieces
    DD bgkano3a_ref-pieces,0
    DD bgkano3b_ref-pieces,0
    DD bgkano3c_ref-pieces,0
    DD bgkano3d_ref-pieces,0
    DD bgkano4a_ref-pieces,0
    DD 0

bgkano1a_ref:
    DD  BGKANO1A-pieces,0
bgkano1b_ref:
    DD  BGKANO1B-pieces,0
bgkano1c_ref:
    DD  BGKANO1C-pieces,0
bgkano1d_ref:
    DD  BGKANO1D-pieces,0
bgkano2a_ref:
    DD  BGKANO2A-pieces,0
bgkano2b_ref:
    DD  BGKANO2B-pieces,0
bgkano2c_ref:
    DD  BGKANO2C-pieces,0
bgkano2d_ref:
    DD  BGKANO2D-pieces,0
bgkano2e_ref:
    DD  BGKANO2E-pieces,0
bgkano3a_ref:
    DD  BGKANO3A-pieces,0
bgkano3b_ref:
    DD  BGKANO3B-pieces,0
bgkano3c_ref:
    DD  BGKANO3C-pieces,0
bgkano3d_ref:
    DD  BGKANO3D-pieces,0
bgkano4a_ref:
    DD  BGKANO4A-pieces,0


BGKANO1A:
    DD  BGKANO1A_SUB-pieces,0
BGKANO1A_SUB:
    DD BGKANO1A_IMG-pieces
    DW 45, 67, 66, -35
    DD   _BGKANO1_P-pieces
BGKANO1B:
    DD  BGKANO1B_SUB-pieces,0
BGKANO1B_SUB:
    DD BGKANO1B_IMG-pieces
    DW 43, 82, -2, -7
    DD   _BGKANO1_P-pieces
BGKANO1C:
    DD  BGKANO1C_SUB-pieces,0
BGKANO1C_SUB:
    DD BGKANO1C_IMG-pieces
    DW 12, 60, -45, -9
    DD   _BGKANO1_P-pieces
BGKANO1D:
    DD  BGKANO1D_SUB-pieces,0
BGKANO1D_SUB:
    DD BGKANO1D_IMG-pieces
    DW 38, 65, -31, -93
    DD   _BGKANO1_P-pieces
BGKANO2A:
    DD  BGKANO2A_SUB-pieces,0
BGKANO2A_SUB:
    DD BGKANO2A_IMG-pieces
    DW 28, 44, 70, -55
    DD   _BGKANO2_P-pieces
BGKANO2B:
    DD  BGKANO2B_SUB-pieces,0
BGKANO2B_SUB:
    DD BGKANO2B_IMG-pieces
    DW 22, 67, 24, -30
    DD   _BGKANO2_P-pieces
BGKANO2C:
    DD  BGKANO2C_SUB-pieces,0
BGKANO2C_SUB:
    DD BGKANO2C_IMG-pieces
    DW 2, 9, -1, -79
    DD   _BGKANO2_P-pieces
BGKANO2D:
    DD  BGKANO2D_SUB-pieces,0
BGKANO2D_SUB:
    DD BGKANO2D_IMG-pieces
    DW 16, 37, 68, -137
    DD   _BGKANO2_P-pieces
BGKANO2E:
    DD  BGKANO2E_SUB-pieces,0
BGKANO2E_SUB:
    DD BGKANO2E_IMG-pieces
    DW 78, 93, 3, -81
    DD   _BGKANO2_P-pieces
BGKANO3A:
    DD  BGKANO3A_SUB-pieces,0
BGKANO3A_SUB:
    DD BGKANO3A_IMG-pieces
    DW 25, 36, 68, -59
    DD   _BGKANO3_P-pieces
BGKANO3B:
    DD  BGKANO3B_SUB-pieces,0
BGKANO3B_SUB:
    DD BGKANO3B_IMG-pieces
    DW 77, 137, 64, -37
    DD   _BGKANO3_P-pieces
BGKANO3C:
    DD  BGKANO3C_SUB-pieces,0
BGKANO3C_SUB:
    DD BGKANO3C_IMG-pieces
    DW 28, 36, -44, -114
    DD   _BGKANO3_P-pieces
BGKANO3D:
    DD  BGKANO3D_SUB-pieces,0
BGKANO3D_SUB:
    DD BGKANO3D_IMG-pieces
    DW 46, 117, -12, -23
    DD   _BGKANO3_P-pieces
BGKANO4A:
    DD  BGKANO4A_SUB-pieces,0
BGKANO4A_SUB:
    DD BGKANO4A_IMG-pieces
    DW 63, 72, 10, -39
    DD   _BGKANO4_P-pieces

    ALIGN 4
    include VSKANO.PAL
    
    ALIGN 4
    include VSKANO.IMG

END_CHAR


