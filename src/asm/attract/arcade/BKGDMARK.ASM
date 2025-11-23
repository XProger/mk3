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
    SD expld1_IMG - _hidden_anims
    SW 12, 11, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld2
_expld2:
    SD expld2_IMG - _hidden_anims
    SW 16, 21, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld3
_expld3:
    SD expld3_IMG - _hidden_anims
    SW 16, 21, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld4
_expld4:
    SD expld4_IMG - _hidden_anims
    SW 16, 21, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld5
_expld5:
    SD expld5_IMG - _hidden_anims
    SW 16, 20, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld6
_expld6:
    SD expld6_IMG - _hidden_anims
    SW 10, 10, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld7
_expld7:
    SD expld7_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD expldp3 - _hidden_anims

    PUBLIC _expld8
_expld8:
    SD expld8_IMG - _hidden_anims
    SW 11, 11, 0, 0

    PUBLIC _ship1
_ship1:
    SD ship1_IMG - _hidden_anims
    SW 14, 21, 0, 0
    SD shipp1 - _hidden_anims

    PUBLIC _ship2
_ship2:
    SD ship2_IMG - _hidden_anims
    SW 14, 21, 0, 0
    SD shipp1 - _hidden_anims

    PUBLIC _ship3
_ship3:
    SD ship3_IMG - _hidden_anims
    SW 15, 15, 0, 0
    SD shipp1 - _hidden_anims

    PUBLIC _ship4
_ship4:
    SD ship4_IMG - _hidden_anims
    SW 15, 15, 0, 0
    SD shipp1 - _hidden_anims

    PUBLIC _enemy1
_enemy1:
    SD enemy1_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy2
_enemy2:
    SD enemy2_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy3
_enemy3:
    SD enemy3_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy4
_enemy4:
    SD enemy4_IMG - _hidden_anims
    SW 8, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy5
_enemy5:
    SD enemy5_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy6
_enemy6:
    SD enemy6_IMG - _hidden_anims
    SW 11, 8, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy7
_enemy7:
    SD enemy7_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy8
_enemy8:
    SD enemy8_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy9
_enemy9:
    SD enemy9_IMG - _hidden_anims
    SW 11, 11, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _enemy10
_enemy10:
    SD enemy10_IMG - _hidden_anims
    SW 11, 8, 0, 0
    SD enemyp - _hidden_anims

    PUBLIC _star
_star:
    SD _star_IMG - _hidden_anims
    SW 1,1,0,0
    SD _star_p - _hidden_anims

_IMG:
    include BKGDMARK.IMG

_PAL:
    include BKGDMARK.PAL

END_BKGD
