    include overlay.i

BEGIN_CHAR

pieces:
    SW 05cH,035H+14,0128H,035H+14
    SD klflesh1a_ref-pieces,0
    SD klflesh1b_ref-pieces,0
    SD klflesh1c_ref-pieces,0
    SD klflesh1d_ref-pieces,0
    SD klflesh1e_ref-pieces,0
    SD klgrey1a_ref-pieces,0
    SD klgrey1b_ref-pieces,0
    SD klgrey1c_ref-pieces,0
    SD klgrey1d_ref-pieces,0
    SD klgrey1e_ref-pieces,0
    SD klgrey1f_ref-pieces,0
    SD klgrey1g_ref-pieces,0
    SD klpants1a_ref-pieces,_VKLBLU_P-pieces
    SD klpants1b_ref-pieces,_VKLBLU_P-pieces
    SD 0

klflesh1a_ref:
    SD KLFLESH1A-pieces,0

klflesh1b_ref:
    SD KLFLESH1B-pieces,0

klflesh1c_ref:
    SD KLFLESH1C-pieces,0

klflesh1d_ref:
    SD KLFLESH1D-pieces,0

klflesh1e_ref:
    SD KLFLESH1E-pieces,0

klgrey1a_ref:
    SD KLGREY1A-pieces,0

klgrey1b_ref:
    SD KLGREY1B-pieces,0

klgrey1c_ref:
    SD KLGREY1C-pieces,0

klgrey1d_ref:
    SD KLGREY1D-pieces,0

klgrey1e_ref:
    SD KLGREY1E-pieces,0

klgrey1f_ref:
    SD KLGREY1F-pieces,0

klgrey1g_ref:
    SD KLGREY1G-pieces,0

klpants1a_ref:
    SD KLPANTS1A-pieces,0

klpants1b_ref:
    SD KLPANTS1B-pieces,0


KLFLESH1A:
    SD KLFLESH1A_SUB-pieces,0
KLFLESH1A_SUB:
    SD KLFLESH1A_IMG-pieces
    SW 66, 46, 84, -26
    SD _VKLSKIN_P-pieces
KLFLESH1B:
    SD KLFLESH1B_SUB-pieces,0
KLFLESH1B_SUB:
    SD KLFLESH1B_IMG-pieces
    SW 10, 87, 42, -72
    SD _VKLSKIN_P-pieces
KLFLESH1C:
    SD KLFLESH1C_SUB-pieces,0
KLFLESH1C_SUB:
    SD KLFLESH1C_IMG-pieces
    SW 51, 134, 31, -25
    SD _VKLSKIN_P-pieces
KLFLESH1D:
    SD KLFLESH1D_SUB-pieces,0
KLFLESH1D_SUB:
    SD KLFLESH1D_IMG-pieces
    SW 39, 116, -19, -25
    SD _VKLSKIN_P-pieces
KLFLESH1E:
    SD KLFLESH1E_SUB-pieces,0
KLFLESH1E_SUB:
    SD KLFLESH1E_IMG-pieces
    SW 33, 70, -58, -72
    SD _VKLSKIN_P-pieces
KLGREY1A:
    SD KLGREY1A_SUB-pieces,0
KLGREY1A_SUB:
    SD KLGREY1A_IMG-pieces
    SW 26, 20, 70, -27
    SD _VKLGRAY_P-pieces
KLGREY1B:
    SD KLGREY1B_SUB-pieces,0
KLGREY1B_SUB:
    SD KLGREY1B_IMG-pieces
    SW 47, 137, 42, -6
    SD _VKLGRAY_P-pieces
KLGREY1C:
    SD KLGREY1C_SUB-pieces,0
KLGREY1C_SUB:
    SD KLGREY1C_IMG-pieces
    SW 22, 34, -61, -94
    SD _VKLGRAY_P-pieces
KLGREY1D:
    SD KLGREY1D_SUB-pieces,0
KLGREY1D_SUB:
    SD KLGREY1D_IMG-pieces
    SW 27, 31, 0, -151
    SD _VKLGRAY_P-pieces
KLGREY1E:
    SD KLGREY1E_SUB-pieces,0
KLGREY1E_SUB:
    SD KLGREY1E_IMG-pieces
    SW 59, 83, -4, -1
    SD _VKLGRAY_P-pieces
KLGREY1F:
    SD KLGREY1F_SUB-pieces,0
KLGREY1F_SUB:
    SD KLGREY1F_IMG-pieces
    SW 18, 28, -4, -114
    SD _VKLGRAY_P-pieces
KLGREY1G:
    SD KLGREY1G_SUB-pieces,0
KLGREY1G_SUB:
    SD KLGREY1G_IMG-pieces
    SW 46, 40, 51, -143
    SD _VKLGRAY_P-pieces
KLPANTS1A:
    SD KLPANTS1A_SUB-pieces,0
KLPANTS1A_SUB:
    SD KLPANTS1A_IMG-pieces
    SW 9, 18, 37, -165
    SD _VKLTAN_P-pieces
KLPANTS1B:
    SD KLPANTS1B_SUB-pieces,0
KLPANTS1B_SUB:
    SD KLPANTS1B_IMG-pieces
    SW 32, 25, 6, -158
    SD _VKLTAN_P-pieces

    ALIGN 4
    include VSLAO.PAL
    
    ALIGN 4
    include VSLAO.IMG

END_CHAR
