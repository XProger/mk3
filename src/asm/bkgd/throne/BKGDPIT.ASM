;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Pit Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include mod.i

    ALIGN 4
    PUBLIC _pit_module
_pit_module:
    DW  0                           ; autoerase color
    DW  000H                        ; initial world y
    DW  0d4H                        ; ground y offset
    DW  320                         ; initial world x
    DW  0                           ; scroll left limit
    DW  640                         ; scroll right limit

    DD  _calla_pit                  ; routine to call
    DD  pit_scroll                  ; scroll table
    DD  dlists_pit

    DD  _bakmods
    DD  MKPIT1BMOD - _pit_module    ; _baklst1 = floor
    DW  018H,0ffe2H
    DD  MKPIT2BMOD - _pit_module    ; _baklst2 = side nose
    DW  000H,004H
    DD  MKPIT3BMOD - _pit_module    ; _baklst3 = lights
    DW  0fff8H,066H
    DD  MKPIT4BMOD - _pit_module    ; _baklst4 = backplane
    DW  0fff0H,01eH + 10

    DD  CENTER_X
    DD  MKPIT1BMOD - _pit_module,_worldtlx1
    DD  MKPIT2BMOD - _pit_module,_worldtlx2
    DD  MKPIT3BMOD - _pit_module,_worldtlx3
    DD  MKPIT4BMOD - _pit_module,_worldtlx4
    DD  0,0

    ALIGN 4
    PUBLIC _pit_perm_list
_pit_perm_list:
    DD _SAW2        - _pit_perm_list
    DD _SAW4        - _pit_perm_list
    DD _SAW6        - _pit_perm_list
    DD _THRONEWALL  - _pit_perm_list
    DD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _pit_anims
_pit_anims:
base_anims:
    DD _a_saw - _pit_anims
    PUBLIC _a_saw
_a_saw:
    DD _SAW2 - _pit_anims
    DD _SAW4 - _pit_anims
    DD _SAW6 - _pit_anims
    DD 0
_SAW2:
    DD _SAW2_TPG - _pit_anims
    DW 151, 79, 65, 79
    DD _SAW_P - _pit_anims
_SAW2_TPG:
    DW  2,     1,     1,   0
_SAW4:
    DD _SAW4_TPG - _pit_anims
    DW 155, 74, 77, 74
_SAW4_TPG:
    DW  0,     1,   143,   0
_SAW6:
    DD _SAW6_TPG - _pit_anims
    DW 152, 78, 83, 78
_SAW6_TPG:
    DW  1,     1,   122,   0
_THRONEWALL:
    DD _THRONEWALL_TPG - _pit_anims
    DW 183, 71, 0, 0
    DD _BGHD3_P - _pit_anims
_THRONEWALL_TPG:
        DW  0,     1,    72,   0

;*****************************************************
    PUBLIC _a_arm2
_a_arm2:
    DD _ARM_B01 - base_anims
    DD ARM_B02 - base_anims
    DD ARM_B03 - base_anims
    DD ARM_B04 - base_anims
    DD ARM_B05 - base_anims
    DD ARM_B06 - base_anims
    DD ARM_B07 - base_anims
    DD ARM_B08 - base_anims
    DD ARM_B09 - base_anims
    DD ARM_B10 - base_anims
    DD ARM_B11 - base_anims
    DD ARM_B12 - base_anims
    DD ani_jump
    DD _a_arm2 - base_anims
    DD 0

    PUBLIC _a_leg
_a_leg:
    DD _LEG01 - base_anims
    DD LEG02 - base_anims
    DD LEG03 - base_anims
    DD LEG04 - base_anims
    DD LEG05 - base_anims
    DD LEG06 - base_anims
    DD LEG07 - base_anims
    DD LEG08 - base_anims
    DD LEG09 - base_anims
    DD LEG10 - base_anims
    DD LEG11 - base_anims
    DD LEG12 - base_anims
    DD ani_jump
    DD _a_leg - base_anims
    DD LEG13 - base_anims
    DD LEG14 - base_anims
    DD LEG15 - base_anims
    DD LEG16 - base_anims
    DD LEG17 - base_anims
    DD LEG18 - base_anims
    DD 0

    PUBLIC _a_bone
_a_bone:
    DD _BONE01 - base_anims
    DD BONE02 - base_anims
    DD BONE03 - base_anims
    DD BONE04 - base_anims
    DD BONE05 - base_anims
    DD BONE06 - base_anims
    DD BONE07 - base_anims
    DD BONE08 - base_anims
    DD BONE09 - base_anims
    DD BONE10 - base_anims
    DD BONE11 - base_anims
    DD BONE12 - base_anims
    DD 0
    DD ani_jump
    DD _a_bone - base_anims
    DD ani_jump
    DD _a_bone - base_anims

    PUBLIC _a_blood_explode
