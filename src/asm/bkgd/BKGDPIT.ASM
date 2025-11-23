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
    include BKGDPIT.MOD

    ALIGN 4
    PUBLIC _pit_module
_pit_module:
    SW 0                           ; autoerase color
    SW 000H                        ; initial world y
    SW 0d4H                        ; ground y offset
    SW 320                         ; initial world x
    SW 0                           ; scroll left limit
    SW 640                         ; scroll right limit

    SD calla_pit                   ; routine to call
    SD scroll_pit                  ; scroll table
    SD dlists_pit

    SD bakmods
    SD MKPIT1BMOD - _pit_module    ; _baklst1 = floor
    SW 018H,0ffe2H
    SD MKPIT2BMOD - _pit_module    ; _baklst2 = side nose
    SW 000H,004H
    SD MKPIT3BMOD - _pit_module    ; _baklst3 = lights
    SW 0fff8H,066H
    SD MKPIT4BMOD - _pit_module    ; _baklst4 = backplane
    SW 0fff0H,01eH + 10

    SD CENTER_X
    SD MKPIT1BMOD - _pit_module,worldtlx1
    SD MKPIT2BMOD - _pit_module,worldtlx2
    SD MKPIT3BMOD - _pit_module,worldtlx3
    SD MKPIT4BMOD - _pit_module,worldtlx4
    SD 0,0

    ALIGN 4
    PUBLIC _pit_perm_list
_pit_perm_list:
    SD _SAW2        - _pit_perm_list
    SD _SAW4        - _pit_perm_list
    SD _SAW6        - _pit_perm_list
    SD _THRONEWALL  - _pit_perm_list
    SD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _pit_anims
_pit_anims:
base_anims:
    SD _a_saw - _pit_anims
    PUBLIC _a_saw
_a_saw:
    SD _SAW2 - _pit_anims
    SD _SAW4 - _pit_anims
    SD _SAW6 - _pit_anims
    SD 0
_SAW2:
    SD _SAW2_TPG - _pit_anims
    SW 151, 79, 65, 79
    SD _SAW_P - _pit_anims
_SAW2_TPG:
    SW 2,     1,     1,   0
_SAW4:
    SD _SAW4_TPG - _pit_anims
    SW 155, 74, 77, 74
_SAW4_TPG:
    SW 0,     1,   143,   0
_SAW6:
    SD _SAW6_TPG - _pit_anims
    SW 152, 78, 83, 78
_SAW6_TPG:
    SW 1,     1,   122,   0
_THRONEWALL:
    SD _THRONEWALL_TPG - _pit_anims
    SW 183, 71, 0, 0
    SD _BGHD3_P - _pit_anims
_THRONEWALL_TPG:
        SW 0,     1,    72,   0

;*****************************************************
    PUBLIC _a_arm2
_a_arm2:
    SD _ARM_B01 - base_anims
    SD ARM_B02 - base_anims
    SD ARM_B03 - base_anims
    SD ARM_B04 - base_anims
    SD ARM_B05 - base_anims
    SD ARM_B06 - base_anims
    SD ARM_B07 - base_anims
    SD ARM_B08 - base_anims
    SD ARM_B09 - base_anims
    SD ARM_B10 - base_anims
    SD ARM_B11 - base_anims
    SD ARM_B12 - base_anims
    SD ani_jump
    SD _a_arm2 - base_anims
    SD 0

    PUBLIC _a_leg
_a_leg:
    SD _LEG01 - base_anims
    SD LEG02 - base_anims
    SD LEG03 - base_anims
    SD LEG04 - base_anims
    SD LEG05 - base_anims
    SD LEG06 - base_anims
    SD LEG07 - base_anims
    SD LEG08 - base_anims
    SD LEG09 - base_anims
    SD LEG10 - base_anims
    SD LEG11 - base_anims
    SD LEG12 - base_anims
    SD ani_jump
    SD _a_leg - base_anims
    SD LEG13 - base_anims
    SD LEG14 - base_anims
    SD LEG15 - base_anims
    SD LEG16 - base_anims
    SD LEG17 - base_anims
    SD LEG18 - base_anims
    SD 0

    PUBLIC _a_bone
_a_bone:
    SD _BONE01 - base_anims
    SD BONE02 - base_anims
    SD BONE03 - base_anims
    SD BONE04 - base_anims
    SD BONE05 - base_anims
    SD BONE06 - base_anims
    SD BONE07 - base_anims
    SD BONE08 - base_anims
    SD BONE09 - base_anims
    SD BONE10 - base_anims
    SD BONE11 - base_anims
    SD BONE12 - base_anims
    SD 0
    SD ani_jump
    SD _a_bone - base_anims
    SD ani_jump
    SD _a_bone - base_anims

    PUBLIC _a_blood_explode
