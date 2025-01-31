;******************************************************************************
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III Hidden Game Textures
;******************************************************************************/

    include overlay.i

BEGIN_BKGD

    ALIGN 4
    PUBLIC _hidden_anims
_hidden_anims:

    PUBLIC _expld1
_expld1:
    DD expld1_IMG - _hidden_anims
    DW 12, 11, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld2
_expld2:
    DD expld2_IMG - _hidden_anims
    DW 16, 21, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld3
_expld3:
    DD expld3_IMG - _hidden_anims
    DW 16, 21, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld4
_expld4:
    DD expld4_IMG - _hidden_anims
    DW 16, 21, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld5
_expld5:
    DD expld5_IMG - _hidden_anims
    DW 16, 20, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld6
_expld6:
    DD expld6_IMG - _hidden_anims
    DW 10, 10, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld7
_expld7:
    DD expld7_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD expldp3 - _hidden_anims

    PUBLIC _expld8
_expld8:
    DD expld8_IMG - _hidden_anims
    DW 11, 11, 0, 0

    PUBLIC _ship1
_ship1:
    DD ship1_IMG - _hidden_anims
    DW 14, 21, 0, 0
    DD shipp1 - _hidden_anims

    PUBLIC _ship2
_ship2:
    DD ship2_IMG - _hidden_anims
    DW 14, 21, 0, 0
    DD shipp1 - _hidden_anims

    PUBLIC _ship3
_ship3:
    DD ship3_IMG - _hidden_anims
    DW 15, 15, 0, 0
    DD shipp1 - _hidden_anims

    PUBLIC _ship4
_ship4:
    DD ship4_IMG - _hidden_anims
    DW 15, 15, 0, 0
    DD shipp1 - _hidden_anims

    PUBLIC _enemy1
_enemy1:
    DD enemy1_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy2
_enemy2:
    DD enemy2_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy3
_enemy3:
    DD enemy3_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy4
_enemy4:
    DD enemy4_IMG - _hidden_anims
    DW 8, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy5
_enemy5:
    DD enemy5_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy6
_enemy6:
    DD enemy6_IMG - _hidden_anims
    DW 11, 8, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy7
_enemy7:
    DD enemy7_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy8
_enemy8:
    DD enemy8_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy9
_enemy9:
    DD enemy9_IMG - _hidden_anims
    DW 11, 11, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _enemy10
_enemy10:
    DD enemy10_IMG - _hidden_anims
    DW 11, 8, 0, 0
    DD enemyp - _hidden_anims

    PUBLIC _star
_star:
    DD _star_IMG - _hidden_anims
    DW 1,1,0,0
    DD _star_p - _hidden_anims

_IMG:
    include BKGDMARK.IMG

_PAL:
    include BKGDMARK.PAL

END_BKGD
