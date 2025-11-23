;******************************************************************************
;
; By: David Schwartz
;
; Date: Feb 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III title Module
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

;*********************************
;**  MODULE DATA  MK3 LOGO      **
;*********************************
    ALIGN 4
titlemodBMOD:
    SW 271,   219
    SD 2, titlemod_BLK - titlemodBMOD, titlepg_HDR - titlemodBMOD, titlepg_CLT - titlemodBMOD

    ALIGN 4
titlemod_BLK:
    SW 7,     6,    64, 00000H,     0
    SW 11,   109,    64, 00000H,     1

    ALIGN 4
titlepg_HDR:
    SW 0,     1,     1,   252,   103
    SW 0,     1,   104,   252,   103

    ALIGN 4
titlepg_CLT:
    SD MK3title - titlepg_CLT

    ALIGN 4
    PUBLIC _title_module
_title_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 0                   ; initial world y
    SW 0                   ; ground y
    SW 0                   ; initial worldx
    SW 0                   ; scroll left limit
    SW 0                   ; scroll right limit
    SD calla_return
    SD scroll_no           ; scroll table
    SD dlists_buyin
    SD bakmods
    SD titlemodBMOD - _title_module
    SW 16,16
    SD FORCE_EXIT
    SD 0

;*********************************
;**  MODULE DATA  RAID MESSAGE  **
;*********************************
    ALIGN 4
raid2modBMOD:
    SW 317,   237
    SD 3, raid2mod_BLK - raid2modBMOD, raidfly_HDR - raid2modBMOD, raidfly_CLT - raid2modBMOD

    ALIGN 4
raid2mod_BLK:
    SW 14,     8,    64, 00000H,     1
    SW 14,   115,    64, 00000H,     0
    SW 140,    16,    64, 00100H,     2

    ALIGN 4
raidfly_HDR:
    SW 4,     1,     1,   124,   111
    SW 4,   125,     1,   124,   107
    SW 2,     1,     1,   160,   205

    ALIGN 4
raidfly_CLT:
    SD raidpal - raidfly_CLT
    SD RAIDTEXT - raidfly_CLT

    ALIGN 4
    PUBLIC _raidfly_module
_raidfly_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 0                   ; initial world y
    SW 0                   ; ground y
    SW 0                   ; initial worldx
    SW 0                   ; scroll left limit
    SW 0                   ; scroll right limit
    SD calla_return
    SD scroll_no           ; scroll table
    SD dlists_buyin
    SD bakmods
    SD raid2modBMOD - _raidfly_module
    SW - 16,8
    SD FORCE_EXIT
    SD 0

_IMG:
    include MKTITLE.IMG

_PAL:
    include MKTITLE.PAL

END_BKGD