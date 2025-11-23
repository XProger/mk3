;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Mortal Kombat Versus Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKVERSE.MOD

    ALIGN 4
    PUBLIC _vs_module
_vs_module:
    SW 0                    ; autoerase color
    SW 000h                 ; initial world y
    SW 000h                 ; ground y
    SW 000h                 ; initial worldx
    SW -0500h               ; scroll left limit
    SW 0500h                ; scroll right limit

    SD calla_return
    SD scroll_no            ; scroll table
    SD dlists_bogus
    SD bakmods

    SD STEELMODBMOD - _vs_module
    SW 0fffeh,007h
    SD 0ffffffffh
    SD 0                    ; no floor here !!


;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _vs_anims
_vs_anims:
;*************************************************************************
    ALIGN 4
    PUBLIC _a_mklight
_a_mklight:
    SD MKLIGHT1-_vs_anims
    SD MKLIGHT2-_vs_anims
    SD MKLIGHT3-_vs_anims
    SD MKLIGHT4-_vs_anims
    SD MKLIGHT5-_vs_anims
    SD MKLIGHT6-_vs_anims
    SD MKLIGHT7-_vs_anims
    SD MKLIGHT8-_vs_anims
    SD MKLIGHT9-_vs_anims
    SD MKLIGHT10-_vs_anims
    SD MKLIGHT11-_vs_anims
    SD MKLIGHT12-_vs_anims
    SD MKLIGHT13-_vs_anims
    SD MKLIGHT14-_vs_anims
    SD MKLIGHT15-_vs_anims
    SD MKLIGHT16-_vs_anims
    SD MKLIGHT17-_vs_anims
    SD MKLIGHT18-_vs_anims
    SD MKLIGHT19-_vs_anims
    SD MKLIGHT20-_vs_anims
    SD ani_jump
    SD _a_mklight-_vs_anims

MKLIGHT1:
    SD MKLIGHT1_IMG-_vs_anims
    SW 65, 54, 0, 0
    SD _MKLIGHT_P-_vs_anims
MKLIGHT2:
    SD MKLIGHT2_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT3:
    SD MKLIGHT3_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT4:
    SD MKLIGHT4_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT5:
    SD MKLIGHT5_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT6:
    SD MKLIGHT6_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT7:
    SD MKLIGHT7_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT8:
    SD MKLIGHT8_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT9:
    SD MKLIGHT9_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT10:
    SD MKLIGHT10_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT11:
    SD MKLIGHT11_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT12:
    SD MKLIGHT12_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT13:
    SD MKLIGHT13_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT14:
    SD MKLIGHT14_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT15:
    SD MKLIGHT15_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT16:
    SD MKLIGHT16_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT17:
    SD MKLIGHT17_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT18:
    SD MKLIGHT18_IMG-_vs_anims
    SW 65, 54, 0, 0
MKLIGHT19:
    SD MKLIGHT19_IMG-_vs_anims
    SW 65, 53, 0, 0
MKLIGHT20:
    SD MKLIGHT20_IMG-_vs_anims
    SW 65, 54, 0, 0


;*************************************************************************
    ALIGN 4
    PUBLIC _symbol_table
_symbol_table:
    SD I_DRAGON     - _vs_anims
    SD I_MK         - _vs_anims
    SD I_YINYANG    - _vs_anims
    SD I_THREE      - _vs_anims
    SD I_QUESTION   - _vs_anims
    SD I_LIGHTNING  - _vs_anims
    SD I_GORO       - _vs_anims
    SD I_RAIDEN     - _vs_anims
    SD I_SHOKAHN    - _vs_anims
    SD I_SKULL      - _vs_anims
    SD BOX2         - _vs_anims

I_DRAGON:
    SD I_DRAGON_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IDRAG_P-_vs_anims
I_MK:
    SD I_MK_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IMK_P-_vs_anims
I_YINYANG:
    SD I_YINYANG_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IYIN_P-_vs_anims
I_THREE:
    SD I_THREE_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _ITHREE_P-_vs_anims
I_QUESTION:
    SD I_QUESTION_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IQ_P-_vs_anims
I_LIGHTNING:
    SD I_LIGHTNING_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _ILIGHT_P-_vs_anims
I_GORO:
    SD I_GORO_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IGORO_P-_vs_anims
I_RAIDEN:
    SD I_RAIDEN_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IRAID_P-_vs_anims
I_SHOKAHN:
    SD I_SHOKAHN_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _IKAHN_P-_vs_anims
I_SKULL:
    SD I_SKULL_IMG-_vs_anims
    SW 17, 14, 0, 0
    SD _ISKULL_P-_vs_anims
BOX2:
    SD BOX2_IMG-_vs_anims
    SW 118, 18, 0, 0
    SD _BOX1_P-_vs_anims

;*************************************************************************
    ALIGN 4
    PUBLIC _a_vs_v
_a_vs_v:
    SD BURNV1   - _vs_anims
    SD BURNV2   - _vs_anims
    SD BURNV3   - _vs_anims
    SD BURNV4   - _vs_anims
    SD BURNV5   - _vs_anims
    SD BURNV6   - _vs_anims
    SD BURNV7   - _vs_anims
    SD BURNV8   - _vs_anims
    SD BURNV9   - _vs_anims
    SD BURNV10  - _vs_anims
    SD BURNV11  - _vs_anims
    SD BURNV12  - _vs_anims
    SD BURNV13  - _vs_anims
    SD 0

BURNV1:
    SD BURNV1_IMG-_vs_anims
    SW 14, 18, -1, -8
    SD _BURNVS_P-_vs_anims
