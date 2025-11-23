;******************************************************************************
; File: mkfight.s
;
; By: David Schwartz
;
; Date: Jan 1995
;
; (C) Williams Entertainment
;
; Mortal Kombat III fight Animation Textures
;******************************************************************************/

    include overlay.i

BEGIN_CHAR

    PUBLIC _fight_fx_anims
_fight_fx_anims:

    ALIGN 4
fight_anims:
    PUBLIC _FINFITE1
_FINFITE1:
    SD FINFITE1_IMG - fight_anims
    SW 136 ,  39 ,  0 ,   - 32
    SD _MKFIGHT_P - fight_anims

    ALIGN 4
    PUBLIC _FINHIM1
_FINHIM1:
    SD FINHIM1_IMG - fight_anims
    SW 222 ,  35 ,  0 ,   - 61
    SD _MKFIGHT_P - fight_anims

    ALIGN 4
    PUBLIC _FINHER1
_FINHER1:
    SD FINHER1_IMG - fight_anims
    SW 227 ,  36 ,  0 ,   - 61
    SD _MKFIGHT_P - fight_anims

    PUBLIC _MERCY_13
_MERCY_13:
    SD MERCY_13_IMG - fight_anims
    SW 126 ,  34 ,  64 ,   - 98
    SD _MERCY_P - fight_anims

    ALIGN 4
wstar_p:
    SD 5
    SW 00000H , 07fffH , 07fffH , 07fffH , 07fffH

    PUBLIC _misc_anims
_misc_anims:
    ALIGN 4
    PUBLIC _smstar
_smstar:
    SD star_IMG - _misc_anims
    SW 1 , 1 , 0 , 0
    SD wstar_p - _misc_anims

    ALIGN 4
star_IMG:
    SB 0 , 0 , 0 , 0 , 1 , 1 , 1 , 1

    ALIGN 4
_PAL:
_MKFIGHT_P: 
    SD 32
    SW 00000H, 08000H, 00001H, 00003H, 00004H, 00005H, 00005H, 00007H, 00008H, 00009H
    SW 0042BH, 0042CH, 0042DH, 0042FH, 00437H, 00859H, 0109AH, 018DBH, 01CFBH, 0253CH
    SW 0295CH, 02D7CH, 035BDH, 03DFDH, 0463EH, 04E7EH, 05ADEH, 05EFEH, 0673FH, 06B5FH
    SW 077BFH, 07FFFH

    ALIGN 4
_MERCY_P: 
    SD 64
    SW 00000H, 00253H, 0016CH, 04B6CH, 02F57H, 04393H, 03359H, 02737H, 00A94H, 05306H
    SW 02733H, 03B2CH, 03714H, 0470CH, 032F4H, 016F3H, 042ECH, 00EB3H, 036ACH, 046A6H
    SW 0268CH, 03E86H, 0326CH, 02A2CH, 03626H, 02A06H, 035C4H, 025A6H, 01D86H, 02166H
    SW 04600H, 04600H, 041E0H, 039A0H, 03160H, 02D40H, 00673H, 02718H, 02273H, 0058CH
    SW 00233H, 07BDCH, 077B9H, 07395H, 04620H, 05EE6H, 05AC5H, 0672CH, 05AC4H, 05282H
    SW 04620H, 05EE8H, 04620H, 05282H, 04A44H, 04200H, 04622H, 04200H, 03DE2H, 039C0H
    SW 035A2H, 03180H, 02942H, 08000H

_IMG:
    include chars\intros\fight\mkbfghtf.img
    include chars\intros\finhim\mkbhimf.img
    include chars\intros\finher\mkbherf.img
    include chars\intros\mercy\mercyf.img


END_CHAR
