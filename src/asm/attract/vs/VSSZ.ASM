    include overlay.i

BEGIN_CHAR

pieces:
    DW  063H,02dH+27,0125H,02dH+27
    DD szblue1a_ref-pieces,_VSZGRN_P-pieces
    DD szblue1b_ref-pieces,_VSZGRN_P-pieces
    DD szblue1c_ref-pieces,_VSZGRN_P-pieces
    DD szblue1d_ref-pieces,_VSZGRN_P-pieces
    DD szflesh1a_ref-pieces,0
    DD szflesh1b_ref-pieces,0
    DD szflesh1c_ref-pieces,0
    DD szflesh1d_ref-pieces,0
    DD szflesh1e_ref-pieces,0
    DD szflesh1f_ref-pieces,0
    DD szflesh1g_ref-pieces,0
    DD szflesh1h_ref-pieces,0
    DD szgrey1a_ref-pieces,0
    DD szgrey1b_ref-pieces,0
    DD szgrey1c_ref-pieces,0
    DD szgrey1d_ref-pieces,0
    DD szgrey1e_ref-pieces,0
    DD szgrey1f_ref-pieces,0
    DD szgrey1g_ref-pieces,0
    DD 0

szblue1a_ref:
    DD  SZBLUE1A-pieces,0
szblue1b_ref:
    DD  SZBLUE1B-pieces,0
szblue1c_ref:
    DD  SZBLUE1C-pieces,0
szblue1d_ref:
    DD  SZBLUE1D-pieces,0
szflesh1a_ref:
    DD  SZFLESH1A-pieces,0
szflesh1b_ref:
    DD  SZFLESH1B-pieces,0
szflesh1c_ref:
    DD  SZFLESH1C-pieces,0
szflesh1d_ref:
    DD  SZFLESH1D-pieces,0
szflesh1e_ref:
    DD  SZFLESH1E-pieces,0
szflesh1f_ref:
    DD  SZFLESH1F-pieces,0
szflesh1g_ref:
    DD  SZFLESH1G-pieces,0
szflesh1h_ref:
    DD  SZFLESH1H-pieces,0
szgrey1a_ref:
    DD  SZGREY1A-pieces,0
szgrey1b_ref:
    DD  SZGREY1B-pieces,0
szgrey1c_ref:
    DD  SZGREY1C-pieces,0
szgrey1d_ref:
    DD  SZGREY1D-pieces,0
szgrey1e_ref:
    DD  SZGREY1E-pieces,0
szgrey1f_ref:
    DD  SZGREY1F-pieces,0
szgrey1g_ref:
    DD  SZGREY1G-pieces,0

SZBLUE1A:
    DD  SZBLUE1A_SUB-pieces,0
SZBLUE1A_SUB:
    DD SZBLUE1A_IMG-pieces
    DW 30, 22, 60, -155
    DD _VSZBLU_P-pieces
SZBLUE1B:
    DD  SZBLUE1B_SUB-pieces,0
SZBLUE1B_SUB:
    DD SZBLUE1B_IMG-pieces
    DW 50, 104, 52, -45
    DD _VSZBLU_P-pieces
SZBLUE1C:
    DD  SZBLUE1C_SUB-pieces,0
SZBLUE1C_SUB:
    DD SZBLUE1C_IMG-pieces
    DW 8, 40, 2, -47
    DD _VSZBLU_P-pieces
SZBLUE1D:
    DD  SZBLUE1D_SUB-pieces,0
SZBLUE1D_SUB:
    DD SZBLUE1D_IMG-pieces
    DW 36, 65, 2, -80
    DD _VSZBLU_P-pieces
SZFLESH1A:
    DD  SZFLESH1A_SUB-pieces,0
SZFLESH1A_SUB:
    DD SZFLESH1A_IMG-pieces
    DW 31, 21, 36, -9
    DD _VSZSKN_P-pieces
SZFLESH1B:
    DD  SZFLESH1B_SUB-pieces,0
SZFLESH1B_SUB:
    DD SZFLESH1B_IMG-pieces
    DW 28, 28, 34, -120
    DD _VSZSKN_P-pieces
SZFLESH1C:
    DD  SZFLESH1C_SUB-pieces,0
SZFLESH1C_SUB:
    DD SZFLESH1C_IMG-pieces
    DW 75, 116, 88, -12
    DD _VSZSKN_P-pieces
SZFLESH1D:
    DD  SZFLESH1D_SUB-pieces,0
SZFLESH1D_SUB:
    DD SZFLESH1D_IMG-pieces
    DW 2, 13, 13, -45
    DD _VSZSKN_P-pieces
SZFLESH1E:
    DD  SZFLESH1E_SUB-pieces,0
SZFLESH1E_SUB:
    DD SZFLESH1E_IMG-pieces
    DW 15, 32, -62, -121
    DD _VSZSKN_P-pieces
SZFLESH1F:
    DD  SZFLESH1F_SUB-pieces,0
SZFLESH1F_SUB:
    DD SZFLESH1F_IMG-pieces
    DW 33, 87, 11, -38
    DD _VSZSKN_P-pieces
SZFLESH1G:
    DD  SZFLESH1G_SUB-pieces,0
SZFLESH1G_SUB:
    DD SZFLESH1G_IMG-pieces
    DW 45, 78, -13, -99
    DD _VSZSKN_P-pieces
SZFLESH1H:
    DD  SZFLESH1H_SUB-pieces,0
SZFLESH1H_SUB:
    DD SZFLESH1H_IMG-pieces
    DW 29, 54, -21, -29
    DD _VSZSKN_P-pieces
SZGREY1A:
    DD  SZGREY1A_SUB-pieces,0
SZGREY1A_SUB:
    DD SZGREY1A_IMG-pieces
    DW 51, 34, 83, -11
    DD _VSZGRY_P-pieces
SZGREY1B:
    DD  SZGREY1B_SUB-pieces,0
SZGREY1B_SUB:
    DD SZGREY1B_IMG-pieces
    DW 38, 60, 94, -117
    DD _VSZGRY_P-pieces
SZGREY1C:
    DD  SZGREY1C_SUB-pieces,0
SZGREY1C_SUB:
    DD SZGREY1C_IMG-pieces
    DW 54, 131, 56, -47
    DD _VSZGRY_P-pieces
SZGREY1D:
    DD  SZGREY1D_SUB-pieces,0
SZGREY1D_SUB:
    DD SZGREY1D_IMG-pieces
    DW 46, 51, -3, -13
    DD _VSZGRY_P-pieces
SZGREY1E:
    DD  SZGREY1E_SUB-pieces,0
SZGREY1E_SUB:
    DD SZGREY1E_IMG-pieces
    DW 6, 20, 2, -67
    DD _VSZGRY_P-pieces
SZGREY1F:
    DD  SZGREY1F_SUB-pieces,0
SZGREY1F_SUB:
    DD SZGREY1F_IMG-pieces
    DW 36, 61, 2, -83
    DD _VSZGRY_P-pieces
SZGREY1G:
    DD  SZGREY1G_SUB-pieces,0
SZGREY1G_SUB:
    DD SZGREY1G_IMG-pieces
    DW 46, 36, -23, -142
    DD _VSZGRY_P-pieces

    ALIGN 4
    include VSSZ.PAL
    
    ALIGN 4
    include VSSZ.IMG

END_CHAR
