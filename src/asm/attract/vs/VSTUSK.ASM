    include overlay.i

BEGIN_CHAR

pieces:
    SW 05cH,035H+18,0128H,035H+18
    SD kbflesh1a_ref-pieces,0
    SD kbflesh1b_ref-pieces,0
    SD kbflesh1c_ref-pieces,0
    SD kbflesh1d_ref-pieces,0
    SD kbflesh1e_ref-pieces,0
    SD kbgrvest1a_ref-pieces,0
    SD kbgrvest1b_ref-pieces,0
    SD kbgrvest1c_ref-pieces,0
    SD kbgrvest1d_ref-pieces,0
    SD kbgrvest1e_ref-pieces,0
    SD kbpants1a_ref-pieces,_VKBBLU_P-pieces
    SD kbpants1b_ref-pieces,_VKBBLU_P-pieces
    SD 0

kbflesh1a_ref:
    SD KBFLESH1A-pieces,0
kbflesh1b_ref:
    SD KBFLESH1B-pieces,0
kbflesh1c_ref:
    SD KBFLESH1C-pieces,0
kbflesh1d_ref:
    SD KBFLESH1D-pieces,0
kbflesh1e_ref:
    SD KBFLESH1E-pieces,0
kbgrvest1a_ref:
    SD KBGRVEST1A-pieces,0
kbgrvest1b_ref:
    SD KBGRVEST1B-pieces,0
kbgrvest1c_ref:
    SD KBGRVEST1C-pieces,0
kbgrvest1d_ref:
    SD KBGRVEST1D-pieces,0
kbgrvest1e_ref:
    SD KBGRVEST1E-pieces,0
kbpants1a_ref:
    SD KBPANTS1A-pieces,0
kbpants1b_ref:
    SD KBPANTS1B-pieces,0

KBFLESH1A:
    SD KBFLESH1A_SUB-pieces,0
KBFLESH1A_SUB:
    SD KBFLESH1A_IMG-pieces
    SW 26, 62, 78, -64
    SD _VKBSKIN_P-pieces
KBFLESH1B:
    SD KBFLESH1B_SUB-pieces,0
KBFLESH1B_SUB:
    SD KBFLESH1B_IMG-pieces
    SW 26, 15, -7, -11
    SD _VKBSKIN_P-pieces
KBFLESH1C:
    SD KBFLESH1C_SUB-pieces,0
KBFLESH1C_SUB:
    SD KBFLESH1C_IMG-pieces
    SW 6, 13, -29, -70
    SD _VKBSKIN_P-pieces
KBFLESH1D:
    SD KBFLESH1D_SUB-pieces,0
KBFLESH1D_SUB:
    SD KBFLESH1D_IMG-pieces
    SW 47, 83, 19, -43
    SD _VKBSKIN_P-pieces
KBFLESH1E:
    SD KBFLESH1E_SUB-pieces,0
KBFLESH1E_SUB:
    SD KBFLESH1E_IMG-pieces
    SW 41, 51, -45, -85
    SD _VKBSKIN_P-pieces
KBGRVEST1A:
    SD KBGRVEST1A_SUB-pieces,0
KBGRVEST1A_SUB:
    SD KBGRVEST1A_IMG-pieces
    SW 21, 31, -68, -58
    SD _VKBGRAY_P-pieces
KBGRVEST1B:
    SD KBGRVEST1B_SUB-pieces,0
KBGRVEST1B_SUB:
    SD KBGRVEST1B_IMG-pieces
    SW 44, 140, 70, -39
    SD _VKBGRAY_P-pieces
KBGRVEST1C:
    SD KBGRVEST1C_SUB-pieces,0
KBGRVEST1C_SUB:
    SD KBGRVEST1C_IMG-pieces
    SW 38, 169, 8, -10
    SD _VKBGRAY_P-pieces
KBGRVEST1D:
    SD KBGRVEST1D_SUB-pieces,0
KBGRVEST1D_SUB:
    SD KBGRVEST1D_IMG-pieces
    SW 18, 152, 26, -27
    SD _VKBGRAY_P-pieces
KBGRVEST1E:
    SD KBGRVEST1E_SUB-pieces,0
KBGRVEST1E_SUB:
    SD KBGRVEST1E_IMG-pieces
    SW 33, 122, -29, -15
    SD _VKBGRAY_P-pieces
KBPANTS1A:
    SD KBPANTS1A_SUB-pieces,0
KBPANTS1A_SUB:
    SD KBPANTS1A_IMG-pieces
    SW 19, 11, 72, -168
    SD _VKBTAN_P-pieces
KBPANTS1B:
    SD KBPANTS1B_SUB-pieces,0
KBPANTS1B_SUB:
    SD KBPANTS1B_IMG-pieces
    SW 30, 27, 41, -152
    SD _VKBTAN_P-pieces

    ALIGN 4
    include VSTUSK.PAL
    
    ALIGN 4
    include VSTUSK.IMG

END_CHAR
