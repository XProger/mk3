    include overlay.i

BEGIN_BKGD

;*********************************
;**  MODULE DATA  LEGAL SCREEN  **
;*********************************
    ALIGN 4
legal_MOD:
	SW 0, 0
	SW 1, legal_BLK - legal_MOD, legal_HDR - legal_MOD, legal_CLT - legal_MOD

legal_BLK:
	SW 34,    11,    64, 00000H,     0

    ALIGN 4
legal_HDR:
    SD img_legal - $
    SW 0, 0, 252, 218

legal_CLT:
    SD pal_legal - $

    PUBLIC _legal_module
_legal_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 0                   ; initial world y
    SW 0                   ; ground y
    SW 0                   ; initial worldx
    SW 0                   ; scroll left limit
    SW 0                   ; scroll right limit
    SD calla_return + scroll_no + dlists_buyin
    SD legal_MOD - $
    SW 0,0
    SD FORCE_EXIT
    SD END_LIST

;*********************************
;**  MODULE DATA  MK3 LOGO      **
;*********************************
    ALIGN 4
title_MOD:
    SW 0, 0
    SW 1, title_BLK - title_MOD, title_HDR - title_MOD, title_CLT - title_MOD

title_BLK:
    SW 30,   24,    64, 00000H,     0

    ALIGN 4
title_HDR:
    SD img_title - $
    SW 0, 0, 254, 201

title_CLT:
    SD pal_title - $

    PUBLIC _title_module
_title_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 0                   ; initial world y
    SW 0                   ; ground y
    SW 0                   ; initial worldx
    SW 0                   ; scroll left limit
    SW 0                   ; scroll right limit
    SD calla_return + scroll_no + dlists_buyin
    SD title_MOD - $
    SW 0,0
    SD FORCE_EXIT
    SD END_LIST

;*********************************
;**  MODULE DATA  RAID MESSAGE  **
;*********************************
    ALIGN 4
raidfly_MOD:
    SW 0, 0
    SW 2, raidfly_BLK - raidfly_MOD, raidfly_HDR - raidfly_MOD, raidfly_CLT - raidfly_MOD

raidfly_BLK:
    SW   0,  16,    64, 00000H,     0
    SW 126,  24,    64, 00100H,     1

    ALIGN 4
raidfly_HDR:
    SD img_raidfly - $
    SW 0, 0, 122, 218
    SD img_raidfly_txt - $
    SW 0, 0, 157, 205

raidfly_CLT:
    SD pal_raidfly - $
    SD pal_raidfly_txt - $

    PUBLIC _raidfly_module
_raidfly_module:
    SW NULL_IRQSKYE        ; autoerase color
    SW 0                   ; initial world y
    SW 0                   ; ground y
    SW 0                   ; initial worldx
    SW 0                   ; scroll left limit
    SW 0                   ; scroll right limit
    SD calla_return + scroll_no + dlists_buyin
    SD raidfly_MOD - $
    SW 0,0
    SD FORCE_EXIT
    SD END_LIST

PAL
    include legal.pal
    include title.pal
    include raidfly.pal
    include raidfly_txt.pal
    
IMG
    include legal.img
    include title.img
    include raidfly.img
    include raidfly_txt.img

END_BKGD
