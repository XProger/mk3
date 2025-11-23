    include overlay.i

BEGIN_CHAR

pieces:
    SW 063H,020H+32,0125H,020H+32
    SD jxflesh1a_ref-pieces,0
    SD jxpurp1a_ref-pieces,_VJXGRN_P-pieces
    SD jxpurp1b_ref-pieces,_VJXGRN_P-pieces
    SD jxgry1a_ref-pieces,0
    SD jxgry1b_ref-pieces,0
    SD jxgry1c_ref-pieces,0
    SD 0

jxflesh1a_ref:
    SD JXFLESH1A-pieces,0
jxpurp1a_ref:
    SD JXPURP1A-pieces,0
jxpurp1b_ref:
    SD JXPURP1B-pieces,0
jxgry1a_ref:
    SD JXGRY1A-pieces,0
jxgry1b_ref:
    SD JXGRY1B-pieces,0
jxgry1c_ref:
    SD JXGRY1C-pieces,0

JXFLESH1A:
    SD JXFLESH1A_SUB-pieces,0
JXFLESH1A_SUB:
    SD JXFLESH1A_IMG-pieces
    SW 88, 158, 44, -13
    SD _VJXFLSH_P-pieces
JXPURP1A:
    SD JXPURP1A_SUB-pieces,0
JXPURP1A_SUB:
    SD JXPURP1A_IMG-pieces
    SW 27, 15, 57, -168
    SD _VJXPURP_P-pieces
JXPURP1B:
    SD JXPURP1B_SUB-pieces,0
JXPURP1B_SUB:
    SD JXPURP1B_IMG-pieces
    SW 6, 6, -16, -178
    SD _VJXPURP_P-pieces
JXGRY1A:
    SD JXGRY1A_SUB-pieces,0
JXGRY1A_SUB:
    SD JXGRY1A_IMG-pieces
    SW 77, 96, 84, -50
    SD _VJXGRY_P-pieces
JXGRY1B:
    SD JXGRY1B_SUB-pieces,0
JXGRY1B_SUB:
    SD JXGRY1B_IMG-pieces
    SW 72, 31, 50, -153
    SD _VJXGRY_P-pieces
JXGRY1C:
    SD JXGRY1C_SUB-pieces,0
JXGRY1C_SUB:
    SD JXGRY1C_IMG-pieces
    SW 34, 106, -32, -77
    SD _VJXGRY_P-pieces

    ALIGN 4
    include VSJAX.PAL
    
    ALIGN 4
    include VSJAX.IMG

END_CHAR
