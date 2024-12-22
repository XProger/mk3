;******************************************************************************
; File: mkbt.s
;
; Date: August 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III Background Module Composition Tables
;******************************************************************************/
; DATA DEFINITIONS, BETTER MATCH IN MKBKGD.H

;************************************************
;* NOTE: ADDING BACKGROUND INFO
;*1) update: makefile.mak, mkbt.s
;*
;*2) change all bit offsets into byte offsets by dividing by 8 (important)
;************************************************


	include mkbkgd.i

	_DATA SEGMENT PARA PUBLIC USE32 'DATA'

	ALIGN 4
	PUBLIC _dlists_buyin
_dlists_buyin:
	DD _baklst4,_worldtlx+16/8
	DD _baklst3,_worldtlx+16/8
	DD _baklst2,_worldtlx+16/8
	DD _baklst1,_worldtlx+16/8
	DD _objlst,_worldtlx+16/8
	DD _objlst2,_worldtlx+16/8
	DD 0

	PUBLIC _dlists_end1
_dlists_end1:
	DD _baklst1,_worldtlx+16/8
	DD _baklst2,_worldtlx+16/8
	DD _objlst,_worldtlx+16/8
	DD _objlst2,_worldtlx+16/8
	DD 0

	PUBLIC _dlists_end2
_dlists_end2:
	DD _baklst1,_worldtlx+16/8
	DD _baklst3,_worldtlx+16/8
	DD _objlst,_worldtlx+16/8
	DD _objlst2,_worldtlx+16/8
	DD 0

	ALIGN 4
	PUBLIC _no_scroll
_no_scroll:
	DD 0*SCX/100 			; 8
	DD 0*SCX/100 			; 7
	DD 0*SCX/100 			; 6
	DD 0*SCX/100 			; 5 -
	DD 010000h*SCX/100 		; 4 -
	DD 010000h*SCX/100 		; 3 - fence
	DD 018000h*SCX/100 		; 2 - wall
	DD 020000h*SCX/100 		; 1 - players
	DD 0*SCX/100 			; 0

	ALIGN 4
	PUBLIC _dlists_bogus
_dlists_bogus:
	DD _baklst8,_worldtlx8+2
	DD _baklst7,_worldtlx7+2
	DD _baklst6,_worldtlx6+2
	DD _baklst5,_worldtlx5+2
	DD _baklst4,_worldtlx4+2
	DD _baklst3,_worldtlx3+2
	DD _baklst2,_worldtlx2+2
	DD _baklst1,_worldtlx+2
	PUBLIC _dlists__objlst
_dlists__objlst:
	DD _objlst,_worldtlx+2
	DD _objlst2,_worldtlx+2
	DD 0

	_DATA ENDS
	end
