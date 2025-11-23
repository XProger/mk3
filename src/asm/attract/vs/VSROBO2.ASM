    include overlay.i

BEGIN_CHAR

pieces:
    SW 05cH,035H+01eH,0128H,035H+01eH
    SD rb1gold1a_ref-pieces,_VRBDYEL_P-pieces
    SD rb1gold1b_ref-pieces,_VRBDYEL_P-pieces
    SD rb1gold1c_ref-pieces,_VRBDYEL_P-pieces
    SD rb1gold1d_ref-pieces,_VRBDYEL_P-pieces
    SD rb1gold1e_ref-pieces,_VRBDYEL_P-pieces
    SD rb1grey1a_ref-pieces,0
    SD rb1grey1b_ref-pieces,0
    SD rb1grey1c_ref-pieces,0
    SD rb1grey1d_ref-pieces,0
    SD rb1grey1e_ref-pieces,0
    SD rb1grey1f_ref-pieces,0
    SD rb1grey1g_ref-pieces,0
    SD 0

rb1gold1a_ref:
    SD RB1GOLD1A-pieces,0
rb1gold1b_ref:
    SD RB1GOLD1B-pieces,0
rb1gold1c_ref:
    SD RB1GOLD1C-pieces,0
rb1gold1d_ref:
    SD RB1GOLD1D-pieces,0
rb1gold1e_ref:
    SD RB1GOLD1E-pieces,0

rb1grey1a_ref:
    SD RB1GREY1A-pieces,0
rb1grey1b_ref:
    SD RB1GREY1B-pieces,0
rb1grey1c_ref:
    SD RB1GREY1C-pieces,0
rb1grey1d_ref:
    SD RB1GREY1D-pieces,0
rb1grey1e_ref:
    SD RB1GREY1E-pieces,0
rb1grey1f_ref:
    SD RB1GREY1F-pieces,0
rb1grey1g_ref:
    SD RB1GREY1G-pieces,0

RB1GREY1A:
    SD RB1GREY1A_SUB-pieces,0
RB1GREY1A_SUB:
    SD RB1GREY1A_IMG-pieces
    SW 54, 43, 56, -1
    SD _VRB1GRY_P-pieces
RB1GREY1B:
    SD RB1GREY1B_SUB-pieces,0
RB1GREY1B_SUB:
    SD RB1GREY1B_IMG-pieces
    SW 22, 27, 66, -47
    SD _VRB1GRY_P-pieces
RB1GREY1C:
    SD RB1GREY1C_SUB-pieces,0
RB1GREY1C_SUB:
    SD RB1GREY1C_IMG-pieces
    SW 54, 125, 59, -44
    SD _VRB1GRY_P-pieces
RB1GREY1D:
    SD RB1GREY1D_SUB-pieces,0
RB1GREY1D_SUB:
    SD RB1GREY1D_IMG-pieces
    SW 23, 27, 5, -142
    SD _VRB1GRY_P-pieces
RB1GREY1E:
    SD RB1GREY1E_SUB-pieces,0
RB1GREY1E_SUB:
    SD RB1GREY1E_IMG-pieces
    SW 54, 82, -4, -1
    SD _VRB1GRY_P-pieces
RB1GREY1F:
    SD RB1GREY1F_SUB-pieces,0
RB1GREY1F_SUB:
    SD RB1GREY1F_IMG-pieces
    SW 25, 41, -22, -87
    SD _VRB1GRY_P-pieces
RB1GREY1G:
    SD RB1GREY1G_SUB-pieces,0
RB1GREY1G_SUB:
    SD RB1GREY1G_IMG-pieces
    SW 67, 65, -29, -88
    SD _VRB1GRY_P-pieces
RB1GOLD1A:
    SD RB1GOLD1A_SUB-pieces,0
RB1GOLD1A_SUB:
    SD RB1GOLD1A_IMG-pieces
    SW 29, 48, 78, -25
    SD _VRB1YEL_P-pieces
RB1GOLD1B:
    SD RB1GOLD1B_SUB-pieces,0
RB1GOLD1B_SUB:
    SD RB1GOLD1B_IMG-pieces
    SW 27, 33, 50, -42
    SD _VRB1YEL_P-pieces
RB1GOLD1C:
    SD RB1GOLD1C_SUB-pieces,0
RB1GOLD1C_SUB:
    SD RB1GOLD1C_IMG-pieces
    SW 62, 16, 45, -153
    SD _VRB1YEL_P-pieces
RB1GOLD1D:
    SD RB1GOLD1D_SUB-pieces,0
RB1GOLD1D_SUB:
    SD RB1GOLD1D_IMG-pieces
    SW 66, 111, 38, -36
    SD _VRB1YEL_P-pieces
RB1GOLD1E:
    SD RB1GOLD1E_SUB-pieces,0
RB1GOLD1E_SUB:
    SD RB1GOLD1E_IMG-pieces
    SW 46, 139, -27, -23
    SD _VRB1YEL_P-pieces

    ALIGN 4
    include VSROBO2.PAL
    
    ALIGN 4
    include VSROBO2.IMG

END_CHAR
