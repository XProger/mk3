    include overlay.i

BEGIN_CHAR

pieces:
    DW  05cH,035H+14,0128H,035H+14
    DD klflesh1a_ref-pieces,0
    DD klflesh1b_ref-pieces,0
    DD klflesh1c_ref-pieces,0
    DD klflesh1d_ref-pieces,0
    DD klflesh1e_ref-pieces,0
    DD klgrey1a_ref-pieces,0
    DD klgrey1b_ref-pieces,0
    DD klgrey1c_ref-pieces,0
    DD klgrey1d_ref-pieces,0
    DD klgrey1e_ref-pieces,0
    DD klgrey1f_ref-pieces,0
    DD klgrey1g_ref-pieces,0
    DD klpants1a_ref-pieces,_VKLBLU_P-pieces
    DD klpants1b_ref-pieces,_VKLBLU_P-pieces
    DD 0

klflesh1a_ref:
    DD  KLFLESH1A-pieces,0

klflesh1b_ref:
    DD  KLFLESH1B-pieces,0

klflesh1c_ref:
    DD  KLFLESH1C-pieces,0

klflesh1d_ref:
    DD  KLFLESH1D-pieces,0

klflesh1e_ref:
    DD  KLFLESH1E-pieces,0

klgrey1a_ref:
    DD  KLGREY1A-pieces,0

klgrey1b_ref:
    DD  KLGREY1B-pieces,0

klgrey1c_ref:
    DD  KLGREY1C-pieces,0

klgrey1d_ref:
    DD  KLGREY1D-pieces,0

klgrey1e_ref:
    DD  KLGREY1E-pieces,0

klgrey1f_ref:
    DD  KLGREY1F-pieces,0

klgrey1g_ref:
    DD  KLGREY1G-pieces,0

klpants1a_ref:
    DD  KLPANTS1A-pieces,0

klpants1b_ref:
    DD  KLPANTS1B-pieces,0


KLFLESH1A:
    DD  KLFLESH1A_SUB-pieces,0
KLFLESH1A_SUB:
    DD KLFLESH1A_IMG-pieces
    DW 66, 46, 84, -26
    DD _VKLSKIN_P-pieces
KLFLESH1B:
    DD  KLFLESH1B_SUB-pieces,0
KLFLESH1B_SUB:
    DD KLFLESH1B_IMG-pieces
    DW 10, 87, 42, -72
    DD _VKLSKIN_P-pieces
KLFLESH1C:
    DD  KLFLESH1C_SUB-pieces,0
KLFLESH1C_SUB:
    DD KLFLESH1C_IMG-pieces
    DW 51, 134, 31, -25
    DD _VKLSKIN_P-pieces
KLFLESH1D:
    DD  KLFLESH1D_SUB-pieces,0
KLFLESH1D_SUB:
    DD KLFLESH1D_IMG-pieces
    DW 39, 116, -19, -25
    DD _VKLSKIN_P-pieces
KLFLESH1E:
    DD  KLFLESH1E_SUB-pieces,0
KLFLESH1E_SUB:
    DD KLFLESH1E_IMG-pieces
    DW 33, 70, -58, -72
    DD _VKLSKIN_P-pieces
KLGREY1A:
    DD  KLGREY1A_SUB-pieces,0
KLGREY1A_SUB:
    DD KLGREY1A_IMG-pieces
    DW 26, 20, 70, -27
    DD _VKLGRAY_P-pieces
KLGREY1B:
    DD  KLGREY1B_SUB-pieces,0
KLGREY1B_SUB:
    DD KLGREY1B_IMG-pieces
    DW 47, 137, 42, -6
    DD _VKLGRAY_P-pieces
KLGREY1C:
    DD  KLGREY1C_SUB-pieces,0
KLGREY1C_SUB:
    DD KLGREY1C_IMG-pieces
    DW 22, 34, -61, -94
    DD _VKLGRAY_P-pieces
KLGREY1D:
    DD  KLGREY1D_SUB-pieces,0
KLGREY1D_SUB:
    DD KLGREY1D_IMG-pieces
    DW 27, 31, 0, -151
    DD _VKLGRAY_P-pieces
KLGREY1E:
    DD  KLGREY1E_SUB-pieces,0
KLGREY1E_SUB:
    DD KLGREY1E_IMG-pieces
    DW 59, 83, -4, -1
    DD _VKLGRAY_P-pieces
KLGREY1F:
    DD  KLGREY1F_SUB-pieces,0
KLGREY1F_SUB:
    DD KLGREY1F_IMG-pieces
    DW 18, 28, -4, -114
    DD _VKLGRAY_P-pieces
KLGREY1G:
    DD  KLGREY1G_SUB-pieces,0
KLGREY1G_SUB:
    DD KLGREY1G_IMG-pieces
    DW 46, 40, 51, -143
    DD _VKLGRAY_P-pieces
KLPANTS1A:
    DD  KLPANTS1A_SUB-pieces,0
KLPANTS1A_SUB:
    DD KLPANTS1A_IMG-pieces
    DW 9, 18, 37, -165
    DD _VKLTAN_P-pieces
KLPANTS1B:
    DD  KLPANTS1B_SUB-pieces,0
KLPANTS1B_SUB:
    DD KLPANTS1B_IMG-pieces
    DW 32, 25, 6, -158
    DD _VKLTAN_P-pieces

    ALIGN 4
    include VSLAO.PAL
    
    ALIGN 4
    include VSLAO.IMG

END_CHAR
