;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Blood Animation Textures
;******************************************************************************/

    include overlay.i

BEGIN_CHAR

    ALIGN 4
    PUBLIC _blood_anims
_blood_anims:
    PUBLIC _a_face_blood
_a_face_blood:
    SD SPLAT1 - _blood_anims
    SD SPLAT2 - _blood_anims
    SD SPLAT3 - _blood_anims
    SD SPLAT4 - _blood_anims
    SD SPLAT5 - _blood_anims
    SD SPLAT6 - _blood_anims
    SD SPLAT7 - _blood_anims
    SD 0

    PUBLIC _a_decap_spray
_a_decap_spray:
    SD SPRAY1 - _blood_anims
    SD SPRAY2 - _blood_anims
    SD SPRAY3 - _blood_anims
    SD SPRAY4 - _blood_anims
    SD SPRAY5 - _blood_anims
    SD SPRAY6 - _blood_anims
;   SW SPRAY7 - _blood_anims
    SD SPRAY8 - _blood_anims
    SD SPRAY9 - _blood_anims
    SD SPRAY10 - _blood_anims
    SD SPRAY11 - _blood_anims
    SD SPRAY12 - _blood_anims
    SD SPRAY13 - _blood_anims
    SD 0

    PUBLIC _a_skinny_blood
_a_skinny_blood:
    SD SMDRIP1 - _blood_anims
    SD SMDRIP2 - _blood_anims
    SD SMDRIP3 - _blood_anims
    SD 0
    SD SMDRIP4 - _blood_anims
    SD SMDRIP5 - _blood_anims
    SD SMDRIP6 - _blood_anims
    SD SMDRIP7 - _blood_anims
    SD 0
    SD SMDRIP8 - _blood_anims
    SD SMDRIP9 - _blood_anims
    SD 0

    PUBLIC _a_bigger
_a_bigger:
    SD BIGGERBLUD1 - _blood_anims
    SD BIGGERBLUD1 - _blood_anims
    SD BIGGERBLUD2 - _blood_anims
    SD BIGGERBLUD2 - _blood_anims
    SD BIGGERBLUD3 - _blood_anims
    SD BIGGERBLUD4 - _blood_anims
    SD BIGGERBLUD5 - _blood_anims
    SD BIGGERBLUD6 - _blood_anims
    SD 0

    PUBLIC _a_drip
_a_drip:
    SD DRIP1 - _blood_anims
    SD DRIP2 - _blood_anims
    SD DRIP3 - _blood_anims
    SD DRIP4 - _blood_anims
    SD 0

    PUBLIC _a_drip_splat
_a_drip_splat:
    SD DRIP5 - _blood_anims
    SD DRIP6 - _blood_anims
    SD DRIP7 - _blood_anims
    SD 0

    PUBLIC _a_rotate_12
_a_rotate_12:
    SD bludglob1 - _blood_anims
    SD bludglob2 - _blood_anims
    SD bludglob3 - _blood_anims
    PUBLIC _a_rotate_standard
_a_rotate_standard:
    SD bludglob4 - _blood_anims
    SD bludglob5 - _blood_anims
    PUBLIC _a_rotate_9
_a_rotate_9:
    SD bludglob6 - _blood_anims
    SD bludglob7 - _blood_anims
    SD bludglob8 - _blood_anims
    PUBLIC _a_rotate_7
_a_rotate_7:
    SD bludglob9 - _blood_anims
    SD bludglob10 - _blood_anims
    SD bludglob11 - _blood_anims
    SD bludglob12 - _blood_anims
    SD 0

SPLAT1:
    SD SPLAT1_IMG - _blood_anims
    SW 7, 9, 0, 6
SPLAT2:
    SD SPLAT2_IMG - _blood_anims
    SW 15, 15, 0, 13
SPLAT3:
    SD SPLAT3_IMG - _blood_anims
    SW 25, 27, 1, 20
SPLAT4:
    SD SPLAT4_IMG - _blood_anims
    SW 26, 39,  - 3, 29
SPLAT5:
    SD SPLAT5_IMG - _blood_anims
    SW 37, 45,  - 1, 36
SPLAT6:
    SD SPLAT6_IMG - _blood_anims
    SW 39, 51,  - 5, 37
SPLAT7:
    SD SPLAT7_IMG - _blood_anims
    SW 29, 43,  - 12, 27
SPRAY1:
    SD SPRAY1_IMG - _blood_anims
    SW 9, 10,  - 3, 12
SPRAY2:
    SD SPRAY2_IMG - _blood_anims
    SW 19, 20,  - 4, 23
SPRAY3:
    SD SPRAY3_IMG - _blood_anims
    SW 25, 27,  - 4, 30
SPRAY4:
    SD SPRAY4_IMG - _blood_anims
    SW 38, 40,  - 4, 42
SPRAY5:
    SD SPRAY5_IMG - _blood_anims
    SW 52, 57,  - 4, 54
SPRAY6:
    SD SPRAY6_IMG - _blood_anims
    SW 63, 70,  - 4, 60
;SPRAY7
;   SW SPRAY7_IMG - _blood_anims
;   DH 78, 85,  - 4, 63
SPRAY8:
    SD SPRAY8_IMG - _blood_anims
    SW 90, 89,  - 5, 60
SPRAY9:
    SD SPRAY9_IMG - _blood_anims
    SW 66, 64,  - 6, 57
