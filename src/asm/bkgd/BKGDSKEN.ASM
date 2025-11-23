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
    SW 0               ; autoerase color
    SW 000H            ; initial world y
    SW 0d8H            ; ground y offset
    SW 320             ; initial world x
    SW 0               ; scroll left limit
    SW 640             ; scroll right limit

    SD calla_skdie     ; routine: make lightning proc
    SD scroll_portal   ; scroll table
    SD dlists_roof2

    SD bakmods
    SD citymodBMOD - _skdie1_module    ; _baklst1
    SW 0fff5H,055H
    SD towermodBMOD - _skdie1_module   ; _baklst2
    SW 0fff5H,068H
    SD bgcityBMOD - _skdie1_module     ; _baklst3
    SW 0fff5H,07aH

    SD CENTER_X
    SD bgcityBMOD   - _skdie1_module, worldtlx1
    SD citymodBMOD  - _skdie1_module, worldtlx2
    SD towermodBMOD - _skdie1_module, worldtlx3
    SD bgcityBMOD   - _skdie1_module, worldtlx4
    SD bgcityBMOD   - _skdie1_module, worldtlx5
    SD bgcityBMOD   - _skdie1_module, worldtlx6
    SD bgcityBMOD   - _skdie1_module, worldtlx7
    SD END_LIST
    SD 0

;*********************************
;**      MODULE DATA SK END2
;*********************************
    ALIGN 4
    PUBLIC _skdie2_module
_skdie2_module:
    SW 0               ; autoerase color
    SW 000H            ; initial world y
    SW 0d8H            ; ground y offset
    SW 320             ; initial world x
    SW 0               ; scroll left limit
    SW 640             ; scroll right limit
    SD calla_return    ; routine: make lightning proc
    SD scroll_portal   ; scroll table
    SD dlists_roof2

    SD bakmods
    SD citymodBMOD - _skdie2_module    ; _baklst1
    SW 0fff5H,055H
    SD bgcityBMOD - _skdie2_module     ; _baklst3
    SW 0fff5H,07aH

    SD CENTER_X
    SD bgcityBMOD  - _skdie2_module, worldtlx1
    SD citymodBMOD - _skdie2_module, worldtlx2
    SD bgcityBMOD  - _skdie2_module, worldtlx4
    SD bgcityBMOD  - _skdie2_module, worldtlx5
    SD bgcityBMOD  - _skdie2_module, worldtlx6
    SD bgcityBMOD  - _skdie2_module, worldtlx7
    SD END_LIST
    SD 0

    ALIGN 4
    PUBLIC _skdiepit_module
_skdiepit_module:
    SW 0               ; autoerase color
    SW 000H            ; initial world y
    SW 0d4H            ; ground y offset
    SW 320             ; initial world x
    SW 0               ; scroll left limit
    SW 640             ; scroll right limit

    SD calla_return    ; routine to call
    SD scroll_pit      ; scroll table
    SD dlists_pit

    SD bakmods
    SD MKPIT1BMOD - _skdiepit_module   ; _baklst1 = floor
    SW 018H,0ffe2H
    SD MKPIT2BMOD - _skdiepit_module   ; _baklst2 = side nose
    SW 000H,004H
    SD MKPIT3BMOD - _skdiepit_module   ; _baklst3 = lights
    SW 0fff8H,066H
    SD MKPIT4BMOD - _skdiepit_module   ; _baklst4 = backplane
    SW 0fff0H,01eH + 10

    SD CENTER_X
    SD MKPIT1BMOD - _skdiepit_module, worldtlx1
    SD MKPIT2BMOD - _skdiepit_module, worldtlx2
    SD MKPIT3BMOD - _skdiepit_module, worldtlx3
    SD MKPIT4BMOD - _skdiepit_module, worldtlx4
    SD END_LIST
    SD 0
  
  
    PUBLIC _skend_perm_list
