    include overlay.i

BEGIN_CHAR

pieces:
    DW  05cH,033H+17,0128H,033H+17
    DD shflesh1a_ref-pieces,0
    DD shflesh1b_ref-pieces,0
    DD shflesh1c_ref-pieces,0
    DD shflesh1d_ref-pieces,0
    DD shflesh1e_ref-pieces,0
    DD shflesh1f_ref-pieces,0
    DD shflesh1g_ref-pieces,0
    DD shflesh1h_ref-pieces,0
    DD shflesh1i_ref-pieces,0
    DD shgrey1a_ref-pieces,0
    DD shgrey1b_ref-pieces,0
    DD shgrey1c_ref-pieces,0
    DD shgrey1d_ref-pieces,0
    DD shgrey1e_ref-pieces,0
    DD shgrey1f_ref-pieces,0
    DD shgrey1g_ref-pieces,0
    DD shred1a_ref-pieces,_VSHBLU_P-pieces
    DD shred1b_ref-pieces,_VSHBLU_P-pieces
    DD shred1c_ref-pieces,_VSHBLU_P-pieces
    DD shred1d_ref-pieces,_VSHBLU_P-pieces
    DD  0

shflesh1a_ref:
    DD  SHFLESH1A-pieces,0
shflesh1b_ref:
    DD  SHFLESH1B-pieces,0
shflesh1c_ref:
    DD  SHFLESH1C-pieces,0
shflesh1d_ref:
    DD  SHFLESH1D-pieces,0
shflesh1e_ref:
    DD  SHFLESH1E-pieces,0
shflesh1f_ref:
    DD  SHFLESH1F-pieces,0
shflesh1g_ref:
    DD  SHFLESH1G-pieces,0
shflesh1h_ref:
    DD  SHFLESH1H-pieces,0
shflesh1i_ref:
    DD  SHFLESH1I-pieces,0
shgrey1a_ref:
    DD  SHGREY1A-pieces,0
shgrey1b_ref:
    DD  SHGREY1B-pieces,0
shgrey1c_ref:
    DD  SHGREY1C-pieces,0
shgrey1d_ref:
    DD  SHGREY1D-pieces,0
shgrey1e_ref:
    DD  SHGREY1E-pieces,0
shgrey1f_ref:
    DD  SHGREY1F-pieces,0
shgrey1g_ref:
    DD  SHGREY1G-pieces,0
shred1a_ref:
    DD  SHRED1A-pieces,0
shred1b_ref:
    DD  SHRED1B-pieces,0
shred1c_ref:
    DD  SHRED1C-pieces,0
shred1d_ref:
    DD  SHRED1D-pieces,0

SHFLESH1A:
    DD  SHFLESH1A_SUB-pieces,0
SHFLESH1A_SUB:
    DD SHFLESH1A_IMG-pieces
    DW 17, 27, 21, -155
    DD _VSHESKIN_P-pieces
SHFLESH1B:
    DD  SHFLESH1B_SUB-pieces,0
SHFLESH1B_SUB:
    DD SHFLESH1B_IMG-pieces
    DW 41, 43, 71, -139
    DD _VSHESKIN_P-pieces
SHFLESH1C:
    DD  SHFLESH1C_SUB-pieces,0
SHFLESH1C_SUB:
    DD SHFLESH1C_IMG-pieces
    DW 41, 65, -5, -13
    DD _VSHESKIN_P-pieces
SHFLESH1D:
    DD  SHFLESH1D_SUB-pieces,0
SHFLESH1D_SUB:
    DD SHFLESH1D_IMG-pieces
    DW 21, 41, 64, -8
    DD _VSHESKIN_P-pieces
SHFLESH1E:
    DD  SHFLESH1E_SUB-pieces,0
SHFLESH1E_SUB:
    DD SHFLESH1E_IMG-pieces
    DW 62, 85, 82, -62
    DD _VSHESKIN_P-pieces
SHFLESH1F:
    DD  SHFLESH1F_SUB-pieces,0
SHFLESH1F_SUB:
    DD SHFLESH1F_IMG-pieces
    DW 40, 96, -3, -77
    DD _VSHESKIN_P-pieces
SHFLESH1G:
    DD  SHFLESH1G_SUB-pieces,0
SHFLESH1G_SUB:
    DD SHFLESH1G_IMG-pieces
    DW 40, 85, -43, -93
    DD _VSHESKIN_P-pieces
SHFLESH1H:
    DD  SHFLESH1H_SUB-pieces,0
SHFLESH1H_SUB:
    DD SHFLESH1H_IMG-pieces
    DW 38, 88, 43, -15
    DD _VSHESKIN_P-pieces
SHFLESH1I:
    DD  SHFLESH1I_SUB-pieces,0
SHFLESH1I_SUB:
    DD SHFLESH1I_IMG-pieces
    DW 26, 105, 21, -44
    DD _VSHESKIN_P-pieces
SHGREY1A:
    DD  SHGREY1A_SUB-pieces,0
SHGREY1A_SUB:
    DD SHGREY1A_IMG-pieces
    DW 18, 20, 54, -10
    DD _VSHEGRY_P-pieces
SHGREY1B:
    DD  SHGREY1B_SUB-pieces,0
SHGREY1B_SUB:
    DD SHGREY1B_IMG-pieces
    DW 21, 20, 82, -72
    DD _VSHEGRY_P-pieces
SHGREY1C:
    DD  SHGREY1C_SUB-pieces,0
SHGREY1C_SUB:
    DD SHGREY1C_IMG-pieces
    DW 10, 14, 37, -59
    DD _VSHEGRY_P-pieces
SHGREY1D:
    DD  SHGREY1D_SUB-pieces,0
SHGREY1D_SUB:
    DD SHGREY1D_IMG-pieces
    DW 58, 57, 17, 2
    DD _VSHEGRY_P-pieces
SHGREY1E:
    DD  SHGREY1E_SUB-pieces,0
SHGREY1E_SUB:
    DD SHGREY1E_IMG-pieces
    DW 38, 23, 48, -134
    DD _VSHEGRY_P-pieces
SHGREY1F:
    DD  SHGREY1F_SUB-pieces,0
SHGREY1F_SUB:
    DD SHGREY1F_IMG-pieces
    DW 18, 17, -31, -161
    DD _VSHEGRY_P-pieces
SHGREY1G:
    DD  SHGREY1G_SUB-pieces,0
SHGREY1G_SUB:
    DD SHGREY1G_IMG-pieces
    DW 14, 27, -69, -121
    DD _VSHEGRY_P-pieces
SHRED1A:
    DD  SHRED1A_SUB-pieces,0
SHRED1A_SUB:
    DD SHRED1A_IMG-pieces
    DW 18, 32, 32, -150
    DD _VSHRED_P-pieces
SHRED1B:
    DD  SHRED1B_SUB-pieces,0
SHRED1B_SUB:
    DD SHRED1B_IMG-pieces
    DW 26, 61, -5, -76
    DD _VSHRED_P-pieces
SHRED1C:
    DD  SHRED1C_SUB-pieces,0
SHRED1C_SUB:
    DD SHRED1C_IMG-pieces
    DW 22, 21, 16, -135
    DD _VSHRED_P-pieces
SHRED1D:
    DD  SHRED1D_SUB-pieces,0
SHRED1D_SUB:
    DD SHRED1D_IMG-pieces
    DW 44, 94, 30, -52
    DD _VSHRED_P-pieces

    ALIGN 4
    include VSSG.PAL
    
    ALIGN 4
    include VSSG.IMG

END_CHAR
