;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Gradient Modules
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**      MODULE DATA            **
;*********************************
    ALIGN 4
    include MKGRAD.MOD

    ALIGN 4
    PUBLIC _redgrad_module
_redgrad_module:
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no       ; scroll table
    SD dlists_buyin
    SD bakmods
    SD redmodBMOD - _redgrad_module
    SW 0fff2H,0fff8H
    SD FORCE_EXIT
    SD 0

    ALIGN 4
    PUBLIC _greengrad_module
_greengrad_module:
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no       ; scroll table
    SD dlists_buyin
    SD bakmods
    SD greenmodBMOD - _greengrad_module
    SW 0fff2H,0fff8H
    SD FORCE_EXIT
    SD 0

    ALIGN 4
    PUBLIC _bluegrad_module
_bluegrad_module:
    SW NULL_IRQSKYE    ; autoerase color
    SW 0               ; initial world y
    SW 0               ; ground y
    SW 0               ; initial worldx
    SW 0               ; scroll left limit
    SW 0               ; scroll right limit
    SD calla_return
    SD scroll_no       ; scroll table
    SD dlists_buyin
    SD bakmods
    SD blumodBMOD - _bluegrad_module
    SW 0fff2H,0fff8H
    SD FORCE_EXIT
    SD 0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _ultimate_anims
_ultimate_anims:
    SD I_DRAGON     - _ultimate_anims
    SD I_MK         - _ultimate_anims
    SD I_YINYANG    - _ultimate_anims
    SD I_THREE      - _ultimate_anims
    SD I_QUESTION   - _ultimate_anims
    SD I_LIGHTNING  - _ultimate_anims
    SD I_GORO       - _ultimate_anims
    SD I_RAIDEN     - _ultimate_anims
    SD I_SHOKAHN    - _ultimate_anims
    SD I_SKULL      - _ultimate_anims
    SD 0

I_DRAGON:
    SD I_DRAGON_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIDRAG_P - _ultimate_anims
I_MK:
    SD I_MK_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIMK_P - _ultimate_anims
I_YINYANG:
    SD I_YINYANG_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIYIN_P - _ultimate_anims
I_THREE:
    SD I_THREE_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EITHREE_P - _ultimate_anims
I_QUESTION:
    SD I_QUESTION_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIQ_P - _ultimate_anims
I_LIGHTNING:
    SD I_LIGHTNING_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EILIGHT_P - _ultimate_anims
I_GORO:
    SD I_GORO_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIGORO_P - _ultimate_anims
I_RAIDEN:
    SD I_RAIDEN_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIRAID_P - _ultimate_anims
I_SHOKAHN:
    SD I_SHOKAHN_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EIKAHN_P - _ultimate_anims
I_SKULL:
    SD I_SKULL_IMG - _ultimate_anims
    SW 17, 14, 0, 0
    SD EISKULL_P - _ultimate_anims

_PAL:
    include MKGRAD.PAL

    ALIGN 4
_IMG:
    include MKGRAD.IMG

END_BKGD
