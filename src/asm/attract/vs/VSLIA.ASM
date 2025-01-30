    include overlay.i

BEGIN_CHAR

pieces:
    DW  05dH,035H+26,012aH,035H+26
    DD liaflesh1a_ref-pieces,0
    DD liaflesh1b_ref-pieces,0
    DD liaflesh1c_ref-pieces,0
    DD liaflesh1d_ref-pieces,0
    DD liaflesh1e_ref-pieces,0
    DD liagrey1a_ref-pieces,0
    DD liagrey1b_ref-pieces,0
    DD liagrey1c_ref-pieces,0
    DD liapurp1a_ref-pieces,_VLIABLU_P-pieces
    DD liapurp1b_ref-pieces,_VLIABLU_P-pieces
    DD 0

liaflesh1a_ref:
    DD  LIAFLESH1A-pieces,0
liaflesh1b_ref:
    DD  LIAFLESH1B-pieces,0
liaflesh1c_ref:
    DD  LIAFLESH1C-pieces,0
liaflesh1d_ref:
    DD  LIAFLESH1D-pieces,0
liaflesh1e_ref:
    DD  LIAFLESH1E-pieces,0
liagrey1a_ref:
    DD  LIAGREY1A-pieces,0
liagrey1b_ref:
    DD  LIAGREY1B-pieces,0
liagrey1c_ref:
    DD  LIAGREY1C-pieces,0
liapurp1a_ref:
    DD  LIAPURP1A-pieces,0
liapurp1b_ref:
    DD  LIAPURP1B-pieces,0

LIAFLESH1A:
    DD  LIAFLESH1A_SUB-pieces,0
LIAFLESH1A_SUB:
    DD LIAFLESH1A_IMG-pieces
    DW 33, 53, 67, -79
    DD   _VLIASKN_P-pieces
LIAFLESH1B:
    DD  LIAFLESH1B_SUB-pieces,0
LIAFLESH1B_SUB:
    DD LIAFLESH1B_IMG-pieces
    DW 25, 72, 34, -61
    DD   _VLIASKN_P-pieces
LIAFLESH1C:
    DD  LIAFLESH1C_SUB-pieces,0
LIAFLESH1C_SUB:
    DD LIAFLESH1C_IMG-pieces
    DW 26, 26, -60, -55
    DD   _VLIASKN_P-pieces
LIAFLESH1D:
    DD  LIAFLESH1D_SUB-pieces,0
LIAFLESH1D_SUB:
    DD LIAFLESH1D_IMG-pieces
    DW 35, 51, -27, -81
    DD   _VLIASKN_P-pieces
LIAFLESH1E:
    DD  LIAFLESH1E_SUB-pieces,0
LIAFLESH1E_SUB:
    DD LIAFLESH1E_IMG-pieces
    DW 35, 115, 10, -36
    DD   _VLIASKN_P-pieces
LIAGREY1A:
    DD  LIAGREY1A_SUB-pieces,0
LIAGREY1A_SUB:
    DD LIAGREY1A_IMG-pieces
    DW 66, 166, 59, -8
    DD   _VLIAGRY_P-pieces
LIAGREY1B:
    DD  LIAGREY1B_SUB-pieces,0
LIAGREY1B_SUB:
    DD LIAGREY1B_IMG-pieces
    DW 25, 39, -49, -75
    DD   _VLIAGRY_P-pieces
LIAGREY1C:
    DD  LIAGREY1C_SUB-pieces,0
LIAGREY1C_SUB:
    DD LIAGREY1C_IMG-pieces
    DW 26, 166, -5, -8
    DD   _VLIAGRY_P-pieces
LIAPURP1A:
    DD  LIAPURP1A_SUB-pieces,0
LIAPURP1A_SUB:
    DD LIAPURP1A_IMG-pieces
    DW 15, 42, 38, -95
    DD   _VLIAPRP_P-pieces
LIAPURP1B:
    DD  LIAPURP1B_SUB-pieces,0
LIAPURP1B_SUB:
    DD LIAPURP1B_IMG-pieces
    DW 33, 77, 7, -97
    DD   _VLIAPRP_P-pieces

    ALIGN 4
    include VSLIA.PAL
    
    ALIGN 4
    include VSLIA.IMG

END_CHAR

