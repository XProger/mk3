    include overlay.i

BEGIN_CHAR

pieces:
    DW  063H,020H+32,0125H,020H+32
    DD jxflesh1a_ref-pieces,0
    DD jxpurp1a_ref-pieces,_VJXGRN_P-pieces
    DD jxpurp1b_ref-pieces,_VJXGRN_P-pieces
    DD jxgry1a_ref-pieces,0
    DD jxgry1b_ref-pieces,0
    DD jxgry1c_ref-pieces,0
    DD 0

jxflesh1a_ref:
    DD  JXFLESH1A-pieces,0
jxpurp1a_ref:
    DD  JXPURP1A-pieces,0
jxpurp1b_ref:
    DD  JXPURP1B-pieces,0
jxgry1a_ref:
    DD  JXGRY1A-pieces,0
jxgry1b_ref:
    DD  JXGRY1B-pieces,0
jxgry1c_ref:
    DD  JXGRY1C-pieces,0

JXFLESH1A:
    DD  JXFLESH1A_SUB-pieces,0
JXFLESH1A_SUB:
    DD JXFLESH1A_IMG-pieces
    DW 88, 158, 44, -13
    DD _VJXFLSH_P-pieces
JXPURP1A:
    DD  JXPURP1A_SUB-pieces,0
JXPURP1A_SUB:
    DD JXPURP1A_IMG-pieces
    DW 27, 15, 57, -168
    DD _VJXPURP_P-pieces
JXPURP1B:
    DD  JXPURP1B_SUB-pieces,0
JXPURP1B_SUB:
    DD JXPURP1B_IMG-pieces
    DW 6, 6, -16, -178
    DD _VJXPURP_P-pieces
JXGRY1A:
    DD  JXGRY1A_SUB-pieces,0
JXGRY1A_SUB:
    DD JXGRY1A_IMG-pieces
    DW 77, 96, 84, -50
    DD _VJXGRY_P-pieces
JXGRY1B:
    DD  JXGRY1B_SUB-pieces,0
JXGRY1B_SUB:
    DD JXGRY1B_IMG-pieces
    DW 72, 31, 50, -153
    DD _VJXGRY_P-pieces
JXGRY1C:
    DD  JXGRY1C_SUB-pieces,0
JXGRY1C_SUB:
    DD JXGRY1C_IMG-pieces
    DW 34, 106, -32, -77
    DD _VJXGRY_P-pieces

    ALIGN 4
    include VSJAX.PAL
    
    ALIGN 4
    include VSJAX.IMG

END_CHAR