_a_blood_explode:
    SD BLDXPD1 - base_anims
    SD BLDXPD2 - base_anims
    SD BLDXPD3 - base_anims
    SD BLDXPD4 - base_anims
    SD BLDXPD5 - base_anims
    SD BLDXPD6 - base_anims
    SD BLDXPD7 - base_anims
    SD BLDXPD8 - base_anims
    SD BLDXPD9 - base_anims
    SD 0

    PUBLIC _a_pork
_a_pork:
    SD _SKULL01 - base_anims
    SD SKULL02 - base_anims
    SD SKULL03 - base_anims
    SD SKULL04 - base_anims
    SD SKULL05 - base_anims
    SD SKULL06 - base_anims
    SD SKULL07 - base_anims
    SD SKULL08 - base_anims
    SD SKULL09 - base_anims
    SD SKULL10 - base_anims
    SD SKULL11 - base_anims
    SD SKULL12 - base_anims
    SD ani_jump
    SD _a_pork - base_anims

_ARM_B01:
    SD ARM_B01_IMG - base_anims
    SW 13, 25, 6, 14
    SD _BODY_P - base_anims
ARM_B02:
    SD ARM_B02_IMG - base_anims
    SW 23, 18, 11, 10
ARM_B03:
    SD ARM_B03_IMG - base_anims
    SW 28, 10, 15, 6
ARM_B04:
    SD ARM_B04_IMG - base_anims
    SW 26, 12, 15, 6
ARM_B05:
    SD ARM_B05_IMG - base_anims
    SW 20, 23, 13, 9
ARM_B06:
    SD ARM_B06_IMG - base_anims
    SW 11, 29, 8, 11
ARM_B07:
    SD ARM_B07_IMG - base_anims
    SW 14, 27, 6, 9
ARM_B08:
    SD ARM_B08_IMG - base_anims
    SW 26, 19, 10, 6
ARM_B09:
    SD ARM_B09_IMG - base_anims
    SW 30, 10, 11, 3
ARM_B10:
    SD ARM_B10_IMG - base_anims
    SW 26, 12, 10, 5
ARM_B11:
    SD ARM_B11_IMG - base_anims
    SW 19, 21, 7, 11
ARM_B12:
    SD ARM_B12_IMG - base_anims
    SW 10, 26, 4, 14

_LEG01:
    SD LEG01_IMG - base_anims
    SW 15, 29, 7, 11
    SD _BODY_P - base_anims
LEG02:
    SD LEG02_IMG - base_anims
    SW 19, 30, 9, 11
LEG03:
    SD LEG03_IMG - base_anims
    SW 21, 31, 10, 11
LEG04:
    SD LEG04_IMG - base_anims
    SW 19, 32, 10, 12
LEG05:
    SD LEG05_IMG - base_anims
    SW 19, 32, 10, 12
LEG06:
    SD LEG06_IMG - base_anims
    SW 14, 32, 7, 12
LEG07:
    SD LEG07_IMG - base_anims
    SW 14, 33, 8, 13
LEG08:
    SD LEG08_IMG - base_anims
    SW 18, 31, 11, 12
LEG09:
    SD LEG09_IMG - base_anims
    SW 20, 31, 11, 12
LEG10:
    SD LEG10_IMG - base_anims
    SW 20, 31, 12, 12
LEG11:
    SD LEG11_IMG - base_anims
    SW 19, 29, 11, 11
LEG12:
    SD LEG12_IMG - base_anims
    SW 14, 29, 8, 11
LEG13:
    SD LEG13_IMG - base_anims
    SW 18, 26, 9, 6
LEG14:
    SD LEG14_IMG - base_anims
    SW 28, 25, 14, 2
LEG15:
    SD LEG15_IMG - base_anims
    SW 31, 25, 16,  - 2
LEG16:
    SD LEG16_IMG - base_anims
    SW 24, 23, 12,  - 5
LEG17:
    SD LEG17_IMG - base_anims
    SW 15, 20, 7,  - 9
LEG18:
    SD LEG18_IMG - base_anims
    SW 25, 14, 17,  - 14

_BONE01:
    SD BONE01_IMG - base_anims
    SW 8, 21, 5, 12
    SD _BODY_P - base_anims
BONE02:
    SD BONE02_IMG - base_anims
    SW 11, 14, 5, 8
BONE03:
    SD BONE03_IMG - base_anims
    SW 19, 5, 9, 3
BONE04:
    SD BONE04_IMG - base_anims
    SW 23, 15, 11, 8
BONE05:
    SD BONE05_IMG - base_anims
    SW 22, 22, 10, 11
