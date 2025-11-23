    include overlay.i

BEGIN_CHAR

pieces:
    SW 063H,025H+29,0125H,025H+29
    SD copblue1a_ref-pieces,_VCOPRED_P-pieces
    SD copblue1b_ref-pieces,_VCOPRED_P-pieces
    SD copblue1c_ref-pieces,_VCOPRED_P-pieces
    SD copflesh1a_ref-pieces,0
    SD copflesh1b_ref-pieces,0
    SD copflesh1c_ref-pieces,0
    SD copflesh1d_ref-pieces,0
    SD copgrey1a_ref-pieces,0
    SD copgrey1b_ref-pieces,0
    SD copgrey1c_ref-pieces,0
    SD copgrey1d_ref-pieces,0
    SD 0

copblue1a_ref:
    SD COPBLUE1A-pieces,0
copblue1b_ref:
    SD COPBLUE1B-pieces,0
copblue1c_ref:
    SD COPBLUE1C-pieces,0
copflesh1a_ref:
    SD COPFLESH1A-pieces,0
copflesh1b_ref:
    SD COPFLESH1B-pieces,0
copflesh1c_ref:
    SD COPFLESH1C-pieces,0
copflesh1d_ref:
    SD COPFLESH1D-pieces,0
copgrey1a_ref:
    SD COPGREY1A-pieces,0
copgrey1b_ref:
    SD COPGREY1B-pieces,0
copgrey1c_ref:
    SD COPGREY1C-pieces,0
copgrey1d_ref:
    SD COPGREY1D-pieces,0

COPBLUE1A:
    SD COPBLUE1A_SUB-pieces,0
COPBLUE1A_SUB:
    SD COPBLUE1A_IMG-pieces
    SW 96, 72, 48, -66
    SD _VCOPBLU_P-pieces
COPBLUE1B:
    SD COPBLUE1B_SUB-pieces,0
COPBLUE1B_SUB:
    SD COPBLUE1B_IMG-pieces
    SW 10, 9, 42, -150
    SD _VCOPBLU_P-pieces
COPBLUE1C:
    SD COPBLUE1C_SUB-pieces,0
COPBLUE1C_SUB:
    SD COPBLUE1C_IMG-pieces
    SW 20, 14, 69, -171
    SD _VCOPBLU_P-pieces
COPFLESH1A:
    SD COPFLESH1A_SUB-pieces,0
COPFLESH1A_SUB:
    SD COPFLESH1A_IMG-pieces
    SW 44, 39, -1, -31
    SD _VCOPSKN_P-pieces
COPFLESH1B:
    SD COPFLESH1B_SUB-pieces,0
    SD _VCOPSKN_P-pieces
COPFLESH1B_SUB:
    SD COPFLESH1B_IMG-pieces
    SW 55, 35, 69, -97
    SD _VCOPSKN_P-pieces
COPFLESH1C:
    SD COPFLESH1C_SUB-pieces,0
COPFLESH1C_SUB:
    SD COPFLESH1C_IMG-pieces
    SW 11, 16, 10, -127
    SD _VCOPSKN_P-pieces
COPFLESH1D:
    SD COPFLESH1D_SUB-pieces,0
COPFLESH1D_SUB:
    SD COPFLESH1D_IMG-pieces
    SW 40, 60, -34, -111
    SD _VCOPSKN_P-pieces
COPGREY1A:
    SD COPGREY1A_SUB-pieces,0
COPGREY1A_SUB:
    SD COPGREY1A_IMG-pieces
    SW 50, 33, 4, -13
    SD _VCOPGRY_P-pieces
COPGREY1B:
    SD COPGREY1B_SUB-pieces,0
COPGREY1B_SUB:
    SD COPGREY1B_IMG-pieces
    SW 77, 134, 75, -50
    SD _VCOPGRY_P-pieces
COPGREY1C:
    SD COPGREY1C_SUB-pieces,0
COPGREY1C_SUB:
    SD COPGREY1C_IMG-pieces
    SW 21, 31, -53, -139
    SD _VCOPGRY_P-pieces
COPGREY1D:
    SD COPGREY1D_SUB-pieces,0
COPGREY1D_SUB:
    SD COPGREY1D_IMG-pieces
    SW 46, 133, -1, -51
    SD _VCOPGRY_P-pieces

    ALIGN 4
    include VSSWAT.PAL
    
    ALIGN 4
    include VSSWAT.IMG

END_CHAR

