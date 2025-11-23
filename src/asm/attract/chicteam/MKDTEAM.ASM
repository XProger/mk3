;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Mortal Kombat Player Select
;******************************************************************************/

    include overlay.i

BEGIN_BKGD
    ALIGN 4
    
    PUBLIC _team_anims
_team_anims:
    PUBLIC _a_DAVE
_a_DAVE:
    SD DAVEX_IMG - _team_anims
    SW 116, 92, 57, 92
    SD DAVEBWSP - _team_anims

    PUBLIC _a_GREG
_a_GREG:
    SD GREGX_IMG - _team_anims
    SW 111, 102, 57, 94
    SD GREGBWSP - _team_anims

    PUBLIC _a_GUIDO
_a_GUIDO:
    SD GUIDOX_IMG - _team_anims
    SW 111, 96, 57, 92
    SD MARKGBWSP - _team_anims
    
    PUBLIC _a_MARK
_a_MARK:
    SD MARKX_IMG - _team_anims
    SW 119, 95, 59, 93
    SD MARKMBWSP - _team_anims

    PUBLIC _a_ROB
_a_ROB:
    SD ROBX_IMG - _team_anims
    SW 122, 89, 65, 89
    SD ROBBWSP - _team_anims

    PUBLIC _a_SCOTT
_a_SCOTT:
    SD SCOTTX_IMG - _team_anims
    SW 115, 97, 62, 96
    SD SCOTTBWSP - _team_anims


    PUBLIC _T_DFORDEN
_T_DFORDEN:
    SD T_DFORDEN_IMG - _team_anims
    SW 71, 89, 0, 0
    SD DMKTEAM_P - _team_anims
    
    PUBLIC _T_MICHIC
_T_MICHIC:
    SD T_MICHIC_IMG - _team_anims
    SW 82, 95, 0, 0
    SD TMKTEAM_P - _team_anims
    
    PUBLIC _T_JOHNV
_T_JOHNV:
    SD T_JOHNV_IMG - _team_anims
    SW 79, 65, 0, 0
    SD VMKTEAM_P - _team_anims
    
    PUBLIC _T_BERAN    
_T_BERAN:
    SD T_BERAN_IMG - _team_anims
    SW 86, 96, 0, 0
    SD BMKTEAM_P - _team_anims
    
    PUBLIC _T_ED
_T_ED:
    SD T_ED_IMG - _team_anims
    SW 88, 96, 0, 0
    SD EJMKTEAM_P - _team_anims
    
    PUBLIC _T_GOSKIE
_T_GOSKIE:
    SD T_GOSKIE_IMG - _team_anims
    SW 82, 95, 0, 0
    SD TMKTEAM_P - _team_anims
    
    PUBLIC _T_TOBIAS
_T_TOBIAS:
    SD T_TOBIAS_IMG - _team_anims
    SW 78, 90, 0, 0
    SD EJMKTEAM_P - _team_anims

_IMG:
    include MKDTEAM.IMG

_PAL:
    include MKDTEAM.PAL

END_BKGD
