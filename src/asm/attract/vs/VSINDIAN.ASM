    include overlay.i

BEGIN_CHAR

pieces:
    SW 063H,025H+19+8,0125H,025H+19+8
    SD ingry1a_ref-pieces,0
    SD ingry1b_ref-pieces,0
    SD ingry1c_ref-pieces,0
    SD ingry1d_ref-pieces,0
    SD ingry1e_ref-pieces,0
    SD inblu1a_ref-pieces,_VINTAN_P-pieces
    SD inblu1b_ref-pieces,_VINTAN_P-pieces
    SD inblu1c_ref-pieces,_VINTAN_P-pieces
    SD inblu1d_ref-pieces,_VINTAN_P-pieces
    SD inskin1a_ref-pieces,0
    SD inskin1b_ref-pieces,0
    SD inskin1c_ref-pieces,0
    SD inskin1d_ref-pieces,0
    SD inskin1e_ref-pieces,0
    SD inskin1f_ref-pieces,0
    SD inskin1g_ref-pieces,0
    SD 0

ingry1a_ref:
    SD INGRY1A-pieces,0
ingry1b_ref:
    SD INGRY1B-pieces,0
ingry1c_ref:
    SD INGRY1C-pieces,0
ingry1d_ref:
    SD INGRY1D-pieces,0
ingry1e_ref:
    SD INGRY1E-pieces,0
inblu1a_ref:
    SD INBLU1A-pieces,0
inblu1b_ref:
    SD INBLU1B-pieces,0
inblu1c_ref:
    SD INBLU1C-pieces,0
inblu1d_ref:
    SD INBLU1D-pieces,0
inskin1a_ref:
    SD INSKIN1A-pieces,0
inskin1b_ref:
    SD INSKIN1B-pieces,0
inskin1c_ref:
    SD INSKIN1C-pieces,0
inskin1d_ref:
    SD INSKIN1D-pieces,0
inskin1e_ref:
    SD INSKIN1E-pieces,0
inskin1f_ref:
    SD INSKIN1F-pieces,0
inskin1g_ref:
    SD INSKIN1G-pieces,0

INGRY1A:
    SD INGRY1A_SUB-pieces,0
INGRY1A_SUB:
    SD INGRY1A_IMG-pieces
    SW 21, 24, -62, -121
    SD _VINGRY_P-pieces
INGRY1B:
    SD INGRY1B_SUB-pieces,0
INGRY1B_SUB:
    SD INGRY1B_IMG-pieces
    SW 23, 81, 72, -103
    SD _VINGRY_P-pieces
INGRY1C:
    SD INGRY1C_SUB-pieces,0
INGRY1C_SUB:
    SD INGRY1C_IMG-pieces
    SW 41, 95, 49, -48
    SD _VINGRY_P-pieces
INGRY1D:
    SD INGRY1D_SUB-pieces,0
INGRY1D_SUB:
    SD INGRY1D_IMG-pieces
    SW 19, 105, -25, -16
    SD _VINGRY_P-pieces
INGRY1E:
    SD INGRY1E_SUB-pieces,0
INGRY1E_SUB:
    SD INGRY1E_IMG-pieces
    SW 64, 159, 38, -15
    SD _VINGRY_P-pieces
INBLU1A:
    SD INBLU1A_SUB-pieces,0
INBLU1A_SUB:
    SD INBLU1A_IMG-pieces
    SW 21, 23, 64, -76
    SD _VINBLU_P-pieces
INBLU1B:
    SD INBLU1B_SUB-pieces,0
INBLU1B_SUB:
    SD INBLU1B_IMG-pieces
    SW 38, 68, -2, -33
    SD _VINBLU_P-pieces
INBLU1C:
    SD INBLU1C_SUB-pieces,0
INBLU1C_SUB:
    SD INBLU1C_IMG-pieces
    SW 22, 26, -19, -120
    SD _VINBLU_P-pieces
INBLU1D:
    SD INBLU1D_SUB-pieces,0
INBLU1D_SUB:
    SD INBLU1D_IMG-pieces
    SW 64, 13, 56, -171
    SD _VINBLU_P-pieces
INSKIN1A:
    SD INSKIN1A_SUB-pieces,0
INSKIN1A_SUB:
    SD INSKIN1A_IMG-pieces
    SW 34, 77, 88, -69
    SD _VINSKN_P-pieces
INSKIN1B:
    SD INSKIN1B_SUB-pieces,0
INSKIN1B_SUB:
    SD INSKIN1B_IMG-pieces
    SW 33, 116, 58, -60
    SD _VINSKN_P-pieces
INSKIN1C:
    SD INSKIN1C_SUB-pieces,0
INSKIN1C_SUB:
    SD INSKIN1C_IMG-pieces
    SW 28, 41, -12, -42
    SD _VINSKN_P-pieces
INSKIN1D:
    SD INSKIN1D_SUB-pieces,0
INSKIN1D_SUB:
    SD INSKIN1D_IMG-pieces
    SW 18, 31, -67, -98
    SD _VINSKN_P-pieces
INSKIN1E:
    SD INSKIN1E_SUB-pieces,0
INSKIN1E_SUB:
    SD INSKIN1E_IMG-pieces
    SW 14, 24, -25, -99
    SD _VINSKN_P-pieces
INSKIN1F:
    SD INSKIN1F_SUB-pieces,0
INSKIN1F_SUB:
    SD INSKIN1F_IMG-pieces
    SW 54, 48, -19, -126
    SD _VINSKN_P-pieces
INSKIN1G:
    SD INSKIN1G_SUB-pieces,0
INSKIN1G_SUB:
    SD INSKIN1G_IMG-pieces
    SW 44, 89, 26, -69
    SD _VINSKN_P-pieces

    ALIGN 4
    include VSINDIAN.PAL
    
    ALIGN 4
    include VSINDIAN.IMG

END_CHAR
