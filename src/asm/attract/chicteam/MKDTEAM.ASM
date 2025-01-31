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
    DD DAVEX_IMG - _team_anims
    DW 116, 92, 57, 92
    DD DAVEBWSP - _team_anims

    PUBLIC _a_GREG
_a_GREG:
    DD GREGX_IMG - _team_anims
    DW 111, 102, 57, 94
    DD GREGBWSP - _team_anims

    PUBLIC _a_GUIDO
_a_GUIDO:
    DD GUIDOX_IMG - _team_anims
    DW 111, 96, 57, 92
    DD MARKGBWSP - _team_anims
    
    PUBLIC _a_MARK
_a_MARK:
    DD MARKX_IMG - _team_anims
    DW 119, 95, 59, 93
    DD MARKMBWSP - _team_anims

    PUBLIC _a_ROB
_a_ROB:
    DD ROBX_IMG - _team_anims
    DW 122, 89, 65, 89
    DD ROBBWSP - _team_anims

    PUBLIC _a_SCOTT
_a_SCOTT:
    DD SCOTTX_IMG - _team_anims
    DW 115, 97, 62, 96
    DD SCOTTBWSP - _team_anims


    PUBLIC _T_DFORDEN
_T_DFORDEN:
    DD T_DFORDEN_IMG - _team_anims
    DW 71, 89, 0, 0
    DD DMKTEAM_P - _team_anims
    
    PUBLIC _T_MICHIC
_T_MICHIC:
    DD T_MICHIC_IMG - _team_anims
    DW 82, 95, 0, 0
    DD TMKTEAM_P - _team_anims
    
    PUBLIC _T_JOHNV
_T_JOHNV:
    DD T_JOHNV_IMG - _team_anims
    DW 79, 65, 0, 0
    DD VMKTEAM_P - _team_anims
    
    PUBLIC _T_BERAN    
_T_BERAN:
    DD T_BERAN_IMG - _team_anims
    DW 86, 96, 0, 0
    DD BMKTEAM_P - _team_anims
    
    PUBLIC _T_ED
_T_ED:
    DD T_ED_IMG - _team_anims
    DW 88, 96, 0, 0
    DD EJMKTEAM_P - _team_anims
    
    PUBLIC _T_GOSKIE
_T_GOSKIE:
    DD T_GOSKIE_IMG - _team_anims
    DW 82, 95, 0, 0
    DD TMKTEAM_P - _team_anims
    
    PUBLIC _T_TOBIAS
_T_TOBIAS:
    DD T_TOBIAS_IMG - _team_anims
    DW 78, 90, 0, 0
    DD EJMKTEAM_P - _team_anims

_IMG:
    include MKDTEAM.IMG

_PAL:
    include MKDTEAM.PAL

END_BKGD
