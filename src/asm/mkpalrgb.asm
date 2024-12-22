;******************************************************************************
; File: mkpalrgb.s
;
; Date: August 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III RGB Palettes
;******************************************************************************/

	include mkpalrpt.i

	_DATA SEGMENT PARA PUBLIC USE32 'DATA'

    include palsrc\imgpal.rgb
    include palsrc\mkbkpal.rgb

	_DATA ENDS
	end