BONE06:
    SD BONE06_IMG - base_anims
    SW 17, 23, 8, 12
BONE07:
    SD BONE07_IMG - base_anims
    SW 9, 21, 4, 11
BONE08:
    SD BONE08_IMG - base_anims
    SW 11, 13, 6, 7
BONE09:
    SD BONE09_IMG - base_anims
    SW 18, 6, 9, 3
BONE10:
    SD BONE10_IMG - base_anims
    SW 22, 15, 11, 8
BONE11:
    SD BONE11_IMG - base_anims
    SW 22, 22, 11, 11
BONE12:
    SD BONE12_IMG - base_anims
    SW 17, 25, 9, 13

_SKULL01:
    SD SKULL01_IMG - base_anims
    SW 15, 14, 8, 8
    SD _BODY_P - base_anims
SKULL02:
    SD SKULL02_IMG - base_anims
    SW 17, 14, 9, 8
SKULL03:
    SD SKULL03_IMG - base_anims
    SW 16, 14, 8, 7
SKULL04:
    SD SKULL04_IMG - base_anims
    SW 14, 15, 6, 8
SKULL05:
    SD SKULL05_IMG - base_anims
    SW 14, 17, 6, 9
SKULL06:
    SD SKULL06_IMG - base_anims
    SW 15, 16, 8, 8
SKULL07:
    SD SKULL07_IMG - base_anims
    SW 15, 13, 9, 4
SKULL08:
    SD SKULL08_IMG - base_anims
    SW 17, 14, 9, 5
SKULL09:
    SD SKULL09_IMG - base_anims
    SW 16, 14, 9, 7
SKULL10:
    SD SKULL10_IMG - base_anims
    SW 14, 15, 9, 7
SKULL11:
    SD SKULL11_IMG - base_anims
    SW 14, 17, 9, 8
SKULL12:
    SD SKULL12_IMG - base_anims
    SW 15, 16, 8, 8

BLDXPD1:
    SD BLDXPD1_SUB - base_anims, 0
BLDXPD1_SUB:
    SD BLDXPD1_IMG - base_anims
    SW 45, 40, 22, 20
    SD _BLDXPD_P - base_anims
BLDXPD2:
    SD BLDXPD2_SUB - base_anims, 0
BLDXPD2_SUB:
    SD BLDXPD2_IMG - base_anims
    SW 56, 49, 28, 25
BLDXPD3:
    SD BLDXPD3_SUB - base_anims, 0
BLDXPD3_SUB:
    SD BLDXPD3_IMG - base_anims
    SW 67, 59, 34, 29
BLDXPD4:
    SD BLDXPD4_SUB - base_anims, 0
BLDXPD4_SUB:
    SD BLDXPD4_IMG - base_anims
    SW 77, 66, 38, 33
BLDXPD5:
    SD BLDXPD5_SUB - base_anims, 0
BLDXPD5_SUB:
    SD BLDXPD5_IMG - base_anims
    SW 85, 77, 42, 37
BLDXPD6:
    SD BLDXPD6_SUB - base_anims, 0
BLDXPD6_SUB:
    SD BLDXPD6_IMG - base_anims
    SW 96, 86, 48, 41
BLDXPD7:
    SD BLDXPD7_SUB - base_anims, 0
BLDXPD7_SUB:
    SD BLDXPD7_IMG - base_anims
    SW 107, 97, 54, 47
BLDXPD8:
    SD BLDXPD8_SUB - base_anims, 0
BLDXPD8_SUB:
    SD BLDXPD8_IMG - base_anims
    SW 118, 106, 59, 51
BLDXPD9:
    SD BLDXPD9_SUB - base_anims, 0
BLDXPD9_SUB:
    SD BLDXPD9_IMG - base_anims
    SW 130, 116, 65, 55
BLDXPD10:
    SD BLDXPD10_SUB - base_anims, 0
BLDXPD10_SUB:
    SD BLDXPD10_IMG - base_anims
    SW 144, 127, 72, 61
BLDXPD11:
    SD BLDXPD11_SUB - base_anims, 0
BLDXPD11_SUB:
    SD BLDXPD11_IMG - base_anims
    SW 162, 139, 81, 68
BLDXPD12:
    SD BLDXPD12_SUB - base_anims, 0
BLDXPD12_SUB:
    SD BLDXPD12_IMG - base_anims
    SW 182, 143, 91, 69
BLDXPD13:
    SD BLDXPD13_SUB - base_anims, 0
BLDXPD13_SUB:
    SD BLDXPD13_IMG - base_anims
    SW 157, 150, 78, 77
    
_PAL:
    include BKGDPIT.PAL

_IMG:
    include BKGDPIT.IMG

END_BKGD
