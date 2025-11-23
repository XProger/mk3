;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Portal Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include BKGDPORT.MOD

    ALIGN 4
    PUBLIC _portal_module
_portal_module:
    SW 0                   ; autoerase color
    SW 000H                ; initial world y
    SW 0d0H                ; ground y offset
    SW 320                 ; initial world x
    SW 0                   ; scroll left limit
    SW 640                 ; scroll right limit

    SD calla_mk3           ; routine: make lightning proc
    SD scroll_portal       ; scroll table
    SD dlists_portal

    SD bakmods
    SD SKIP_BAKMOD                     ; _baklst1 = skip (lightning)
    SD HIDDEN1BMOD - _portal_module    ; _baklst2 = floor
    SW 000H,0b0H
    SD HIDDEN2BMOD - _portal_module    ; _baklst3 = portal sky
    SW 000H,0FFF0H

    SD CENTER_X
    SD HIDDEN2BMOD - _portal_module,worldtlx1
    SD HIDDEN1BMOD - _portal_module,worldtlx2
    SD HIDDEN2BMOD - _portal_module,worldtlx3
    SD 0,0


    PUBLIC _portal_perm_list
_portal_perm_list:
    SD _PORTAL01 - _portal_perm_list
    SD _PORTAL02 - _portal_perm_list
    SD _PORTAL03 - _portal_perm_list
    SD _PORTAL04 - _portal_perm_list
    SD _PORTAL05 - _portal_perm_list
    SD _PORTAL06 - _portal_perm_list
    SD _PORTAL07 - _portal_perm_list
    SD _PORTAL08 - _portal_perm_list
    SD _PORTAL09 - _portal_perm_list
    SD _PORTAL11 - _portal_perm_list
    SD _PORTAL12 - _portal_perm_list
    SD _PORTAL13 - _portal_perm_list
    SD _PORTAL14 - _portal_perm_list
    SD _PORTAL17 - _portal_perm_list
    SD 0


;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _portal_anims
    PUBLIC _a_portal_zap
_portal_anims:
_a_portal_zap:
    SD _PORTAL01 - _portal_anims
    SD _PORTAL02 - _portal_anims
    SD _PORTAL03 - _portal_anims
    SD _PORTAL04 - _portal_anims
    SD _PORTAL05 - _portal_anims
    SD _PORTAL06 - _portal_anims
    SD _PORTAL07 - _portal_anims
    SD _PORTAL08 - _portal_anims
    SD _PORTAL09 - _portal_anims
    SD _PORTAL11 - _portal_anims
    SD _PORTAL12 - _portal_anims
    SD _PORTAL13 - _portal_anims
    SD _PORTAL14 - _portal_anims
    SD _PORTAL17 - _portal_anims
    SD 0

    ALIGN 4
_PORTAL01:
    SD _PORTAL01_TPG - _portal_anims
    SW 18, 8, 0, 0
    SD _WARP_P - _portal_anims
_PORTAL01_TPG:
    SW 0,   165,   108,    0

    ALIGN 4
_PORTAL02:
    SD _PORTAL02_TPG - _portal_anims
    SW 31, 26, 0, 0
_PORTAL02_TPG:
    SW 1,   157,   192,    0

    ALIGN 4
_PORTAL03:
    SD _PORTAL03_TPG - _portal_anims
    SW 30, 26, 0, 0
_PORTAL03_TPG:
    SW 1,   189,   192,    0

    ALIGN 4
_PORTAL04:
    SD _PORTAL04_TPG - _portal_anims
    SW 31, 24, 0,  - 1
_PORTAL04_TPG:
    SW 1,   221,   192,    0

    ALIGN 4
_PORTAL05:
    SD _PORTAL05_TPG - _portal_anims
    SW 30, 21, 0,  - 2
_PORTAL05_TPG:
    SW 1,   157,   218,    0

    ALIGN 4
_PORTAL06:
    SD _PORTAL06_TPG - _portal_anims
    SW 25, 17,  - 1,  - 5
_PORTAL06_TPG:
    SW 1,   189,   218,    0

    ALIGN 4
_PORTAL07:
    SD _PORTAL07_TPG - _portal_anims
    SW 21, 14,  - 2,  - 8
_PORTAL07_TPG:
    SW 1,   145,   239,    0

    ALIGN 4
_PORTAL08:
    SD _PORTAL08_TPG - _portal_anims
    SW 12, 7,  - 8,  - 12
_PORTAL08_TPG:
    SW 0,   165,   175,    0

    ALIGN 4
_PORTAL09:
    SD _PORTAL09_TPG - _portal_anims
    SW 9, 9,  - 10,  - 9
_PORTAL09_TPG:
    SW 0,   165,   182,    0

    ALIGN 4
_PORTAL11:
    SD _PORTAL11_TPG - _portal_anims
    SW 14, 9,  - 10,  - 4
_PORTAL11_TPG:
    SW 0,   165,   145,    0

    ALIGN 4
_PORTAL12:
    SD _PORTAL12_TPG - _portal_anims
    SW 22, 17,  - 4,  - 3
_PORTAL12_TPG:
    SW 1,   217,   218,    0

    ALIGN 4
_PORTAL13:
    SD _PORTAL13_TPG - _portal_anims
    SW 18, 15,  - 5,  - 5
_PORTAL13_TPG:
    SW 0,   165,   116,    0

    ALIGN 4
_PORTAL14:
    SD _PORTAL14_TPG - _portal_anims
    SW 15, 14,  - 7,  - 6
_PORTAL14_TPG:
    SW 0,   165,   131,    0

    ALIGN 4
_PORTAL17:
    SD _PORTAL17_TPG - _portal_anims
    SW 9, 9,  - 9,  - 8
_PORTAL17_TPG:
    SW 0,   165,   191,    0


_PAL:
    include BKGDPORT.PAL

_IMG:
    include BKGDPORT.IMG

END_BKGD