BURNV2:
    SD BURNV2_IMG-_vs_anims
    SW 14, 20, 0, -10
BURNV3:
    SD BURNV3_IMG-_vs_anims
    SW 12, 25, 0, -10
BURNV4:
    SD BURNV4_IMG-_vs_anims
    SW 11, 31, -1, -10
BURNV5:
    SD BURNV5_IMG-_vs_anims
    SW 12, 41, -1, -10
BURNV6:
    SD BURNV6_IMG-_vs_anims
    SW 14, 39, -3, -10
BURNV7:
    SD BURNV7_IMG-_vs_anims
    SW 18, 38, -3, -10
BURNV8:
    SD BURNV8_IMG-_vs_anims
    SW 19, 38, -3, -10
BURNV9:
    SD BURNV9_IMG-_vs_anims
    SW 22, 38, -3, -10
BURNV10:
    SD BURNV10_IMG-_vs_anims
    SW 27, 43, -3, -5
BURNV11:
    SD BURNV11_IMG-_vs_anims
    SW 29, 44, -3, -4
BURNV12:
    SD BURNV12_IMG-_vs_anims
    SW 30, 48, -3, 0
BURNV13:
    SD BURNV13_IMG-_vs_anims
    SW 31, 49, -3, 1


    ALIGN 4
    PUBLIC _a_vs_s
_a_vs_s:
    SD BURNS1   - _vs_anims
    SD BURNS2   - _vs_anims
    SD BURNS3   - _vs_anims
    SD BURNS4   - _vs_anims
    SD BURNS5   - _vs_anims
    SD BURNS6   - _vs_anims
    SD BURNS7   - _vs_anims
    SD BURNS8   - _vs_anims
    SD BURNS9   - _vs_anims
    SD BURNS10  - _vs_anims
    SD BURNS11  - _vs_anims
    SD BURNS12  - _vs_anims
    SD BURNS13  - _vs_anims
    SD BURNS14  - _vs_anims
    SD BURNS15  - _vs_anims
    SD 0

BURNS1:
    SD BURNS1_IMG-_vs_anims
    SW 10, 14, -21, -1
    SD _BURNVS_P-_vs_anims
BURNS2:
    SD BURNS2_IMG-_vs_anims
    SW 10, 16, -21, 1
BURNS3:
    SD BURNS3_IMG-_vs_anims
    SW 15, 14, -16, -3
BURNS4:
    SD BURNS4_IMG-_vs_anims
    SW 17, 16, -14, -3
BURNS5:
    SD BURNS5_IMG-_vs_anims
    SW 20, 20, -11, -3
BURNS6:
    SD BURNS6_IMG-_vs_anims
    SW 26, 26, -5, -3
BURNS7:
    SD BURNS7_IMG-_vs_anims
    SW 22, 26, -9, -3
BURNS8:
    SD BURNS8_IMG-_vs_anims
    SW 22, 26, -9, -3
BURNS9:
    SD BURNS9_IMG-_vs_anims
    SW 22, 31, -9, -3
BURNS10:
    SD BURNS10_IMG-_vs_anims
    SW 22, 34, -9, -3
BURNS11:
    SD BURNS11_IMG-_vs_anims
    SW 22, 38, -9, -3
BURNS12:
    SD BURNS12_IMG-_vs_anims
    SW 22, 43, -9, -3
BURNS13:
    SD BURNS13_IMG-_vs_anims
    SW 25, 46, -6, -3
BURNS14:
    SD BURNS14_IMG-_vs_anims
    SW 28, 48, -3, -3
BURNS15:
    SD BURNS15_IMG-_vs_anims
    SW 31, 49, 0, -3


    ALIGN 4
    PUBLIC _battle_digits
_battle_digits:
    SD BATTLE0 - _vs_anims
    SD BATTLE1 - _vs_anims
    SD BATTLE2 - _vs_anims
    SD BATTLE3 - _vs_anims
    SD BATTLE4 - _vs_anims
    SD BATTLE5 - _vs_anims
    SD BATTLE6 - _vs_anims
    SD BATTLE7 - _vs_anims
    SD BATTLE8 - _vs_anims
    SD BATTLE9 - _vs_anims

BATTLE:
    SD BATTLE_IMG-_vs_anims
    SW 140, 16, 0, 0
    SD _BATTLE_P-_vs_anims

BATTLE0:
    SD BATTLE0_IMG-_vs_anims
    SW 28, 15, 14, -5
    SD _BATTLE_P-_vs_anims
BATTLE1:
    SD BATTLE1_IMG-_vs_anims
    SW 19, 15, 11, -5
BATTLE2:
    SD BATTLE2_IMG-_vs_anims
    SW 27, 15, 14, -5
BATTLE3:
    SD BATTLE3_IMG-_vs_anims
    SW 26, 16, 14, -5
BATTLE4:
    SD BATTLE4_IMG-_vs_anims
    SW 30, 15, 14, -5
BATTLE5:
    SD BATTLE5_IMG-_vs_anims
    SW 26, 15, 13, -5
BATTLE6:
    SD BATTLE6_IMG-_vs_anims
    SW 28, 15, 14, -5
BATTLE7:
    SD BATTLE7_IMG-_vs_anims
    SW 25, 15, 11, -5
BATTLE8:
    SD BATTLE8_IMG-_vs_anims
    SW 26, 15, 14, -5
BATTLE9:
    SD BATTLE9_IMG-_vs_anims
    SW 29, 15, 14, -5


_PAL:
    include MKVERSE.PAL

    ALIGN 4
_IMG:
    include MKVERSE.IMG

END_BKGD
