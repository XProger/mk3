;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III shao kahn ending
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDSKEN.MOD

    ALIGN 4
    PUBLIC _skdie1_module
_skdie1_module:
    DW  0               ; autoerase color
    DW  000H            ; initial world y
    DW  0d8H            ; ground y offset
    DW  320             ; initial world x
    DW  0               ; scroll left limit
    DW  640             ; scroll right limit

    DD  calla_skdie     ; routine: make lightning proc
    DD  scroll_portal   ; scroll table
    DD  dlists_roof2

    DD  bakmods
    DD  citymodBMOD - _skdie1_module    ; _baklst1
    DW  0fff5H,055H
    DD  towermodBMOD - _skdie1_module   ; _baklst2
    DW  0fff5H,068H
    DD  bgcityBMOD - _skdie1_module     ; _baklst3
    DW  0fff5H,07aH

    DD  CENTER_X
    DD  bgcityBMOD   - _skdie1_module, worldtlx1
    DD  citymodBMOD  - _skdie1_module, worldtlx2
    DD  towermodBMOD - _skdie1_module, worldtlx3
    DD  bgcityBMOD   - _skdie1_module, worldtlx4
    DD  bgcityBMOD   - _skdie1_module, worldtlx5
    DD  bgcityBMOD   - _skdie1_module, worldtlx6
    DD  bgcityBMOD   - _skdie1_module, worldtlx7
    DD  END_LIST
    DD  0

;*********************************
;**      MODULE DATA SK END2
;*********************************
    ALIGN 4
    PUBLIC _skdie2_module
_skdie2_module:
    DW  0               ; autoerase color
    DW  000H            ; initial world y
    DW  0d8H            ; ground y offset
    DW  320             ; initial world x
    DW  0               ; scroll left limit
    DW  640             ; scroll right limit
    DD  calla_return    ; routine: make lightning proc
    DD  scroll_portal   ; scroll table
    DD  dlists_roof2

    DD  bakmods
    DD  citymodBMOD - _skdie2_module    ; _baklst1
    DW  0fff5H,055H
    DD  bgcityBMOD - _skdie2_module     ; _baklst3
    DW  0fff5H,07aH

    DD  CENTER_X
    DD  bgcityBMOD  - _skdie2_module, worldtlx1
    DD  citymodBMOD - _skdie2_module, worldtlx2
    DD  bgcityBMOD  - _skdie2_module, worldtlx4
    DD  bgcityBMOD  - _skdie2_module, worldtlx5
    DD  bgcityBMOD  - _skdie2_module, worldtlx6
    DD  bgcityBMOD  - _skdie2_module, worldtlx7
    DD  END_LIST
    DD  0

    ALIGN 4
    PUBLIC _skdiepit_module
_skdiepit_module:
    DW  0               ; autoerase color
    DW  000H            ; initial world y
    DW  0d4H            ; ground y offset
    DW  320             ; initial world x
    DW  0               ; scroll left limit
    DW  640             ; scroll right limit

    DD  calla_return    ; routine to call
    DD  scroll_pit      ; scroll table
    DD  dlists_pit

    DD  bakmods
    DD  MKPIT1BMOD - _skdiepit_module   ; _baklst1 = floor
    DW  018H,0ffe2H
    DD  MKPIT2BMOD - _skdiepit_module   ; _baklst2 = side nose
    DW  000H,004H
    DD  MKPIT3BMOD - _skdiepit_module   ; _baklst3 = lights
    DW  0fff8H,066H
    DD  MKPIT4BMOD - _skdiepit_module   ; _baklst4 = backplane
    DW  0fff0H,01eH + 10

    DD  CENTER_X
    DD  MKPIT1BMOD - _skdiepit_module, worldtlx1
    DD  MKPIT2BMOD - _skdiepit_module, worldtlx2
    DD  MKPIT3BMOD - _skdiepit_module, worldtlx3
    DD  MKPIT4BMOD - _skdiepit_module, worldtlx4
    DD  END_LIST
    DD  0
  
  
    PUBLIC _skend_perm_list
