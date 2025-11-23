    include overlay.i

BEGIN_CHAR

st_pieces:
    SW 058H,035H+30,0135H,035H+30
    SD tsflesh1a_ref-st_pieces,0
    SD tsflesh1b_ref-st_pieces,0
    SD tsflesh1c_ref-st_pieces,0
    SD tsflesh1d_ref-st_pieces,0
    SD tsflesh1e_ref-st_pieces,0
    SD tsgrey1a_ref-st_pieces,0
    SD tsgrey1b_ref-st_pieces,0
    SD tsgrey1c_ref-st_pieces,0
    SD tsgrey1d_ref-st_pieces,0
    SD tsgrey1e_ref-st_pieces,0
    SD tspant1a_ref-st_pieces,_VTSRED_P-st_pieces
    SD tspant1b_ref-st_pieces,_VTSRED_P-st_pieces
    SD 0

tsflesh1a_ref:
    SD TSFLESH1A-st_pieces,0
tsflesh1b_ref:
    SD TSFLESH1B-st_pieces,0
tsflesh1c_ref:
    SD TSFLESH1C-st_pieces,0
tsflesh1d_ref:
    SD TSFLESH1D-st_pieces,0
tsflesh1e_ref:
    SD TSFLESH1E-st_pieces,0
tsgrey1a_ref:
    SD TSGREY1A-st_pieces,0
tsgrey1b_ref:
    SD TSGREY1B-st_pieces,0
tsgrey1c_ref:
    SD TSGREY1C-st_pieces,0
tsgrey1d_ref:
    SD TSGREY1D-st_pieces,0
tsgrey1e_ref:
    SD TSGREY1E-st_pieces,0
tspant1a_ref:
    SD TSPANT1A-st_pieces,0
tspant1b_ref:
    SD TSPANT1B-st_pieces,0

TSFLESH1A:
    SD TSFLESH1A_SUB-st_pieces,0
TSFLESH1A_SUB:
    SD TSFLESH1A_IMG-st_pieces
    SW 18, 49, 13, -93
    SD _VTSKIN_P-st_pieces
TSFLESH1B:
    SD TSFLESH1B_SUB-st_pieces,0
TSFLESH1B_SUB:
    SD TSFLESH1B_IMG-st_pieces
    SW 63, 142, 64, -7
    SD _VTSKIN_P-st_pieces
TSFLESH1C:
    SD TSFLESH1C_SUB-st_pieces,0
TSFLESH1C_SUB:
    SD TSFLESH1C_IMG-st_pieces
    SW 6, 14, -4, -94
    SD _VTSKIN_P-st_pieces
TSFLESH1D:
    SD TSFLESH1D_SUB-st_pieces,0
TSFLESH1D_SUB:
    SD TSFLESH1D_IMG-st_pieces
    SW 31, 105, -3, -47
    SD _VTSKIN_P-st_pieces
TSFLESH1E:
    SD TSFLESH1E_SUB-st_pieces,0
TSFLESH1E_SUB:
    SD TSFLESH1E_IMG-st_pieces
    SW 59, 119, -34, -51
    SD _VTSKIN_P-st_pieces
TSGREY1A:
    SD TSGREY1A_SUB-st_pieces,0
TSGREY1A_SUB:
    SD TSGREY1A_IMG-st_pieces
    SW 18, 18, 44, -5
    SD _VTSGRY_P-st_pieces
TSGREY1B:
    SD TSGREY1B_SUB-st_pieces,0
TSGREY1B_SUB:
    SD TSGREY1B_IMG-st_pieces
    SW 18, 24, -60, -124
    SD _VTSGRY_P-st_pieces
TSGREY1C:
    SD TSGREY1C_SUB-st_pieces,0
TSGREY1C_SUB:
    SD TSGREY1C_IMG-st_pieces
    SW 60, 147, 43, -23
    SD _VTSGRY_P-st_pieces
TSGREY1D:
    SD TSGREY1D_SUB-st_pieces,0
TSGREY1D_SUB:
    SD TSGREY1D_IMG-st_pieces
    SW 42, 105, -16, -16
    SD _VTSGRY_P-st_pieces
TSGREY1E:
    SD TSGREY1E_SUB-st_pieces,0
TSGREY1E_SUB:
    SD TSGREY1E_IMG-st_pieces
    SW 10, 19, -16, -149
    SD _VTSGRY_P-st_pieces
TSPANT1A:
    SD TSPANT1A_SUB-st_pieces,0
TSPANT1A_SUB:
    SD TSPANT1A_IMG-st_pieces
    SW 18, 15, 39, -155
    SD _VTSYEL_P-st_pieces
TSPANT1B:
    SD TSPANT1B_SUB-st_pieces,0
TSPANT1B_SUB:
    SD TSPANT1B_IMG-st_pieces
    SW 17, 13, -13, -157
    SD _VTSYEL_P-st_pieces

    ALIGN 4
    include VSST.PAL
    
    ALIGN 4
    include VSST.IMG

END_CHAR

