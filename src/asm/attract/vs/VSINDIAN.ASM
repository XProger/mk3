    include overlay.i

BEGIN_CHAR

pieces:
    DW  063H,025H+19+8,0125H,025H+19+8
    DD ingry1a_ref-pieces,0
    DD ingry1b_ref-pieces,0
    DD ingry1c_ref-pieces,0
    DD ingry1d_ref-pieces,0
    DD ingry1e_ref-pieces,0
    DD inblu1a_ref-pieces,_VINTAN_P-pieces
    DD inblu1b_ref-pieces,_VINTAN_P-pieces
    DD inblu1c_ref-pieces,_VINTAN_P-pieces
    DD inblu1d_ref-pieces,_VINTAN_P-pieces
    DD inskin1a_ref-pieces,0
    DD inskin1b_ref-pieces,0
    DD inskin1c_ref-pieces,0
    DD inskin1d_ref-pieces,0
    DD inskin1e_ref-pieces,0
    DD inskin1f_ref-pieces,0
    DD inskin1g_ref-pieces,0
    DD 0

ingry1a_ref:
    DD  INGRY1A-pieces,0
ingry1b_ref:
    DD  INGRY1B-pieces,0
ingry1c_ref:
    DD  INGRY1C-pieces,0
ingry1d_ref:
    DD  INGRY1D-pieces,0
ingry1e_ref:
    DD  INGRY1E-pieces,0
inblu1a_ref:
    DD  INBLU1A-pieces,0
inblu1b_ref:
    DD  INBLU1B-pieces,0
inblu1c_ref:
    DD  INBLU1C-pieces,0
inblu1d_ref:
    DD  INBLU1D-pieces,0
inskin1a_ref:
    DD  INSKIN1A-pieces,0
inskin1b_ref:
    DD  INSKIN1B-pieces,0
inskin1c_ref:
    DD  INSKIN1C-pieces,0
inskin1d_ref:
    DD  INSKIN1D-pieces,0
inskin1e_ref:
    DD  INSKIN1E-pieces,0
inskin1f_ref:
    DD  INSKIN1F-pieces,0
inskin1g_ref:
    DD  INSKIN1G-pieces,0

INGRY1A:
    DD  INGRY1A_SUB-pieces,0
INGRY1A_SUB:
    DD INGRY1A_IMG-pieces
    DW 21, 24, -62, -121
    DD _VINGRY_P-pieces
INGRY1B:
    DD  INGRY1B_SUB-pieces,0
INGRY1B_SUB:
    DD INGRY1B_IMG-pieces
    DW 23, 81, 72, -103
    DD _VINGRY_P-pieces
INGRY1C:
    DD  INGRY1C_SUB-pieces,0
INGRY1C_SUB:
    DD INGRY1C_IMG-pieces
    DW 41, 95, 49, -48
    DD _VINGRY_P-pieces
INGRY1D:
    DD  INGRY1D_SUB-pieces,0
INGRY1D_SUB:
    DD INGRY1D_IMG-pieces
    DW 19, 105, -25, -16
    DD _VINGRY_P-pieces
INGRY1E:
    DD  INGRY1E_SUB-pieces,0
INGRY1E_SUB:
    DD INGRY1E_IMG-pieces
    DW 64, 159, 38, -15
    DD _VINGRY_P-pieces
INBLU1A:
    DD  INBLU1A_SUB-pieces,0
INBLU1A_SUB:
    DD INBLU1A_IMG-pieces
    DW 21, 23, 64, -76
    DD _VINBLU_P-pieces
INBLU1B:
    DD  INBLU1B_SUB-pieces,0
INBLU1B_SUB:
    DD INBLU1B_IMG-pieces
    DW 38, 68, -2, -33
    DD _VINBLU_P-pieces
INBLU1C:
    DD  INBLU1C_SUB-pieces,0
INBLU1C_SUB:
    DD INBLU1C_IMG-pieces
    DW 22, 26, -19, -120
    DD _VINBLU_P-pieces
INBLU1D:
    DD  INBLU1D_SUB-pieces,0
INBLU1D_SUB:
    DD INBLU1D_IMG-pieces
    DW 64, 13, 56, -171
    DD _VINBLU_P-pieces
INSKIN1A:
    DD  INSKIN1A_SUB-pieces,0
INSKIN1A_SUB:
    DD INSKIN1A_IMG-pieces
    DW 34, 77, 88, -69
    DD _VINSKN_P-pieces
INSKIN1B:
    DD  INSKIN1B_SUB-pieces,0
INSKIN1B_SUB:
    DD INSKIN1B_IMG-pieces
    DW 33, 116, 58, -60
    DD _VINSKN_P-pieces
INSKIN1C:
    DD  INSKIN1C_SUB-pieces,0
INSKIN1C_SUB:
    DD INSKIN1C_IMG-pieces
    DW 28, 41, -12, -42
    DD _VINSKN_P-pieces
INSKIN1D:
    DD  INSKIN1D_SUB-pieces,0
INSKIN1D_SUB:
    DD INSKIN1D_IMG-pieces
    DW 18, 31, -67, -98
    DD _VINSKN_P-pieces
INSKIN1E:
    DD  INSKIN1E_SUB-pieces,0
INSKIN1E_SUB:
    DD INSKIN1E_IMG-pieces
    DW 14, 24, -25, -99
    DD _VINSKN_P-pieces
INSKIN1F:
    DD  INSKIN1F_SUB-pieces,0
INSKIN1F_SUB:
    DD INSKIN1F_IMG-pieces
    DW 54, 48, -19, -126
    DD _VINSKN_P-pieces
INSKIN1G:
    DD  INSKIN1G_SUB-pieces,0
INSKIN1G_SUB:
    DD INSKIN1G_IMG-pieces
    DW 44, 89, 26, -69
    DD _VINSKN_P-pieces

    ALIGN 4
    include VSINDIAN.PAL
    
    ALIGN 4
    include VSINDIAN.IMG

END_CHAR
