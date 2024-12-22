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

base_anims:
	include ..\chars\jax\mkjaxf.psx
	include ..\chars\jax\mkjaxf.psi
	include ..\common\common\bloodxp.psx
	include ..\common\common\bloodxp.psi
	include ..\common\common\fatal.psx
	include ..\common\common\fatal.psi
	include ..\common\cutup\ocutup.psx
	include ..\common\cutup\ocutup.psi


	END_OVERLAY
	end
