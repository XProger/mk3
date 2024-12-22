;******************************************************************************
; File: mkjax.s
;
; By: David Schwartz
;
; Date: August 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III Jax Animation Tables
;******************************************************************************/


	include overlay.i
	include mkchar.i

	BEGIN_OVERLAY

	include ..\chars\jax\mkjax.psx
	include ..\chars\jax\mkjax.psi
	include ..\chars\jax\mkjaxb.psi

	END_OVERLAY
	end
