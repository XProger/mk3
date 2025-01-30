    include overlay.i

BEGIN_CHAR

pieces:
    DW  05cH,035H+01eH,0128H,035H+01eH
    DD sm1gold1a_ref-pieces,_VSMOK2_P-pieces
    DD sm1gold1b_ref-pieces,_VSMOK2_P-pieces
    DD sm1gold1c_ref-pieces,_VSMOK2_P-pieces
    DD sm1gold1d_ref-pieces,_VSMOK2_P-pieces
    DD sm1gold1e_ref-pieces,_VSMOK2_P-pieces
    DD rb3grey1a_ref-pieces,0
    DD rb3grey1b_ref-pieces,0
    DD rb3grey1c_ref-pieces,0
    DD rb3grey1d_ref-pieces,0
    DD rb3grey1e_ref-pieces,0
    DD rb3grey1f_ref-pieces,0
    DD rb3grey1g_ref-pieces,0
    DD 0

sm1gold1a_ref:
    DD  SM1GOLD1A-pieces,0
sm1gold1b_ref:
    DD  SM1GOLD1B-pieces,0
sm1gold1c_ref:
    DD  SM1GOLD1C-pieces,0
sm1gold1d_ref:
    DD  SM1GOLD1D-pieces,0
sm1gold1e_ref:
    DD  SM1GOLD1E-pieces,0
rb3grey1a_ref:
    DD  RB3GREY1A-pieces,0
rb3grey1b_ref:
    DD  RB3GREY1B-pieces,0
rb3grey1c_ref:
    DD  RB3GREY1C-pieces,0
rb3grey1d_ref:
    DD  RB3GREY1D-pieces,0
rb3grey1e_ref:
    DD  RB3GREY1E-pieces,0
rb3grey1f_ref:
    DD  RB3GREY1F-pieces,0
rb3grey1g_ref:
    DD  RB3GREY1G-pieces,0

SM1GOLD1A:
    DD  SM1GOLD1A_SUB-pieces,0
SM1GOLD1A_SUB:
    DD RB3GOLD1A_IMG-pieces
    DW 29, 48, 78, -25
    DD _VSMOK1_P-pieces
SM1GOLD1B:
    DD  SM1GOLD1B_SUB-pieces,0
SM1GOLD1B_SUB:
    DD RB3GOLD1B_IMG-pieces
    DW 27, 33, 50, -42
    DD _VSMOK1_P-pieces
SM1GOLD1C:
    DD  SM1GOLD1C_SUB-pieces,0
SM1GOLD1C_SUB:
    DD RB3GOLD1C_IMG-pieces
    DW 62, 16, 45, -153
    DD _VSMOK1_P-pieces
SM1GOLD1D:
    DD  SM1GOLD1D_SUB-pieces,0
SM1GOLD1D_SUB:
    DD RB3GOLD1D_IMG-pieces
    DW 66, 111, 38, -36
    DD _VSMOK1_P-pieces
SM1GOLD1E:
    DD  SM1GOLD1E_SUB-pieces,0
SM1GOLD1E_SUB:
    DD RB3GOLD1E_IMG-pieces
    DW 46, 139, -27, -23
    DD _VSMOK1_P-pieces

RB3GREY1A:
    DD  RB3GREY1A_SUB-pieces,0
RB3GREY1A_SUB:
    DD RB3GREY1A_IMG-pieces
    DW 54, 43, 56, -1
    DD _VRB1GRY_P-pieces
RB3GREY1B:
    DD  RB3GREY1B_SUB-pieces,0
RB3GREY1B_SUB:
    DD RB3GREY1B_IMG-pieces
    DW 22, 27, 66, -47
    DD _VRB1GRY_P-pieces
RB3GREY1C:
    DD  RB3GREY1C_SUB-pieces,0
RB3GREY1C_SUB:
    DD RB3GREY1C_IMG-pieces
    DW 54, 125, 59, -44
    DD _VRB1GRY_P-pieces
RB3GREY1D:
    DD  RB3GREY1D_SUB-pieces,0
RB3GREY1D_SUB:
    DD RB3GREY1D_IMG-pieces
    DW 23, 27, 5, -142
    DD _VRB1GRY_P-pieces
RB3GREY1E:
    DD  RB3GREY1E_SUB-pieces,0
RB3GREY1E_SUB:
    DD RB3GREY1E_IMG-pieces
    DW 54, 82, -4, -1
    DD _VRB1GRY_P-pieces
RB3GREY1F:
    DD  RB3GREY1F_SUB-pieces,0
RB3GREY1F_SUB:
    DD RB3GREY1F_IMG-pieces
    DW 25, 41, -22, -87
    DD _VRB1GRY_P-pieces
RB3GREY1G:
    DD  RB3GREY1G_SUB-pieces,0
RB3GREY1G_SUB:
    DD RB3GREY1G_IMG-pieces
    DW 67, 65, -29, -88
    DD _VRB1GRY_P-pieces

    ALIGN 4
    include VSROBO3.PAL
    
    ALIGN 4
    include VSROBO3.IMG

END_CHAR