_skend_perm_list:
	SD _SKNADO1  - _skend_perm_list
	SD _SKNADO2  - _skend_perm_list
	SD _SKNADO3  - _skend_perm_list
	SD _SKNADO4  - _skend_perm_list
	SD _SKNADO5  - _skend_perm_list
	SD _SKNADO6  - _skend_perm_list
	SD _SKNADO7  - _skend_perm_list
	SD _SKNADO8  - _skend_perm_list
	SD _SSTORM01 - _skend_perm_list
	SD _SSTORM03 - _skend_perm_list
	SD _SSTORM05 - _skend_perm_list
	SD _SSTORM07 - _skend_perm_list
	SD _SSTORM09 - _skend_perm_list
	SD _SSTORM11 - _skend_perm_list 
	SD 0


;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _sk_anims
_sk_anims:
    PUBLIC _a_sknado
_a_sknado:
    SD _SKNADO1 - _sk_anims
    SD _SKNADO2 - _sk_anims
    SD _SKNADO3 - _sk_anims
    SD _SKNADO4 - _sk_anims
    SD _SKNADO5 - _sk_anims
    SD _SKNADO6 - _sk_anims
    SD _SKNADO7 - _sk_anims
    SD _SKNADO8 - _sk_anims
    SD 0

_SKNADO1:
    SD _SKNADO1_TPG - _sk_anims
    SW 25, 61, 12, 60
    SD SKNADO_P - _sk_anims
_SKNADO1_TPG:
    SW 3,    97,   113,    0

_SKNADO2:
    SD _SKNADO2_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO2_TPG:
    SW 3,   201,   167,    0

_SKNADO3:
    SD _SKNADO3_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO3_TPG:
    SW 4,    49,     1,    0

_SKNADO4:
    SD _SKNADO4_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO4_TPG:
    SW 4,   105,     1,    0

_SKNADO5:
    SD _SKNADO5_TPG - _sk_anims
    SW 25, 60, 12, 58
_SKNADO5_TPG:
    SW 3,    97,   174,    0

_SKNADO6:
    SD _SKNADO6_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO6_TPG:
    SW 3,   173,   167,    0

_SKNADO7:
    SD _SKNADO7_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO7_TPG:
    SW 4,    77,     1,    0

_SKNADO8:
    SD _SKNADO8_TPG - _sk_anims
    SW 25, 60, 12, 59
_SKNADO8_TPG:
    SW 4,   133,     1,    0

    PUBLIC _a_storm_shao
_a_storm_shao:
    SD _SSTORM01 - _sk_anims
    SD _SSTORM03 - _sk_anims
    SD _SSTORM05 - _sk_anims
    SD _SSTORM07 - _sk_anims
    SD _SSTORM09 - _sk_anims
    SD _SSTORM11 - _sk_anims
    SD ani_jump
    SD _a_storm_shao - _sk_anims

_SSTORM01:
    SD _SSTORM01_TPG - _sk_anims
    SW 165, 52,  - 15,  - 9
    SD NUSTORM_P - _sk_anims
_SSTORM01_TPG:
    SW 1,     1,   164,   0

_SSTORM03:
    SD _SSTORM03_TPG - _sk_anims
    SW 151, 61,  - 15,  - 4
_SSTORM03_TPG:
    SW 3,     1,     1,   0

_SSTORM05:
    SD _SSTORM05_TPG - _sk_anims
    SW 173, 54,  - 9,  - 9
_SSTORM05_TPG:
    SW 0,     1,   127,   0

_SSTORM07:
    SD _SSTORM07_TPG - _sk_anims
    SW 162, 51,  - 6,  - 8
_SSTORM07_TPG:
    SW 2,     1,     1,   0

_SSTORM09:
    SD _SSTORM09_TPG - _sk_anims
    SW 155, 65,  - 20, 0
_SSTORM09_TPG:
    SW 2,     1,    52,   0

_SSTORM11:
    SD _SSTORM11_TPG - _sk_anims
    SW 177, 55,  - 14,  - 5
_SSTORM11_TPG:
    SW 0,     1,    72,   0


_PAL:
    include BKGDSKEN.PAL

_IMG:
    include BKGDSKEN.IMG

END_BKGD
