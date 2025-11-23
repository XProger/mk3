    include overlay.i

BEGIN_CHAR

pieces:
    SW 055H,035H+01eH,0130H,035H+01eH
    SD rb2grey1a_ref-pieces,0
    SD rb2grey1b_ref-pieces,0
    SD rb2grey1c_ref-pieces,0
    SD rb2grey1d_ref-pieces,0
    SD rb2grey1e_ref-pieces,0
    SD rb2grey1f_ref-pieces,0
    SD rb2red1a_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1b_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1c_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1d_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1e_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1f_ref-pieces,_VRBDRED_P-pieces
    SD rb2red1g_ref-pieces,_VRBDRED_P-pieces
    SD 0

rb2grey1a_ref:
    SD RB2GREY1A-pieces,0
rb2grey1b_ref:
    SD RB2GREY1B-pieces,0
rb2grey1c_ref:
    SD RB2GREY1C-pieces,0
rb2grey1d_ref:
    SD RB2GREY1D-pieces,0
rb2grey1e_ref:
    SD RB2GREY1E-pieces,0
rb2grey1f_ref:
    SD RB2GREY1F-pieces,0
rb2red1a_ref:
    SD RB2RED1A-pieces,0
rb2red1b_ref:
    SD RB2RED1B-pieces,0
rb2red1c_ref:
    SD RB2RED1C-pieces,0
rb2red1d_ref:
    SD RB2RED1D-pieces,0
rb2red1e_ref:
    SD RB2RED1E-pieces,0
rb2red1f_ref:
    SD RB2RED1F-pieces,0
rb2red1g_ref:
    SD RB2RED1G-pieces,0

RB2GREY1A:
    SD RB2GREY1A_SUB-pieces,0
RB2GREY1A_SUB:
    SD RB2GREY1A_IMG-pieces
    SW 37, 43, 4, -133
    SD _VRB2GRY_P-pieces
RB2GREY1B:
    SD RB2GREY1B_SUB-pieces,0
RB2GREY1B_SUB:
    SD RB2GREY1B_IMG-pieces
    SW 50, 66, 59, -50
    SD _VRB2GRY_P-pieces
RB2GREY1C:
    SD RB2GREY1C_SUB-pieces,0
RB2GREY1C_SUB:
    SD RB2GREY1C_IMG-pieces
    SW 50, 60, 54, -116
    SD _VRB2GRY_P-pieces
RB2GREY1D:
    SD RB2GREY1D_SUB-pieces,0
RB2GREY1D_SUB:
    SD RB2GREY1D_IMG-pieces
    SW 22, 52, -56, -70
    SD _VRB2GRY_P-pieces
RB2GREY1E:
    SD RB2GREY1E_SUB-pieces,0
RB2GREY1E_SUB:
    SD RB2GREY1E_IMG-pieces
    SW 38, 51, -16, -84
    SD _VRB2GRY_P-pieces
RB2GREY1F:
    SD RB2GREY1F_SUB-pieces,0
RB2GREY1F_SUB:
    SD RB2GREY1F_IMG-pieces
    SW 51, 82, 9, -7
    SD _VRB2GRY_P-pieces
RB2RED1A:
    SD RB2RED1A_SUB-pieces,0
RB2RED1A_SUB:
    SD RB2RED1A_IMG-pieces
    SW 54, 36, 82, -38
    SD _VRB2RED_P-pieces
RB2RED1B:
    SD RB2RED1B_SUB-pieces,0
RB2RED1B_SUB:
    SD RB2RED1B_IMG-pieces
    SW 12, 13, 42, -156
    SD _VRB2RED_P-pieces
RB2RED1C:
    SD RB2RED1C_SUB-pieces,0
RB2RED1C_SUB:
    SD RB2RED1C_IMG-pieces
    SW 50, 101, 40, -41
    SD _VRB2RED_P-pieces
RB2RED1D:
    SD RB2RED1D_SUB-pieces,0
RB2RED1D_SUB:
    SD RB2RED1D_IMG-pieces
    SW 10, 5, -9, -151
    SD _VRB2RED_P-pieces
RB2RED1E:
    SD RB2RED1E_SUB-pieces,0
RB2RED1E_SUB:
    SD RB2RED1E_IMG-pieces
    SW 24, 21, 21, -155
    SD _VRB2RED_P-pieces
RB2RED1F:
    SD RB2RED1F_SUB-pieces,0
RB2RED1F_SUB:
    SD RB2RED1F_IMG-pieces
    SW 19, 111, -9, -25
    SD _VRB2RED_P-pieces
RB2RED1G:
    SD RB2RED1G_SUB-pieces,0
RB2RED1G_SUB:
    SD RB2RED1G_IMG-pieces
    SW 46, 103, -28, -42
    SD _VRB2RED_P-pieces

    ALIGN 4
    include VSROBO1.PAL
    
    ALIGN 4
    include VSROBO1.IMG

END_CHAR


