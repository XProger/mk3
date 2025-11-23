    include overlay.i

BEGIN_CHAR

pieces:
    SW 063H,02dH+27,0125H,02dH+27
    SD szblue1a_ref-pieces,_VSZGRN_P-pieces
    SD szblue1b_ref-pieces,_VSZGRN_P-pieces
    SD szblue1c_ref-pieces,_VSZGRN_P-pieces
    SD szblue1d_ref-pieces,_VSZGRN_P-pieces
    SD szflesh1a_ref-pieces,0
    SD szflesh1b_ref-pieces,0
    SD szflesh1c_ref-pieces,0
    SD szflesh1d_ref-pieces,0
    SD szflesh1e_ref-pieces,0
    SD szflesh1f_ref-pieces,0
    SD szflesh1g_ref-pieces,0
    SD szflesh1h_ref-pieces,0
    SD szgrey1a_ref-pieces,0
    SD szgrey1b_ref-pieces,0
    SD szgrey1c_ref-pieces,0
    SD szgrey1d_ref-pieces,0
    SD szgrey1e_ref-pieces,0
    SD szgrey1f_ref-pieces,0
    SD szgrey1g_ref-pieces,0
    SD 0

szblue1a_ref:
    SD SZBLUE1A-pieces,0
szblue1b_ref:
    SD SZBLUE1B-pieces,0
szblue1c_ref:
    SD SZBLUE1C-pieces,0
szblue1d_ref:
    SD SZBLUE1D-pieces,0
szflesh1a_ref:
    SD SZFLESH1A-pieces,0
szflesh1b_ref:
    SD SZFLESH1B-pieces,0
szflesh1c_ref:
    SD SZFLESH1C-pieces,0
szflesh1d_ref:
    SD SZFLESH1D-pieces,0
szflesh1e_ref:
    SD SZFLESH1E-pieces,0
szflesh1f_ref:
    SD SZFLESH1F-pieces,0
szflesh1g_ref:
    SD SZFLESH1G-pieces,0
szflesh1h_ref:
    SD SZFLESH1H-pieces,0
szgrey1a_ref:
    SD SZGREY1A-pieces,0
szgrey1b_ref:
    SD SZGREY1B-pieces,0
szgrey1c_ref:
    SD SZGREY1C-pieces,0
szgrey1d_ref:
    SD SZGREY1D-pieces,0
szgrey1e_ref:
    SD SZGREY1E-pieces,0
szgrey1f_ref:
    SD SZGREY1F-pieces,0
szgrey1g_ref:
    SD SZGREY1G-pieces,0

SZBLUE1A:
    SD SZBLUE1A_SUB-pieces,0
SZBLUE1A_SUB:
    SD SZBLUE1A_IMG-pieces
    SW 30, 22, 60, -155
    SD _VSZBLU_P-pieces
SZBLUE1B:
    SD SZBLUE1B_SUB-pieces,0
SZBLUE1B_SUB:
    SD SZBLUE1B_IMG-pieces
    SW 50, 104, 52, -45
    SD _VSZBLU_P-pieces
SZBLUE1C:
    SD SZBLUE1C_SUB-pieces,0
SZBLUE1C_SUB:
    SD SZBLUE1C_IMG-pieces
    SW 8, 40, 2, -47
    SD _VSZBLU_P-pieces
SZBLUE1D:
    SD SZBLUE1D_SUB-pieces,0
SZBLUE1D_SUB:
    SD SZBLUE1D_IMG-pieces
    SW 36, 65, 2, -80
    SD _VSZBLU_P-pieces
SZFLESH1A:
    SD SZFLESH1A_SUB-pieces,0
SZFLESH1A_SUB:
    SD SZFLESH1A_IMG-pieces
    SW 31, 21, 36, -9
    SD _VSZSKN_P-pieces
SZFLESH1B:
    SD SZFLESH1B_SUB-pieces,0
SZFLESH1B_SUB:
    SD SZFLESH1B_IMG-pieces
    SW 28, 28, 34, -120
    SD _VSZSKN_P-pieces
SZFLESH1C:
    SD SZFLESH1C_SUB-pieces,0
SZFLESH1C_SUB:
    SD SZFLESH1C_IMG-pieces
    SW 75, 116, 88, -12
    SD _VSZSKN_P-pieces
SZFLESH1D:
    SD SZFLESH1D_SUB-pieces,0
SZFLESH1D_SUB:
    SD SZFLESH1D_IMG-pieces
    SW 2, 13, 13, -45
    SD _VSZSKN_P-pieces
SZFLESH1E:
    SD SZFLESH1E_SUB-pieces,0
SZFLESH1E_SUB:
    SD SZFLESH1E_IMG-pieces
    SW 15, 32, -62, -121
    SD _VSZSKN_P-pieces
SZFLESH1F:
    SD SZFLESH1F_SUB-pieces,0
SZFLESH1F_SUB:
    SD SZFLESH1F_IMG-pieces
    SW 33, 87, 11, -38
    SD _VSZSKN_P-pieces
SZFLESH1G:
    SD SZFLESH1G_SUB-pieces,0
SZFLESH1G_SUB:
    SD SZFLESH1G_IMG-pieces
    SW 45, 78, -13, -99
    SD _VSZSKN_P-pieces
SZFLESH1H:
    SD SZFLESH1H_SUB-pieces,0
SZFLESH1H_SUB:
    SD SZFLESH1H_IMG-pieces
    SW 29, 54, -21, -29
    SD _VSZSKN_P-pieces
SZGREY1A:
    SD SZGREY1A_SUB-pieces,0
SZGREY1A_SUB:
    SD SZGREY1A_IMG-pieces
    SW 51, 34, 83, -11
    SD _VSZGRY_P-pieces
SZGREY1B:
    SD SZGREY1B_SUB-pieces,0
SZGREY1B_SUB:
    SD SZGREY1B_IMG-pieces
    SW 38, 60, 94, -117
    SD _VSZGRY_P-pieces
SZGREY1C:
    SD SZGREY1C_SUB-pieces,0
SZGREY1C_SUB:
    SD SZGREY1C_IMG-pieces
    SW 54, 131, 56, -47
    SD _VSZGRY_P-pieces
SZGREY1D:
    SD SZGREY1D_SUB-pieces,0
SZGREY1D_SUB:
    SD SZGREY1D_IMG-pieces
    SW 46, 51, -3, -13
    SD _VSZGRY_P-pieces
SZGREY1E:
    SD SZGREY1E_SUB-pieces,0
SZGREY1E_SUB:
    SD SZGREY1E_IMG-pieces
    SW 6, 20, 2, -67
    SD _VSZGRY_P-pieces
SZGREY1F:
    SD SZGREY1F_SUB-pieces,0
SZGREY1F_SUB:
    SD SZGREY1F_IMG-pieces
    SW 36, 61, 2, -83
    SD _VSZGRY_P-pieces
SZGREY1G:
    SD SZGREY1G_SUB-pieces,0
SZGREY1G_SUB:
    SD SZGREY1G_IMG-pieces
    SW 46, 36, -23, -142
    SD _VSZGRY_P-pieces

    ALIGN 4
    include VSSZ.PAL
    
    ALIGN 4
    include VSSZ.IMG

END_CHAR