_a_blood_explode:
    DD BLDXPD1 - base_anims
    DD BLDXPD2 - base_anims
    DD BLDXPD3 - base_anims
    DD BLDXPD4 - base_anims
    DD BLDXPD5 - base_anims
    DD BLDXPD6 - base_anims
    DD BLDXPD7 - base_anims
    DD BLDXPD8 - base_anims
    DD BLDXPD9 - base_anims
    DD 0

    PUBLIC _a_pork
_a_pork:
    DD _SKULL01 - base_anims
    DD SKULL02 - base_anims
    DD SKULL03 - base_anims
    DD SKULL04 - base_anims
    DD SKULL05 - base_anims
    DD SKULL06 - base_anims
    DD SKULL07 - base_anims
    DD SKULL08 - base_anims
    DD SKULL09 - base_anims
    DD SKULL10 - base_anims
    DD SKULL11 - base_anims
    DD SKULL12 - base_anims
    DD ani_jump
    DD _a_pork - base_anims

_ARM_B01:
    DD ARM_B01_IMG - base_anims
    DW 13, 25, 6, 14
    DD _BODY_P - base_anims
ARM_B02:
    DD ARM_B02_IMG - base_anims
    DW 23, 18, 11, 10
ARM_B03:
    DD ARM_B03_IMG - base_anims
    DW 28, 10, 15, 6
ARM_B04:
    DD ARM_B04_IMG - base_anims
    DW 26, 12, 15, 6
ARM_B05:
    DD ARM_B05_IMG - base_anims
    DW 20, 23, 13, 9
ARM_B06:
    DD ARM_B06_IMG - base_anims
    DW 11, 29, 8, 11
ARM_B07:
    DD ARM_B07_IMG - base_anims
    DW 14, 27, 6, 9
ARM_B08:
    DD ARM_B08_IMG - base_anims
    DW 26, 19, 10, 6
ARM_B09:
    DD ARM_B09_IMG - base_anims
    DW 30, 10, 11, 3
ARM_B10:
    DD ARM_B10_IMG - base_anims
    DW 26, 12, 10, 5
ARM_B11:
    DD ARM_B11_IMG - base_anims
    DW 19, 21, 7, 11
ARM_B12:
    DD ARM_B12_IMG - base_anims
    DW 10, 26, 4, 14

_LEG01:
    DD LEG01_IMG - base_anims
    DW 15, 29, 7, 11
    DD _BODY_P - base_anims
LEG02:
    DD LEG02_IMG - base_anims
    DW 19, 30, 9, 11
LEG03:
    DD LEG03_IMG - base_anims
    DW 21, 31, 10, 11
LEG04:
    DD LEG04_IMG - base_anims
    DW 19, 32, 10, 12
LEG05:
    DD LEG05_IMG - base_anims
    DW 19, 32, 10, 12
LEG06:
    DD LEG06_IMG - base_anims
    DW 14, 32, 7, 12
LEG07:
    DD LEG07_IMG - base_anims
    DW 14, 33, 8, 13
LEG08:
    DD LEG08_IMG - base_anims
    DW 18, 31, 11, 12
LEG09:
    DD LEG09_IMG - base_anims
    DW 20, 31, 11, 12
LEG10:
    DD LEG10_IMG - base_anims
    DW 20, 31, 12, 12
LEG11:
    DD LEG11_IMG - base_anims
    DW 19, 29, 11, 11
LEG12:
    DD LEG12_IMG - base_anims
    DW 14, 29, 8, 11
LEG13:
    DD LEG13_IMG - base_anims
    DW 18, 26, 9, 6
LEG14:
    DD LEG14_IMG - base_anims
    DW 28, 25, 14, 2
LEG15:
    DD LEG15_IMG - base_anims
    DW 31, 25, 16,  - 2
LEG16:
    DD LEG16_IMG - base_anims
    DW 24, 23, 12,  - 5
LEG17:
    DD LEG17_IMG - base_anims
    DW 15, 20, 7,  - 9
LEG18:
    DD LEG18_IMG - base_anims
    DW 25, 14, 17,  - 14

_BONE01:
    DD BONE01_IMG - base_anims
    DW 8, 21, 5, 12
    DD _BODY_P - base_anims
BONE02:
    DD BONE02_IMG - base_anims
    DW 11, 14, 5, 8
BONE03:
    DD BONE03_IMG - base_anims
    DW 19, 5, 9, 3
BONE04:
    DD BONE04_IMG - base_anims
    DW 23, 15, 11, 8
BONE05:
    DD BONE05_IMG - base_anims
    DW 22, 22, 10, 11
