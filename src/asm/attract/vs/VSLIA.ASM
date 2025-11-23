    include overlay.i

BEGIN_CHAR

pieces:
    SW 05dH,035H+26,012aH,035H+26
    SD liaflesh1a_ref-pieces,0
    SD liaflesh1b_ref-pieces,0
    SD liaflesh1c_ref-pieces,0
    SD liaflesh1d_ref-pieces,0
    SD liaflesh1e_ref-pieces,0
    SD liagrey1a_ref-pieces,0
    SD liagrey1b_ref-pieces,0
    SD liagrey1c_ref-pieces,0
    SD liapurp1a_ref-pieces,_VLIABLU_P-pieces
    SD liapurp1b_ref-pieces,_VLIABLU_P-pieces
    SD 0

liaflesh1a_ref:
    SD LIAFLESH1A-pieces,0
liaflesh1b_ref:
    SD LIAFLESH1B-pieces,0
liaflesh1c_ref:
    SD LIAFLESH1C-pieces,0
liaflesh1d_ref:
    SD LIAFLESH1D-pieces,0
liaflesh1e_ref:
    SD LIAFLESH1E-pieces,0
liagrey1a_ref:
    SD LIAGREY1A-pieces,0
liagrey1b_ref:
    SD LIAGREY1B-pieces,0
liagrey1c_ref:
    SD LIAGREY1C-pieces,0
liapurp1a_ref:
    SD LIAPURP1A-pieces,0
liapurp1b_ref:
    SD LIAPURP1B-pieces,0

LIAFLESH1A:
    SD LIAFLESH1A_SUB-pieces,0
LIAFLESH1A_SUB:
    SD LIAFLESH1A_IMG-pieces
    SW 33, 53, 67, -79
    SD _VLIASKN_P-pieces
LIAFLESH1B:
    SD LIAFLESH1B_SUB-pieces,0
LIAFLESH1B_SUB:
    SD LIAFLESH1B_IMG-pieces
    SW 25, 72, 34, -61
    SD _VLIASKN_P-pieces
LIAFLESH1C:
    SD LIAFLESH1C_SUB-pieces,0
LIAFLESH1C_SUB:
    SD LIAFLESH1C_IMG-pieces
    SW 26, 26, -60, -55
    SD _VLIASKN_P-pieces
LIAFLESH1D:
    SD LIAFLESH1D_SUB-pieces,0
LIAFLESH1D_SUB:
    SD LIAFLESH1D_IMG-pieces
    SW 35, 51, -27, -81
    SD _VLIASKN_P-pieces
LIAFLESH1E:
    SD LIAFLESH1E_SUB-pieces,0
LIAFLESH1E_SUB:
    SD LIAFLESH1E_IMG-pieces
    SW 35, 115, 10, -36
    SD _VLIASKN_P-pieces
LIAGREY1A:
    SD LIAGREY1A_SUB-pieces,0
LIAGREY1A_SUB:
    SD LIAGREY1A_IMG-pieces
    SW 66, 166, 59, -8
    SD _VLIAGRY_P-pieces
LIAGREY1B:
    SD LIAGREY1B_SUB-pieces,0
LIAGREY1B_SUB:
    SD LIAGREY1B_IMG-pieces
    SW 25, 39, -49, -75
    SD _VLIAGRY_P-pieces
LIAGREY1C:
    SD LIAGREY1C_SUB-pieces,0
LIAGREY1C_SUB:
    SD LIAGREY1C_IMG-pieces
    SW 26, 166, -5, -8
    SD _VLIAGRY_P-pieces
LIAPURP1A:
    SD LIAPURP1A_SUB-pieces,0
LIAPURP1A_SUB:
    SD LIAPURP1A_IMG-pieces
    SW 15, 42, 38, -95
    SD _VLIAPRP_P-pieces
LIAPURP1B:
    SD LIAPURP1B_SUB-pieces,0
LIAPURP1B_SUB:
    SD LIAPURP1B_IMG-pieces
    SW 33, 77, 7, -97
    SD _VLIAPRP_P-pieces

    ALIGN 4
    include VSLIA.PAL
    
    ALIGN 4
    include VSLIA.IMG

END_CHAR

