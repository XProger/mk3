
;******************************************************************************
; File: mkexplode.s
;
; By: David Schwartz
;
; Date: Mar 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III explode Animation Tables & Textures
;******************************************************************************/


	include overlay.i

	PUBLIC _a_puff
	PUBLIC _a_dave_explode
	PUBLIC _PUFF1

BEGIN_CHAR

	ALIGN 4

	PUBLIC _explode_fx_anims
_explode_fx_anims:
	include chars\explode\mkexp.ani
	include chars\explode\mkexp.pal
	include chars\explode\mkexp.img

END_CHAR
