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
    DW  NULL_IRQSKYE    ; autoerase color
    DW  0               ; initial world y
    DW  0               ; ground y
    DW  0               ; initial worldx
    DW  0               ; scroll left limit
    DW  0               ; scroll right limit
    DD  calla_return
    DD  scroll_no       ; scroll table
    DD  dlists_buyin
    DD  bakmods
    DD  redmodBMOD - _redgrad_module
    DW  0fff2H,0fff8H
    DD  FORCE_EXIT
    DD  0

    ALIGN 4
    PUBLIC _greengrad_module
_greengrad_module:
    DW  NULL_IRQSKYE    ; autoerase color
    DW  0               ; initial world y
    DW  0               ; ground y
    DW  0               ; initial worldx
    DW  0               ; scroll left limit
    DW  0               ; scroll right limit
    DD  calla_return
    DD  scroll_no       ; scroll table
    DD  dlists_buyin
    DD  bakmods
    DD  greenmodBMOD - _greengrad_module
    DW  0fff2H,0fff8H
    DD  FORCE_EXIT
    DD  0

    ALIGN 4
    PUBLIC _bluegrad_module
_bluegrad_module:
    DW  NULL_IRQSKYE    ; autoerase color
    DW  0               ; initial world y
    DW  0               ; ground y
    DW  0               ; initial worldx
    DW  0               ; scroll left limit
    DW  0               ; scroll right limit
    DD  calla_return
    DD  scroll_no       ; scroll table
    DD  dlists_buyin
    DD  bakmods
    DD  blumodBMOD - _bluegrad_module
    DW  0fff2H,0fff8H
    DD  FORCE_EXIT
    DD  0

;*********************************
;**         ANIMATIONS          **
;*********************************
    ALIGN 4
    PUBLIC _ultimate_anims
_ultimate_anims:
    DD I_DRAGON     - _ultimate_anims
    DD I_MK         - _ultimate_anims
    DD I_YINYANG    - _ultimate_anims
    DD I_THREE      - _ultimate_anims
    DD I_QUESTION   - _ultimate_anims
    DD I_LIGHTNING  - _ultimate_anims
    DD I_GORO       - _ultimate_anims
    DD I_RAIDEN     - _ultimate_anims
    DD I_SHOKAHN    - _ultimate_anims
    DD I_SKULL      - _ultimate_anims
    DD 0

I_DRAGON:
    DD I_DRAGON_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIDRAG_P - _ultimate_anims
I_MK:
    DD I_MK_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIMK_P - _ultimate_anims
I_YINYANG:
    DD I_YINYANG_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIYIN_P - _ultimate_anims
I_THREE:
    DD I_THREE_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EITHREE_P - _ultimate_anims
I_QUESTION:
    DD I_QUESTION_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIQ_P - _ultimate_anims
I_LIGHTNING:
    DD I_LIGHTNING_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EILIGHT_P - _ultimate_anims
I_GORO:
    DD I_GORO_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIGORO_P - _ultimate_anims
I_RAIDEN:
    DD I_RAIDEN_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIRAID_P - _ultimate_anims
I_SHOKAHN:
    DD I_SHOKAHN_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EIKAHN_P - _ultimate_anims
I_SKULL:
    DD I_SKULL_IMG - _ultimate_anims
    DW 17, 14, 0, 0
    DD EISKULL_P - _ultimate_anims

_PAL:
    include MKGRAD.PAL

    ALIGN 4
_IMG:
    include MKGRAD.IMG

END_BKGD
