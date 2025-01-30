    include overlay.i

BEGIN_CHAR

pieces:
    DW  055H,035H+01eH,0130H,035H+01eH
    DD rb2grey1a_ref-pieces,0
    DD rb2grey1b_ref-pieces,0
    DD rb2grey1c_ref-pieces,0
    DD rb2grey1d_ref-pieces,0
    DD rb2grey1e_ref-pieces,0
    DD rb2grey1f_ref-pieces,0
    DD rb2red1a_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1b_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1c_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1d_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1e_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1f_ref-pieces,_VRBDRED_P-pieces
    DD rb2red1g_ref-pieces,_VRBDRED_P-pieces
    DD 0

rb2grey1a_ref:
    DD  RB2GREY1A-pieces,0
rb2grey1b_ref:
    DD  RB2GREY1B-pieces,0
rb2grey1c_ref:
    DD  RB2GREY1C-pieces,0
rb2grey1d_ref:
    DD  RB2GREY1D-pieces,0
rb2grey1e_ref:
    DD  RB2GREY1E-pieces,0
rb2grey1f_ref:
    DD  RB2GREY1F-pieces,0
rb2red1a_ref:
    DD  RB2RED1A-pieces,0
rb2red1b_ref:
    DD  RB2RED1B-pieces,0
rb2red1c_ref:
    DD  RB2RED1C-pieces,0
rb2red1d_ref:
    DD  RB2RED1D-pieces,0
rb2red1e_ref:
    DD  RB2RED1E-pieces,0
rb2red1f_ref:
    DD  RB2RED1F-pieces,0
rb2red1g_ref:
    DD  RB2RED1G-pieces,0

RB2GREY1A:
    DD  RB2GREY1A_SUB-pieces,0
RB2GREY1A_SUB:
    DD RB2GREY1A_IMG-pieces
    DW 37, 43, 4, -133
    DD _VRB2GRY_P-pieces
RB2GREY1B:
    DD  RB2GREY1B_SUB-pieces,0
RB2GREY1B_SUB:
    DD RB2GREY1B_IMG-pieces
    DW 50, 66, 59, -50
    DD _VRB2GRY_P-pieces
RB2GREY1C:
    DD  RB2GREY1C_SUB-pieces,0
RB2GREY1C_SUB:
    DD RB2GREY1C_IMG-pieces
    DW 50, 60, 54, -116
    DD _VRB2GRY_P-pieces
RB2GREY1D:
    DD  RB2GREY1D_SUB-pieces,0
RB2GREY1D_SUB:
    DD RB2GREY1D_IMG-pieces
    DW 22, 52, -56, -70
    DD _VRB2GRY_P-pieces
RB2GREY1E:
    DD  RB2GREY1E_SUB-pieces,0
RB2GREY1E_SUB:
    DD RB2GREY1E_IMG-pieces
    DW 38, 51, -16, -84
    DD _VRB2GRY_P-pieces
RB2GREY1F:
    DD  RB2GREY1F_SUB-pieces,0
RB2GREY1F_SUB:
    DD RB2GREY1F_IMG-pieces
    DW 51, 82, 9, -7
    DD _VRB2GRY_P-pieces
RB2RED1A:
    DD  RB2RED1A_SUB-pieces,0
RB2RED1A_SUB:
    DD RB2RED1A_IMG-pieces
    DW 54, 36, 82, -38
    DD _VRB2RED_P-pieces
RB2RED1B:
    DD  RB2RED1B_SUB-pieces,0
RB2RED1B_SUB:
    DD RB2RED1B_IMG-pieces
    DW 12, 13, 42, -156
    DD _VRB2RED_P-pieces
RB2RED1C:
    DD  RB2RED1C_SUB-pieces,0
RB2RED1C_SUB:
    DD RB2RED1C_IMG-pieces
    DW 50, 101, 40, -41
    DD _VRB2RED_P-pieces
RB2RED1D:
    DD  RB2RED1D_SUB-pieces,0
RB2RED1D_SUB:
    DD RB2RED1D_IMG-pieces
    DW 10, 5, -9, -151
    DD _VRB2RED_P-pieces
RB2RED1E:
    DD  RB2RED1E_SUB-pieces,0
RB2RED1E_SUB:
    DD RB2RED1E_IMG-pieces
    DW 24, 21, 21, -155
    DD _VRB2RED_P-pieces
RB2RED1F:
    DD  RB2RED1F_SUB-pieces,0
RB2RED1F_SUB:
    DD RB2RED1F_IMG-pieces
    DW 19, 111, -9, -25
    DD _VRB2RED_P-pieces
RB2RED1G:
    DD  RB2RED1G_SUB-pieces,0
RB2RED1G_SUB:
    DD RB2RED1G_IMG-pieces
    DW 46, 103, -28, -42
    DD _VRB2RED_P-pieces

    ALIGN 4
    include VSROBO1.PAL
    
    ALIGN 4
    include VSROBO1.IMG

END_CHAR


