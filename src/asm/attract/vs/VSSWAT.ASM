    include overlay.i

BEGIN_CHAR

pieces:
    DW  063H,025H+29,0125H,025H+29
    DD copblue1a_ref-pieces,_VCOPRED_P-pieces
    DD copblue1b_ref-pieces,_VCOPRED_P-pieces
    DD copblue1c_ref-pieces,_VCOPRED_P-pieces
    DD copflesh1a_ref-pieces,0
    DD copflesh1b_ref-pieces,0
    DD copflesh1c_ref-pieces,0
    DD copflesh1d_ref-pieces,0
    DD copgrey1a_ref-pieces,0
    DD copgrey1b_ref-pieces,0
    DD copgrey1c_ref-pieces,0
    DD copgrey1d_ref-pieces,0
    DD 0

copblue1a_ref:
    DD  COPBLUE1A-pieces,0
copblue1b_ref:
    DD  COPBLUE1B-pieces,0
copblue1c_ref:
    DD  COPBLUE1C-pieces,0
copflesh1a_ref:
    DD  COPFLESH1A-pieces,0
copflesh1b_ref:
    DD  COPFLESH1B-pieces,0
copflesh1c_ref:
    DD  COPFLESH1C-pieces,0
copflesh1d_ref:
    DD  COPFLESH1D-pieces,0
copgrey1a_ref:
    DD  COPGREY1A-pieces,0
copgrey1b_ref:
    DD  COPGREY1B-pieces,0
copgrey1c_ref:
    DD  COPGREY1C-pieces,0
copgrey1d_ref:
    DD  COPGREY1D-pieces,0

COPBLUE1A:
    DD  COPBLUE1A_SUB-pieces,0
COPBLUE1A_SUB:
    DD COPBLUE1A_IMG-pieces
    DW 96, 72, 48, -66
    DD _VCOPBLU_P-pieces
COPBLUE1B:
    DD  COPBLUE1B_SUB-pieces,0
COPBLUE1B_SUB:
    DD COPBLUE1B_IMG-pieces
    DW 10, 9, 42, -150
    DD _VCOPBLU_P-pieces
COPBLUE1C:
    DD  COPBLUE1C_SUB-pieces,0
COPBLUE1C_SUB:
    DD COPBLUE1C_IMG-pieces
    DW 20, 14, 69, -171
    DD _VCOPBLU_P-pieces
COPFLESH1A:
    DD  COPFLESH1A_SUB-pieces,0
COPFLESH1A_SUB:
    DD COPFLESH1A_IMG-pieces
    DW 44, 39, -1, -31
    DD _VCOPSKN_P-pieces
COPFLESH1B:
    DD  COPFLESH1B_SUB-pieces,0
    DD _VCOPSKN_P-pieces
COPFLESH1B_SUB:
    DD COPFLESH1B_IMG-pieces
    DW 55, 35, 69, -97
    DD _VCOPSKN_P-pieces
COPFLESH1C:
    DD  COPFLESH1C_SUB-pieces,0
COPFLESH1C_SUB:
    DD COPFLESH1C_IMG-pieces
    DW 11, 16, 10, -127
    DD _VCOPSKN_P-pieces
COPFLESH1D:
    DD  COPFLESH1D_SUB-pieces,0
COPFLESH1D_SUB:
    DD COPFLESH1D_IMG-pieces
    DW 40, 60, -34, -111
    DD _VCOPSKN_P-pieces
COPGREY1A:
    DD  COPGREY1A_SUB-pieces,0
COPGREY1A_SUB:
    DD COPGREY1A_IMG-pieces
    DW 50, 33, 4, -13
    DD _VCOPGRY_P-pieces
COPGREY1B:
    DD  COPGREY1B_SUB-pieces,0
COPGREY1B_SUB:
    DD COPGREY1B_IMG-pieces
    DW 77, 134, 75, -50
    DD _VCOPGRY_P-pieces
COPGREY1C:
    DD  COPGREY1C_SUB-pieces,0
COPGREY1C_SUB:
    DD COPGREY1C_IMG-pieces
    DW 21, 31, -53, -139
    DD _VCOPGRY_P-pieces
COPGREY1D:
    DD  COPGREY1D_SUB-pieces,0
COPGREY1D_SUB:
    DD COPGREY1D_IMG-pieces
    DW 46, 133, -1, -51
    DD _VCOPGRY_P-pieces

    ALIGN 4
    include VSSWAT.PAL
    
    ALIGN 4
    include VSSWAT.IMG

END_CHAR

