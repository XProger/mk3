    include overlay.i

BEGIN_CHAR

pieces:
    DW  05cH,035H+18,0128H,035H+18
    DD kbflesh1a_ref-pieces,0
    DD kbflesh1b_ref-pieces,0
    DD kbflesh1c_ref-pieces,0
    DD kbflesh1d_ref-pieces,0
    DD kbflesh1e_ref-pieces,0
    DD kbgrvest1a_ref-pieces,0
    DD kbgrvest1b_ref-pieces,0
    DD kbgrvest1c_ref-pieces,0
    DD kbgrvest1d_ref-pieces,0
    DD kbgrvest1e_ref-pieces,0
    DD kbpants1a_ref-pieces,_VKBBLU_P-pieces
    DD kbpants1b_ref-pieces,_VKBBLU_P-pieces
    DD 0

kbflesh1a_ref:
    DD  KBFLESH1A-pieces,0
kbflesh1b_ref:
    DD  KBFLESH1B-pieces,0
kbflesh1c_ref:
    DD  KBFLESH1C-pieces,0
kbflesh1d_ref:
    DD  KBFLESH1D-pieces,0
kbflesh1e_ref:
    DD  KBFLESH1E-pieces,0
kbgrvest1a_ref:
    DD  KBGRVEST1A-pieces,0
kbgrvest1b_ref:
    DD  KBGRVEST1B-pieces,0
kbgrvest1c_ref:
    DD  KBGRVEST1C-pieces,0
kbgrvest1d_ref:
    DD  KBGRVEST1D-pieces,0
kbgrvest1e_ref:
    DD  KBGRVEST1E-pieces,0
kbpants1a_ref:
    DD  KBPANTS1A-pieces,0
kbpants1b_ref:
    DD  KBPANTS1B-pieces,0

KBFLESH1A:
    DD  KBFLESH1A_SUB-pieces,0
KBFLESH1A_SUB:
    DD KBFLESH1A_IMG-pieces
    DW 26, 62, 78, -64
    DD _VKBSKIN_P-pieces
KBFLESH1B:
    DD  KBFLESH1B_SUB-pieces,0
KBFLESH1B_SUB:
    DD KBFLESH1B_IMG-pieces
    DW 26, 15, -7, -11
    DD _VKBSKIN_P-pieces
KBFLESH1C:
    DD  KBFLESH1C_SUB-pieces,0
KBFLESH1C_SUB:
    DD KBFLESH1C_IMG-pieces
    DW 6, 13, -29, -70
    DD _VKBSKIN_P-pieces
KBFLESH1D:
    DD  KBFLESH1D_SUB-pieces,0
KBFLESH1D_SUB:
    DD KBFLESH1D_IMG-pieces
    DW 47, 83, 19, -43
    DD _VKBSKIN_P-pieces
KBFLESH1E:
    DD  KBFLESH1E_SUB-pieces,0
KBFLESH1E_SUB:
    DD KBFLESH1E_IMG-pieces
    DW 41, 51, -45, -85
    DD _VKBSKIN_P-pieces
KBGRVEST1A:
    DD  KBGRVEST1A_SUB-pieces,0
KBGRVEST1A_SUB:
    DD KBGRVEST1A_IMG-pieces
    DW 21, 31, -68, -58
    DD _VKBGRAY_P-pieces
KBGRVEST1B:
    DD  KBGRVEST1B_SUB-pieces,0
KBGRVEST1B_SUB:
    DD KBGRVEST1B_IMG-pieces
    DW 44, 140, 70, -39
    DD _VKBGRAY_P-pieces
KBGRVEST1C:
    DD  KBGRVEST1C_SUB-pieces,0
KBGRVEST1C_SUB:
    DD KBGRVEST1C_IMG-pieces
    DW 38, 169, 8, -10
    DD _VKBGRAY_P-pieces
KBGRVEST1D:
    DD  KBGRVEST1D_SUB-pieces,0
KBGRVEST1D_SUB:
    DD KBGRVEST1D_IMG-pieces
    DW 18, 152, 26, -27
    DD _VKBGRAY_P-pieces
KBGRVEST1E:
    DD  KBGRVEST1E_SUB-pieces,0
KBGRVEST1E_SUB:
    DD KBGRVEST1E_IMG-pieces
    DW 33, 122, -29, -15
    DD _VKBGRAY_P-pieces
KBPANTS1A:
    DD  KBPANTS1A_SUB-pieces,0
KBPANTS1A_SUB:
    DD KBPANTS1A_IMG-pieces
    DW 19, 11, 72, -168
    DD _VKBTAN_P-pieces
KBPANTS1B:
    DD  KBPANTS1B_SUB-pieces,0
KBPANTS1B_SUB:
    DD KBPANTS1B_IMG-pieces
    DW 30, 27, 41, -152
    DD _VKBTAN_P-pieces

    ALIGN 4
    include VSTUSK.PAL
    
    ALIGN 4
    include VSTUSK.IMG

END_CHAR
