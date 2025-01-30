    include overlay.i

BEGIN_CHAR

pieces:
    DW  05cH,035H+01eH,0128H,035H+01eH
    DD rb1gold1a_ref-pieces,_VRBDYEL_P-pieces
    DD rb1gold1b_ref-pieces,_VRBDYEL_P-pieces
    DD rb1gold1c_ref-pieces,_VRBDYEL_P-pieces
    DD rb1gold1d_ref-pieces,_VRBDYEL_P-pieces
    DD rb1gold1e_ref-pieces,_VRBDYEL_P-pieces
    DD rb1grey1a_ref-pieces,0
    DD rb1grey1b_ref-pieces,0
    DD rb1grey1c_ref-pieces,0
    DD rb1grey1d_ref-pieces,0
    DD rb1grey1e_ref-pieces,0
    DD rb1grey1f_ref-pieces,0
    DD rb1grey1g_ref-pieces,0
    DD 0

rb1gold1a_ref:
    DD  RB1GOLD1A-pieces,0
rb1gold1b_ref:
    DD  RB1GOLD1B-pieces,0
rb1gold1c_ref:
    DD  RB1GOLD1C-pieces,0
rb1gold1d_ref:
    DD  RB1GOLD1D-pieces,0
rb1gold1e_ref:
    DD  RB1GOLD1E-pieces,0

rb1grey1a_ref:
    DD  RB1GREY1A-pieces,0
rb1grey1b_ref:
    DD  RB1GREY1B-pieces,0
rb1grey1c_ref:
    DD  RB1GREY1C-pieces,0
rb1grey1d_ref:
    DD  RB1GREY1D-pieces,0
rb1grey1e_ref:
    DD  RB1GREY1E-pieces,0
rb1grey1f_ref:
    DD  RB1GREY1F-pieces,0
rb1grey1g_ref:
    DD  RB1GREY1G-pieces,0

RB1GREY1A:
    DD  RB1GREY1A_SUB-pieces,0
RB1GREY1A_SUB:
    DD RB1GREY1A_IMG-pieces
    DW 54, 43, 56, -1
    DD _VRB1GRY_P-pieces
RB1GREY1B:
    DD  RB1GREY1B_SUB-pieces,0
RB1GREY1B_SUB:
    DD RB1GREY1B_IMG-pieces
    DW 22, 27, 66, -47
    DD _VRB1GRY_P-pieces
RB1GREY1C:
    DD  RB1GREY1C_SUB-pieces,0
RB1GREY1C_SUB:
    DD RB1GREY1C_IMG-pieces
    DW 54, 125, 59, -44
    DD _VRB1GRY_P-pieces
RB1GREY1D:
    DD  RB1GREY1D_SUB-pieces,0
RB1GREY1D_SUB:
    DD RB1GREY1D_IMG-pieces
    DW 23, 27, 5, -142
    DD _VRB1GRY_P-pieces
RB1GREY1E:
    DD  RB1GREY1E_SUB-pieces,0
RB1GREY1E_SUB:
    DD RB1GREY1E_IMG-pieces
    DW 54, 82, -4, -1
    DD _VRB1GRY_P-pieces
RB1GREY1F:
    DD  RB1GREY1F_SUB-pieces,0
RB1GREY1F_SUB:
    DD RB1GREY1F_IMG-pieces
    DW 25, 41, -22, -87
    DD _VRB1GRY_P-pieces
RB1GREY1G:
    DD  RB1GREY1G_SUB-pieces,0
RB1GREY1G_SUB:
    DD RB1GREY1G_IMG-pieces
    DW 67, 65, -29, -88
    DD _VRB1GRY_P-pieces
RB1GOLD1A:
    DD  RB1GOLD1A_SUB-pieces,0
RB1GOLD1A_SUB:
    DD RB1GOLD1A_IMG-pieces
    DW 29, 48, 78, -25
    DD _VRB1YEL_P-pieces
RB1GOLD1B:
    DD  RB1GOLD1B_SUB-pieces,0
RB1GOLD1B_SUB:
    DD RB1GOLD1B_IMG-pieces
    DW 27, 33, 50, -42
    DD _VRB1YEL_P-pieces
RB1GOLD1C:
    DD  RB1GOLD1C_SUB-pieces,0
RB1GOLD1C_SUB:
    DD RB1GOLD1C_IMG-pieces
    DW 62, 16, 45, -153
    DD _VRB1YEL_P-pieces
RB1GOLD1D:
    DD  RB1GOLD1D_SUB-pieces,0
RB1GOLD1D_SUB:
    DD RB1GOLD1D_IMG-pieces
    DW 66, 111, 38, -36
    DD _VRB1YEL_P-pieces
RB1GOLD1E:
    DD  RB1GOLD1E_SUB-pieces,0
RB1GOLD1E_SUB:
    DD RB1GOLD1E_IMG-pieces
    DW 46, 139, -27, -23
    DD _VRB1YEL_P-pieces

    ALIGN 4
    include VSROBO2.PAL
    
    ALIGN 4
    include VSROBO2.IMG

END_CHAR