_skend_perm_list:
	DD _SKNADO1  - _skend_perm_list
	DD _SKNADO2  - _skend_perm_list
	DD _SKNADO3  - _skend_perm_list
	DD _SKNADO4  - _skend_perm_list
	DD _SKNADO5  - _skend_perm_list
	DD _SKNADO6  - _skend_perm_list
	DD _SKNADO7  - _skend_perm_list
	DD _SKNADO8  - _skend_perm_list
	DD _SSTORM01 - _skend_perm_list
	DD _SSTORM03 - _skend_perm_list
	DD _SSTORM05 - _skend_perm_list
	DD _SSTORM07 - _skend_perm_list
	DD _SSTORM09 - _skend_perm_list
	DD _SSTORM11 - _skend_perm_list 
	DD 0


;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _sk_anims
_sk_anims:
    PUBLIC _a_sknado
_a_sknado:
    DD _SKNADO1 - _sk_anims
    DD _SKNADO2 - _sk_anims
    DD _SKNADO3 - _sk_anims
    DD _SKNADO4 - _sk_anims
    DD _SKNADO5 - _sk_anims
    DD _SKNADO6 - _sk_anims
    DD _SKNADO7 - _sk_anims
    DD _SKNADO8 - _sk_anims
    DD 0

_SKNADO1:
    DD _SKNADO1_TPG - _sk_anims
    DW 25, 61, 12, 60
    DD SKNADO_P - _sk_anims
_SKNADO1_TPG:
    DW  3,    97,   113,    0

_SKNADO2:
    DD _SKNADO2_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO2_TPG:
    DW  3,   201,   167,    0

_SKNADO3:
    DD _SKNADO3_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO3_TPG:
    DW  4,    49,     1,    0

_SKNADO4:
    DD _SKNADO4_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO4_TPG:
    DW  4,   105,     1,    0

_SKNADO5:
    DD _SKNADO5_TPG - _sk_anims
    DW 25, 60, 12, 58
_SKNADO5_TPG:
    DW  3,    97,   174,    0

_SKNADO6:
    DD _SKNADO6_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO6_TPG:
    DW  3,   173,   167,    0

_SKNADO7:
    DD _SKNADO7_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO7_TPG:
    DW  4,    77,     1,    0

_SKNADO8:
    DD _SKNADO8_TPG - _sk_anims
    DW 25, 60, 12, 59
_SKNADO8_TPG:
    DW  4,   133,     1,    0

    PUBLIC _a_storm_shao
_a_storm_shao:
    DD _SSTORM01 - _sk_anims
    DD _SSTORM03 - _sk_anims
    DD _SSTORM05 - _sk_anims
    DD _SSTORM07 - _sk_anims
    DD _SSTORM09 - _sk_anims
    DD _SSTORM11 - _sk_anims
    DD ani_jump
    DD _a_storm_shao - _sk_anims

_SSTORM01:
    DD _SSTORM01_TPG - _sk_anims
    DW 165, 52,  - 15,  - 9
    DD NUSTORM_P - _sk_anims
_SSTORM01_TPG:
    DW  1,     1,   164,   0

_SSTORM03:
    DD _SSTORM03_TPG - _sk_anims
    DW 151, 61,  - 15,  - 4
_SSTORM03_TPG:
    DW  3,     1,     1,   0

_SSTORM05:
    DD _SSTORM05_TPG - _sk_anims
    DW 173, 54,  - 9,  - 9
_SSTORM05_TPG:
    DW  0,     1,   127,   0

_SSTORM07:
    DD _SSTORM07_TPG - _sk_anims
    DW 162, 51,  - 6,  - 8
_SSTORM07_TPG:
    DW  2,     1,     1,   0

_SSTORM09:
    DD _SSTORM09_TPG - _sk_anims
    DW 155, 65,  - 20, 0
_SSTORM09_TPG:
    DW  2,     1,    52,   0

_SSTORM11:
    DD _SSTORM11_TPG - _sk_anims
    DW 177, 55,  - 14,  - 5
_SSTORM11_TPG:
    DW  0,     1,    72,   0


_PAL:
    include BKGDSKEN.PAL

_IMG:
    include BKGDSKEN.IMG

END_BKGD
