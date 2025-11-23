    include overlay.i

BEGIN_CHAR

pieces:
    SW 05cH,035H+01eH,0128H,035H+01eH
    SD sm1gold1a_ref-pieces,_VSMOK2_P-pieces
    SD sm1gold1b_ref-pieces,_VSMOK2_P-pieces
    SD sm1gold1c_ref-pieces,_VSMOK2_P-pieces
    SD sm1gold1d_ref-pieces,_VSMOK2_P-pieces
    SD sm1gold1e_ref-pieces,_VSMOK2_P-pieces
    SD rb3grey1a_ref-pieces,0
    SD rb3grey1b_ref-pieces,0
    SD rb3grey1c_ref-pieces,0
    SD rb3grey1d_ref-pieces,0
    SD rb3grey1e_ref-pieces,0
    SD rb3grey1f_ref-pieces,0
    SD rb3grey1g_ref-pieces,0
    SD 0

sm1gold1a_ref:
    SD SM1GOLD1A-pieces,0
sm1gold1b_ref:
    SD SM1GOLD1B-pieces,0
sm1gold1c_ref:
    SD SM1GOLD1C-pieces,0
sm1gold1d_ref:
    SD SM1GOLD1D-pieces,0
sm1gold1e_ref:
    SD SM1GOLD1E-pieces,0
rb3grey1a_ref:
    SD RB3GREY1A-pieces,0
rb3grey1b_ref:
    SD RB3GREY1B-pieces,0
rb3grey1c_ref:
    SD RB3GREY1C-pieces,0
rb3grey1d_ref:
    SD RB3GREY1D-pieces,0
rb3grey1e_ref:
    SD RB3GREY1E-pieces,0
rb3grey1f_ref:
    SD RB3GREY1F-pieces,0
rb3grey1g_ref:
    SD RB3GREY1G-pieces,0

SM1GOLD1A:
    SD SM1GOLD1A_SUB-pieces,0
SM1GOLD1A_SUB:
    SD RB3GOLD1A_IMG-pieces
    SW 29, 48, 78, -25
    SD _VSMOK1_P-pieces
SM1GOLD1B:
    SD SM1GOLD1B_SUB-pieces,0
SM1GOLD1B_SUB:
    SD RB3GOLD1B_IMG-pieces
    SW 27, 33, 50, -42
    SD _VSMOK1_P-pieces
SM1GOLD1C:
    SD SM1GOLD1C_SUB-pieces,0
SM1GOLD1C_SUB:
    SD RB3GOLD1C_IMG-pieces
    SW 62, 16, 45, -153
    SD _VSMOK1_P-pieces
SM1GOLD1D:
    SD SM1GOLD1D_SUB-pieces,0
SM1GOLD1D_SUB:
    SD RB3GOLD1D_IMG-pieces
    SW 66, 111, 38, -36
    SD _VSMOK1_P-pieces
SM1GOLD1E:
    SD SM1GOLD1E_SUB-pieces,0
SM1GOLD1E_SUB:
    SD RB3GOLD1E_IMG-pieces
    SW 46, 139, -27, -23
    SD _VSMOK1_P-pieces

RB3GREY1A:
    SD RB3GREY1A_SUB-pieces,0
RB3GREY1A_SUB:
    SD RB3GREY1A_IMG-pieces
    SW 54, 43, 56, -1
    SD _VRB1GRY_P-pieces
RB3GREY1B:
    SD RB3GREY1B_SUB-pieces,0
RB3GREY1B_SUB:
    SD RB3GREY1B_IMG-pieces
    SW 22, 27, 66, -47
    SD _VRB1GRY_P-pieces
RB3GREY1C:
    SD RB3GREY1C_SUB-pieces,0
RB3GREY1C_SUB:
    SD RB3GREY1C_IMG-pieces
    SW 54, 125, 59, -44
    SD _VRB1GRY_P-pieces
RB3GREY1D:
    SD RB3GREY1D_SUB-pieces,0
RB3GREY1D_SUB:
    SD RB3GREY1D_IMG-pieces
    SW 23, 27, 5, -142
    SD _VRB1GRY_P-pieces
RB3GREY1E:
    SD RB3GREY1E_SUB-pieces,0
RB3GREY1E_SUB:
    SD RB3GREY1E_IMG-pieces
    SW 54, 82, -4, -1
    SD _VRB1GRY_P-pieces
RB3GREY1F:
    SD RB3GREY1F_SUB-pieces,0
RB3GREY1F_SUB:
    SD RB3GREY1F_IMG-pieces
    SW 25, 41, -22, -87
    SD _VRB1GRY_P-pieces
RB3GREY1G:
    SD RB3GREY1G_SUB-pieces,0
RB3GREY1G_SUB:
    SD RB3GREY1G_IMG-pieces
    SW 67, 65, -29, -88
    SD _VRB1GRY_P-pieces

    ALIGN 4
    include VSROBO3.PAL
    
    ALIGN 4
    include VSROBO3.IMG

END_CHAR

