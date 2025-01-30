    include overlay.i

BEGIN_CHAR

pieces:
    DW 060H,035H+30,012cH,035H+30
    DD lkflesh1a_ref-pieces,0
    DD lkflesh1b_ref-pieces,0
    DD lkflesh1c_ref-pieces,0
    DD lkflesh1d_ref-pieces,0
    DD lkflesh1e_ref-pieces,0
    DD lkgrey1a_ref-pieces,0
    DD lkgrey1b_ref-pieces,0
    DD lkgrey1c_ref-pieces,0
    DD lkgrey1d_ref-pieces,0
    DD lkgrey1e_ref-pieces,0
    DD lkred1a_ref-pieces,_VLKYEL_P-pieces
    DD lkred1b_ref-pieces,_VLKYEL_P-pieces
    DD lkred1c_ref-pieces,_VLKYEL_P-pieces
    DD 0

lkflesh1a_ref:
    DD  LKFLESH1A-pieces,0
lkflesh1b_ref:
    DD  LKFLESH1B-pieces,0
lkflesh1c_ref:
    DD  LKFLESH1C-pieces,0
lkflesh1d_ref:
    DD  LKFLESH1D-pieces,0
lkflesh1e_ref:
    DD  LKFLESH1E-pieces,0
lkgrey1a_ref:
    DD  LKGREY1A-pieces,0
lkgrey1b_ref:
    DD  LKGREY1B-pieces,0
lkgrey1c_ref:
    DD  LKGREY1C-pieces,0
lkgrey1d_ref:
    DD  LKGREY1D-pieces,0
lkgrey1e_ref:
    DD  LKGREY1E-pieces,0
lkred1a_ref:
    DD  LKRED1A-pieces,0
lkred1b_ref:
    DD  LKRED1B-pieces,0
lkred1c_ref:
    DD  LKRED1C-pieces,0

LKFLESH1A:
    DD  LKFLESH1A_SUB-pieces,0
LKFLESH1A_SUB:
    DD LKFLESH1A_IMG-pieces
    DW 28, 73, 73, -66
    DD _VLKSKIN_P-pieces
LKFLESH1B:
    DD  LKFLESH1B_SUB-pieces,0
LKFLESH1B_SUB:
    DD LKFLESH1B_IMG-pieces
    DW 35, 98, 45, -57
    DD _VLKSKIN_P-pieces
LKFLESH1C:
    DD  LKFLESH1C_SUB-pieces,0
LKFLESH1C_SUB:
    DD LKFLESH1C_IMG-pieces
    DW 15, 26, -65, -79
    DD _VLKSKIN_P-pieces
LKFLESH1D:
    DD  LKFLESH1D_SUB-pieces,0
LKFLESH1D_SUB:
    DD LKFLESH1D_IMG-pieces
    DW 38, 78, -28, -76
    DD _VLKSKIN_P-pieces
LKFLESH1E:
    DD  LKFLESH1E_SUB-pieces,0
LKFLESH1E_SUB:
    DD LKFLESH1E_IMG-pieces
    DW 38, 124, 10, -28
    DD _VLKSKIN_P-pieces
LKGREY1A:
    DD  LKGREY1A_SUB-pieces,0
LKGREY1A_SUB:
    DD LKGREY1A_IMG-pieces
    DW 28, 80, 18, 0
    DD _VLKGRAY_P-pieces
LKGREY1B:
    DD  LKGREY1B_SUB-pieces,0
LKGREY1B_SUB:
    DD LKGREY1B_IMG-pieces
    DW 18, 67, -9, 0
    DD _VLKGRAY_P-pieces
LKGREY1C:
    DD  LKGREY1C_SUB-pieces,0
LKGREY1C_SUB:
    DD LKGREY1C_IMG-pieces
    DW 22, 36, -54, -98
    DD _VLKGRAY_P-pieces
LKGREY1D:
    DD  LKGREY1D_SUB-pieces,0
LKGREY1D_SUB:
    DD LKGREY1D_IMG-pieces
    DW 51, 48, 56, -121
    DD _VLKGRAY_P-pieces
LKGREY1E:
    DD  LKGREY1E_SUB-pieces,0
LKGREY1E_SUB:
    DD LKGREY1E_IMG-pieces
    DW 11, 18, 5, -152
    DD _VLKGRAY_P-pieces
LKRED1A:
    DD  LKRED1A_SUB-pieces,0
LKRED1A_SUB:
    DD LKRED1A_IMG-pieces
    DW 53, 56, 24, -19
    DD _VLKRED_P-pieces
LKRED1B:
    DD  LKRED1B_SUB-pieces,0
LKRED1B_SUB:
    DD LKRED1B_IMG-pieces
    DW 17, 27, 58, -143
    DD _VLKRED_P-pieces
LKRED1C:
    DD  LKRED1C_SUB-pieces,0
LKRED1C_SUB:
    DD LKRED1C_IMG-pieces
    DW 51, 23, 38, -147
    DD _VLKRED_P-pieces

    ALIGN 4
    include VSLKANG.PAL
    
    ALIGN 4
    include VSLKANG.IMG

END_CHAR