SPRAY10:
    SD SPRAY10_IMG - _blood_anims
    SW 76, 54,  - 9, 52
SPRAY11:
    SD SPRAY11_IMG - _blood_anims
    SW 70, 51,  - 9, 44
SPRAY12:
    SD SPRAY12_IMG - _blood_anims
    SW 54, 47,  - 17, 37
SPRAY13:
    SD SPRAY13_IMG - _blood_anims
    SW 52, 38,  - 23, 27
BIGGERBLUD1:
    SD BIGGERBLUD1_IMG - _blood_anims
    SW 21, 12, 11,  - 20
BIGGERBLUD2:
    SD BIGGERBLUD2_IMG - _blood_anims
    SW 22, 20, 18,  - 17
BIGGERBLUD3:
    SD BIGGERBLUD3_IMG - _blood_anims
    SW 16, 24, 22,  - 14
BIGGERBLUD4:
    SD BIGGERBLUD4_IMG - _blood_anims
    SW 20, 27, 30,  - 12
BIGGERBLUD5:
    SD BIGGERBLUD5_IMG - _blood_anims
    SW 18, 25, 36,  - 13
BIGGERBLUD6:
    SD BIGGERBLUD6_IMG - _blood_anims
    SW 18, 22, 42,  - 14
DRIP1:
    SD DRIP1_IMG - _blood_anims
    SW 18, 12, 0, 11
DRIP2:
    SD DRIP2_IMG - _blood_anims
    SW 11, 17, 0, 17
DRIP3:
    SD DRIP3_IMG - _blood_anims
    SW 8, 20, 2, 20
DRIP4:
    SD DRIP4_IMG - _blood_anims
    SW 6, 23, 2, 22
DRIP5:
    SD DRIP5_IMG - _blood_anims
    SW 18, 11, 8, 9
DRIP6:
    SD DRIP6_IMG - _blood_anims
    SW 24, 11, 12, 8
DRIP7:
    SD DRIP7_IMG - _blood_anims
    SW 28, 9, 14, 5
    PUBLIC _STAB1
_STAB1:
    SD STAB1_IMG - _blood_anims
    SW 6, 9, 0, 5
    SD _BLOOD_P - _blood_anims
    PUBLIC _BIGBLD1
_BIGBLD1:
    SD BIGBLD1_IMG - _blood_anims
    SW 14, 9, 5,  - 22
    SD _BLOOD_P - _blood_anims
bludglob1:
    SD bludglob1_IMG - _blood_anims
    SW 6, 18, 0, 0
bludglob2:
    SD bludglob2_IMG - _blood_anims
    SW 7, 20, 0, 0
bludglob3:
    SD bludglob3_IMG - _blood_anims
    SW 10, 17, 0, 0
bludglob4:
    SD bludglob4_IMG - _blood_anims
    SW 14, 16, 0, 0
bludglob5:
    SD bludglob5_IMG - _blood_anims
    SW 19, 12, 0, 0
bludglob6:
    SD bludglob6_IMG - _blood_anims
    SW 21, 7, 0, 0
bludglob7:
    SD bludglob7_IMG - _blood_anims
    SW 21, 9, 0, 3
bludglob8:
    SD bludglob8_IMG - _blood_anims
    SW 19, 12, 0, 6
bludglob9:
    SD bludglob9_IMG - _blood_anims
    SW 15, 15, 0, 9
bludglob10:
    SD bludglob10_IMG - _blood_anims
    SW 11, 17, 0, 10
bludglob11:
    SD bludglob11_IMG - _blood_anims
    SW 8, 20, 0, 14
bludglob12:
    SD bludglob12_IMG - _blood_anims
    SW 6, 23, 0, 15
SMDRIP1:
    SD SMDRIP1_IMG - _blood_anims
    SW 2, 5, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP2:
    SD SMDRIP2_IMG - _blood_anims
    SW 2, 9, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP3:
    SD SMDRIP3_IMG - _blood_anims
    SW 2, 13, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP4:
    SD SMDRIP4_IMG - _blood_anims
    SW 2, 13, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP5:
    SD SMDRIP5_IMG - _blood_anims
    SW 2, 13, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP6:
    SD SMDRIP6_IMG - _blood_anims
    SW 2, 13, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP7:
    SD SMDRIP7_IMG - _blood_anims
    SW 2, 13, 0, 0
    SD _SMDRIP_P - _blood_anims
SMDRIP8:
    SD SMDRIP8_IMG - _blood_anims
    SW 7, 10, 3,  - 3
    SD _SMDRIP_P - _blood_anims
SMDRIP9:
    SD SMDRIP9_IMG - _blood_anims
    SW 14, 4, 6,  - 9
    SD _SMDRIP_P - _blood_anims

    ALIGN 4
_PAL:
_BLOOD_P: 
    SD 15
    SW 00000H, 0675CH, 0467BH, 0297AH, 0043EH, 00CBCH, 00C9CH, 010B7H, 00C98H, 00C95H
    SW 01096H, 00430H, 00C8FH, 0042EH, 0042CH

    ALIGN 4
_SMDRIP_P: 
    SD 4
    SW 00000H, 0571DH, 010BAH, 01096H

    ALIGN 4
_IMG:
    include chars\blood\mkblood.img

END_CHAR