BONE06:
    DD BONE06_IMG - base_anims
    DW 17, 23, 8, 12
BONE07:
    DD BONE07_IMG - base_anims
    DW 9, 21, 4, 11
BONE08:
    DD BONE08_IMG - base_anims
    DW 11, 13, 6, 7
BONE09:
    DD BONE09_IMG - base_anims
    DW 18, 6, 9, 3
BONE10:
    DD BONE10_IMG - base_anims
    DW 22, 15, 11, 8
BONE11:
    DD BONE11_IMG - base_anims
    DW 22, 22, 11, 11
BONE12:
    DD BONE12_IMG - base_anims
    DW 17, 25, 9, 13

_SKULL01:
    DD SKULL01_IMG - base_anims
    DW 15, 14, 8, 8
    DD _BODY_P - base_anims
SKULL02:
    DD SKULL02_IMG - base_anims
    DW 17, 14, 9, 8
SKULL03:
    DD SKULL03_IMG - base_anims
    DW 16, 14, 8, 7
SKULL04:
    DD SKULL04_IMG - base_anims
    DW 14, 15, 6, 8
SKULL05:
    DD SKULL05_IMG - base_anims
    DW 14, 17, 6, 9
SKULL06:
    DD SKULL06_IMG - base_anims
    DW 15, 16, 8, 8
SKULL07:
    DD SKULL07_IMG - base_anims
    DW 15, 13, 9, 4
SKULL08:
    DD SKULL08_IMG - base_anims
    DW 17, 14, 9, 5
SKULL09:
    DD SKULL09_IMG - base_anims
    DW 16, 14, 9, 7
SKULL10:
    DD SKULL10_IMG - base_anims
    DW 14, 15, 9, 7
SKULL11:
    DD SKULL11_IMG - base_anims
    DW 14, 17, 9, 8
SKULL12:
    DD SKULL12_IMG - base_anims
    DW 15, 16, 8, 8

BLDXPD1:
    DD BLDXPD1_SUB - base_anims, 0
BLDXPD1_SUB:
    DD BLDXPD1_IMG - base_anims
    DW 45, 40, 22, 20
    DD _BLDXPD_P - base_anims
BLDXPD2:
    DD BLDXPD2_SUB - base_anims, 0
BLDXPD2_SUB:
    DD BLDXPD2_IMG - base_anims
    DW 56, 49, 28, 25
BLDXPD3:
    DD BLDXPD3_SUB - base_anims, 0
BLDXPD3_SUB:
    DD BLDXPD3_IMG - base_anims
    DW 67, 59, 34, 29
BLDXPD4:
    DD BLDXPD4_SUB - base_anims, 0
BLDXPD4_SUB:
    DD BLDXPD4_IMG - base_anims
    DW 77, 66, 38, 33
BLDXPD5:
    DD BLDXPD5_SUB - base_anims, 0
BLDXPD5_SUB:
    DD BLDXPD5_IMG - base_anims
    DW 85, 77, 42, 37
BLDXPD6:
    DD BLDXPD6_SUB - base_anims, 0
BLDXPD6_SUB:
    DD BLDXPD6_IMG - base_anims
    DW 96, 86, 48, 41
BLDXPD7:
    DD BLDXPD7_SUB - base_anims, 0
BLDXPD7_SUB:
    DD BLDXPD7_IMG - base_anims
    DW 107, 97, 54, 47
BLDXPD8:
    DD BLDXPD8_SUB - base_anims, 0
BLDXPD8_SUB:
    DD BLDXPD8_IMG - base_anims
    DW 118, 106, 59, 51
BLDXPD9:
    DD BLDXPD9_SUB - base_anims, 0
BLDXPD9_SUB:
    DD BLDXPD9_IMG - base_anims
    DW 130, 116, 65, 55
BLDXPD10:
    DD BLDXPD10_SUB - base_anims, 0
BLDXPD10_SUB:
    DD BLDXPD10_IMG - base_anims
    DW 144, 127, 72, 61
BLDXPD11:
    DD BLDXPD11_SUB - base_anims, 0
BLDXPD11_SUB:
    DD BLDXPD11_IMG - base_anims
    DW 162, 139, 81, 68
BLDXPD12:
    DD BLDXPD12_SUB - base_anims, 0
BLDXPD12_SUB:
    DD BLDXPD12_IMG - base_anims
    DW 182, 143, 91, 69
BLDXPD13:
    DD BLDXPD13_SUB - base_anims, 0
BLDXPD13_SUB:
    DD BLDXPD13_IMG - base_anims
    DW 157, 150, 78, 77
    
_PAL:
    include pal.i

_IMG:
    include img.i
    include mkguts.psi
    include saw7075.psi
    include wall80.psi

END_BKGD
