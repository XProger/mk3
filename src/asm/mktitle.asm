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

    include mkchar.i
    include mkbkgd.i

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

    PUBLIC _MKTITLE_START
    PUBLIC _MKTITLE_END
_MKTITLE_START:
_START:

;*********************************
;**  MODULE DATA  MK3 LOGO      **
;*********************************
    ALIGN 4
titlemodBMOD:
    DW   271,   219
    DD     2, titlemod_BLK - titlemodBMOD, titlepg_HDR - titlemodBMOD, titlepg_CLT - titlemodBMOD

    ALIGN 4
titlemod_BLK:
    DW     7,     6,    64, 00000H,     0
    DW    11,   109,    64, 00000H,     1

    ALIGN 4
titlepg_HDR:
    DW     0,     1,     1,   252,   103
    DW     0,     1,   104,   252,   103

    ALIGN 4
titlepg_CLT:
    DD MK3title - titlepg_CLT

    ALIGN 4
    PUBLIC _title_module
_title_module:
    DW  NULL_IRQSKYE        ; autoerase color
    DW  0                   ; initial world y
    DW  0                   ; ground y
    DW  0                   ; initial worldx
    DW  0                   ; scroll left limit
    DW  0                   ; scroll right limit
    DD  _calla_return
    DD  _no_scroll          ; scroll table
    DD  _dlists_buyin
    DD  _bakmods
    DD  titlemodBMOD - _title_module
    DW  16,16
    DD  FORCE_EXIT
    DD  0

;*********************************
;**  MODULE DATA  RAID MESSAGE  **
;*********************************
    ALIGN 4
raid2modBMOD:
    DW   317,   237
    DD     3, raid2mod_BLK - raid2modBMOD, raidfly_HDR - raid2modBMOD, raidfly_CLT - raid2modBMOD

    ALIGN 4
raid2mod_BLK:
    DW    14,     8,    64, 00000H,     1
    DW    14,   115,    64, 00000H,     0
    DW   140,    16,    64, 00100H,     2

    ALIGN 4
raidfly_HDR:
    DW     4,     1,     1,   124,   111
    DW     4,   125,     1,   124,   107
    DW     2,     1,     1,   160,   205

    ALIGN 4
raidfly_CLT:
    DD raidpal - raidfly_CLT
    DD RAIDTEXT - raidfly_CLT

    ALIGN 4
    PUBLIC _raidfly_module
_raidfly_module:
    DW  NULL_IRQSKYE        ; autoerase color
    DW  0                   ; initial world y
    DW  0                   ; ground y
    DW  0                   ; initial worldx
    DW  0                   ; scroll left limit
    DW  0                   ; scroll right limit
    DD  _calla_return
    DD  _no_scroll          ; scroll table
    DD  _dlists_buyin
    DD  _bakmods
    DD  raid2modBMOD - _raidfly_module
    DW   - 16,8
    DD  FORCE_EXIT
    DD  0

_IMG:
    include data\title.img

_PAL:
    include data\title.pal

_END:

    ALIGN 4
; OVL_HEADER
    DD _IMG - _START
    DD _PAL - _START
    DD _END - _START

_MKTITLE_END:

    _DATA ENDS
    end
