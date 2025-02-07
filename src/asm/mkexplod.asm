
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


	include mkchar.i

	EXTRN _PUFF_P:DWORD
	EXTRN _XPLODZ_P:DWORD

	PUBLIC _a_puff
	PUBLIC _a_dave_explode
	PUBLIC _PUFF1
;	global a_ground_explode
;	global a_small_explode

    _DATA SEGMENT PARA PUBLIC USE32 'DATA'

	ALIGN 4

	PUBLIC _explode_fx_anims
_explode_fx_anims:
	include chars\explode\mkexp.ani
	include chars\explode\mkexp.img

	_DATA ENDS
	end

