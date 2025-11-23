    include overlay.i

BEGIN_CHAR

pieces:
    SW 060H,035H+30,012cH,035H+30
    SD lkflesh1a_ref-pieces,0
    SD lkflesh1b_ref-pieces,0
    SD lkflesh1c_ref-pieces,0
    SD lkflesh1d_ref-pieces,0
    SD lkflesh1e_ref-pieces,0
    SD lkgrey1a_ref-pieces,0
    SD lkgrey1b_ref-pieces,0
    SD lkgrey1c_ref-pieces,0
    SD lkgrey1d_ref-pieces,0
    SD lkgrey1e_ref-pieces,0
    SD lkred1a_ref-pieces,_VLKYEL_P-pieces
    SD lkred1b_ref-pieces,_VLKYEL_P-pieces
    SD lkred1c_ref-pieces,_VLKYEL_P-pieces
    SD 0

lkflesh1a_ref:
    SD LKFLESH1A-pieces,0
lkflesh1b_ref:
    SD LKFLESH1B-pieces,0
lkflesh1c_ref:
    SD LKFLESH1C-pieces,0
lkflesh1d_ref:
    SD LKFLESH1D-pieces,0
lkflesh1e_ref:
    SD LKFLESH1E-pieces,0
lkgrey1a_ref:
    SD LKGREY1A-pieces,0
lkgrey1b_ref:
    SD LKGREY1B-pieces,0
lkgrey1c_ref:
    SD LKGREY1C-pieces,0
lkgrey1d_ref:
    SD LKGREY1D-pieces,0
lkgrey1e_ref:
    SD LKGREY1E-pieces,0
lkred1a_ref:
    SD LKRED1A-pieces,0
lkred1b_ref:
    SD LKRED1B-pieces,0
lkred1c_ref:
    SD LKRED1C-pieces,0

LKFLESH1A:
    SD LKFLESH1A_SUB-pieces,0
LKFLESH1A_SUB:
    SD LKFLESH1A_IMG-pieces
    SW 28, 73, 73, -66
    SD _VLKSKIN_P-pieces
LKFLESH1B:
    SD LKFLESH1B_SUB-pieces,0
LKFLESH1B_SUB:
    SD LKFLESH1B_IMG-pieces
    SW 35, 98, 45, -57
    SD _VLKSKIN_P-pieces
LKFLESH1C:
    SD LKFLESH1C_SUB-pieces,0
LKFLESH1C_SUB:
    SD LKFLESH1C_IMG-pieces
    SW 15, 26, -65, -79
    SD _VLKSKIN_P-pieces
LKFLESH1D:
    SD LKFLESH1D_SUB-pieces,0
LKFLESH1D_SUB:
    SD LKFLESH1D_IMG-pieces
    SW 38, 78, -28, -76
    SD _VLKSKIN_P-pieces
LKFLESH1E:
    SD LKFLESH1E_SUB-pieces,0
LKFLESH1E_SUB:
    SD LKFLESH1E_IMG-pieces
    SW 38, 124, 10, -28
    SD _VLKSKIN_P-pieces
LKGREY1A:
    SD LKGREY1A_SUB-pieces,0
LKGREY1A_SUB:
    SD LKGREY1A_IMG-pieces
    SW 28, 80, 18, 0
    SD _VLKGRAY_P-pieces
LKGREY1B:
    SD LKGREY1B_SUB-pieces,0
LKGREY1B_SUB:
    SD LKGREY1B_IMG-pieces
    SW 18, 67, -9, 0
    SD _VLKGRAY_P-pieces
LKGREY1C:
    SD LKGREY1C_SUB-pieces,0
LKGREY1C_SUB:
    SD LKGREY1C_IMG-pieces
    SW 22, 36, -54, -98
    SD _VLKGRAY_P-pieces
LKGREY1D:
    SD LKGREY1D_SUB-pieces,0
LKGREY1D_SUB:
    SD LKGREY1D_IMG-pieces
    SW 51, 48, 56, -121
    SD _VLKGRAY_P-pieces
LKGREY1E:
    SD LKGREY1E_SUB-pieces,0
LKGREY1E_SUB:
    SD LKGREY1E_IMG-pieces
    SW 11, 18, 5, -152
    SD _VLKGRAY_P-pieces
LKRED1A:
    SD LKRED1A_SUB-pieces,0
LKRED1A_SUB:
    SD LKRED1A_IMG-pieces
    SW 53, 56, 24, -19
    SD _VLKRED_P-pieces
LKRED1B:
    SD LKRED1B_SUB-pieces,0
LKRED1B_SUB:
    SD LKRED1B_IMG-pieces
    SW 17, 27, 58, -143
    SD _VLKRED_P-pieces
LKRED1C:
    SD LKRED1C_SUB-pieces,0
LKRED1C_SUB:
    SD LKRED1C_IMG-pieces
    SW 51, 23, 38, -147
    SD _VLKRED_P-pieces

    ALIGN 4
    include VSLKANG.PAL
    
    ALIGN 4
    include VSLKANG.IMG

END_CHAR
