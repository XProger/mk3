    include overlay.i

BEGIN_CHAR

pieces:
    SW 05cH,033H+17,0128H,033H+17
    SD shflesh1a_ref-pieces,0
    SD shflesh1b_ref-pieces,0
    SD shflesh1c_ref-pieces,0
    SD shflesh1d_ref-pieces,0
    SD shflesh1e_ref-pieces,0
    SD shflesh1f_ref-pieces,0
    SD shflesh1g_ref-pieces,0
    SD shflesh1h_ref-pieces,0
    SD shflesh1i_ref-pieces,0
    SD shgrey1a_ref-pieces,0
    SD shgrey1b_ref-pieces,0
    SD shgrey1c_ref-pieces,0
    SD shgrey1d_ref-pieces,0
    SD shgrey1e_ref-pieces,0
    SD shgrey1f_ref-pieces,0
    SD shgrey1g_ref-pieces,0
    SD shred1a_ref-pieces,_VSHBLU_P-pieces
    SD shred1b_ref-pieces,_VSHBLU_P-pieces
    SD shred1c_ref-pieces,_VSHBLU_P-pieces
    SD shred1d_ref-pieces,_VSHBLU_P-pieces
    SD 0

shflesh1a_ref:
    SD SHFLESH1A-pieces,0
shflesh1b_ref:
    SD SHFLESH1B-pieces,0
shflesh1c_ref:
    SD SHFLESH1C-pieces,0
shflesh1d_ref:
    SD SHFLESH1D-pieces,0
shflesh1e_ref:
    SD SHFLESH1E-pieces,0
shflesh1f_ref:
    SD SHFLESH1F-pieces,0
shflesh1g_ref:
    SD SHFLESH1G-pieces,0
shflesh1h_ref:
    SD SHFLESH1H-pieces,0
shflesh1i_ref:
    SD SHFLESH1I-pieces,0
shgrey1a_ref:
    SD SHGREY1A-pieces,0
shgrey1b_ref:
    SD SHGREY1B-pieces,0
shgrey1c_ref:
    SD SHGREY1C-pieces,0
shgrey1d_ref:
    SD SHGREY1D-pieces,0
shgrey1e_ref:
    SD SHGREY1E-pieces,0
shgrey1f_ref:
    SD SHGREY1F-pieces,0
shgrey1g_ref:
    SD SHGREY1G-pieces,0
shred1a_ref:
    SD SHRED1A-pieces,0
shred1b_ref:
    SD SHRED1B-pieces,0
shred1c_ref:
    SD SHRED1C-pieces,0
shred1d_ref:
    SD SHRED1D-pieces,0

SHFLESH1A:
    SD SHFLESH1A_SUB-pieces,0
SHFLESH1A_SUB:
    SD SHFLESH1A_IMG-pieces
    SW 17, 27, 21, -155
    SD _VSHESKIN_P-pieces
SHFLESH1B:
    SD SHFLESH1B_SUB-pieces,0
SHFLESH1B_SUB:
    SD SHFLESH1B_IMG-pieces
    SW 41, 43, 71, -139
    SD _VSHESKIN_P-pieces
SHFLESH1C:
    SD SHFLESH1C_SUB-pieces,0
SHFLESH1C_SUB:
    SD SHFLESH1C_IMG-pieces
    SW 41, 65, -5, -13
    SD _VSHESKIN_P-pieces
SHFLESH1D:
    SD SHFLESH1D_SUB-pieces,0
SHFLESH1D_SUB:
    SD SHFLESH1D_IMG-pieces
    SW 21, 41, 64, -8
    SD _VSHESKIN_P-pieces
SHFLESH1E:
    SD SHFLESH1E_SUB-pieces,0
SHFLESH1E_SUB:
    SD SHFLESH1E_IMG-pieces
    SW 62, 85, 82, -62
    SD _VSHESKIN_P-pieces
SHFLESH1F:
    SD SHFLESH1F_SUB-pieces,0
SHFLESH1F_SUB:
    SD SHFLESH1F_IMG-pieces
    SW 40, 96, -3, -77
    SD _VSHESKIN_P-pieces
SHFLESH1G:
    SD SHFLESH1G_SUB-pieces,0
SHFLESH1G_SUB:
    SD SHFLESH1G_IMG-pieces
    SW 40, 85, -43, -93
    SD _VSHESKIN_P-pieces
SHFLESH1H:
    SD SHFLESH1H_SUB-pieces,0
SHFLESH1H_SUB:
    SD SHFLESH1H_IMG-pieces
    SW 38, 88, 43, -15
    SD _VSHESKIN_P-pieces
SHFLESH1I:
    SD SHFLESH1I_SUB-pieces,0
SHFLESH1I_SUB:
    SD SHFLESH1I_IMG-pieces
    SW 26, 105, 21, -44
    SD _VSHESKIN_P-pieces
SHGREY1A:
    SD SHGREY1A_SUB-pieces,0
SHGREY1A_SUB:
    SD SHGREY1A_IMG-pieces
    SW 18, 20, 54, -10
    SD _VSHEGRY_P-pieces
SHGREY1B:
    SD SHGREY1B_SUB-pieces,0
SHGREY1B_SUB:
    SD SHGREY1B_IMG-pieces
    SW 21, 20, 82, -72
    SD _VSHEGRY_P-pieces
SHGREY1C:
    SD SHGREY1C_SUB-pieces,0
SHGREY1C_SUB:
    SD SHGREY1C_IMG-pieces
    SW 10, 14, 37, -59
    SD _VSHEGRY_P-pieces
SHGREY1D:
    SD SHGREY1D_SUB-pieces,0
SHGREY1D_SUB:
    SD SHGREY1D_IMG-pieces
    SW 58, 57, 17, 2
    SD _VSHEGRY_P-pieces
SHGREY1E:
    SD SHGREY1E_SUB-pieces,0
SHGREY1E_SUB:
    SD SHGREY1E_IMG-pieces
    SW 38, 23, 48, -134
    SD _VSHEGRY_P-pieces
SHGREY1F:
    SD SHGREY1F_SUB-pieces,0
SHGREY1F_SUB:
    SD SHGREY1F_IMG-pieces
    SW 18, 17, -31, -161
    SD _VSHEGRY_P-pieces
SHGREY1G:
    SD SHGREY1G_SUB-pieces,0
SHGREY1G_SUB:
    SD SHGREY1G_IMG-pieces
    SW 14, 27, -69, -121
    SD _VSHEGRY_P-pieces
SHRED1A:
    SD SHRED1A_SUB-pieces,0
SHRED1A_SUB:
    SD SHRED1A_IMG-pieces
    SW 18, 32, 32, -150
    SD _VSHRED_P-pieces
SHRED1B:
    SD SHRED1B_SUB-pieces,0
SHRED1B_SUB:
    SD SHRED1B_IMG-pieces
    SW 26, 61, -5, -76
    SD _VSHRED_P-pieces
SHRED1C:
    SD SHRED1C_SUB-pieces,0
SHRED1C_SUB:
    SD SHRED1C_IMG-pieces
    SW 22, 21, 16, -135
    SD _VSHRED_P-pieces
SHRED1D:
    SD SHRED1D_SUB-pieces,0
SHRED1D_SUB:
    SD SHRED1D_IMG-pieces
    SW 44, 94, 30, -52
    SD _VSHRED_P-pieces

    ALIGN 4
    include VSSG.PAL
    
    ALIGN 4
    include VSSG.IMG

END_CHAR
