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
    DD FINFITE1_IMG - fight_anims
    DW 136 ,  39 ,  0 ,   - 32
    DD   _MKFIGHT_P - fight_anims

    ALIGN 4
    PUBLIC _FINHIM1
_FINHIM1:
    DD FINHIM1_IMG - fight_anims
    DW 222 ,  35 ,  0 ,   - 61
    DD _MKFIGHT_P - fight_anims

    ALIGN 4
    PUBLIC _FINHER1
_FINHER1:
    DD FINHER1_IMG - fight_anims
    DW 227 ,  36 ,  0 ,   - 61
    DD  _MKFIGHT_P - fight_anims

    PUBLIC _MERCY_13
_MERCY_13:
    DD MERCY_13_IMG - fight_anims
    DW 126 ,  34 ,  64 ,   - 98
    DD   _MERCY_P - fight_anims

    ALIGN 4
wstar_p:
    DD  5
    DW  00000H , 07fffH , 07fffH , 07fffH , 07fffH

    PUBLIC _misc_anims
_misc_anims:
    ALIGN 4
    PUBLIC _smstar
_smstar:
    DD star_IMG - _misc_anims
    DW 1 , 1 , 0 , 0
    DD wstar_p - _misc_anims

    ALIGN 4
star_IMG:
    DB  0 , 0 , 0 , 0 , 1 , 1 , 1 , 1

    ALIGN 4
_PAL:
_MKFIGHT_P: 
    DD  32
    DW 00000H, 08000H, 00001H, 00003H, 00004H, 00005H, 00005H, 00007H, 00008H, 00009H
    DW 0042BH, 0042CH, 0042DH, 0042FH, 00437H, 00859H, 0109AH, 018DBH, 01CFBH, 0253CH
    DW 0295CH, 02D7CH, 035BDH, 03DFDH, 0463EH, 04E7EH, 05ADEH, 05EFEH, 0673FH, 06B5FH
    DW 077BFH, 07FFFH

    ALIGN 4
_MERCY_P: 
    DD 64
    DW 00000H, 00253H, 0016CH, 04B6CH, 02F57H, 04393H, 03359H, 02737H, 00A94H, 05306H
    DW 02733H, 03B2CH, 03714H, 0470CH, 032F4H, 016F3H, 042ECH, 00EB3H, 036ACH, 046A6H
    DW 0268CH, 03E86H, 0326CH, 02A2CH, 03626H, 02A06H, 035C4H, 025A6H, 01D86H, 02166H
    DW 04600H, 04600H, 041E0H, 039A0H, 03160H, 02D40H, 00673H, 02718H, 02273H, 0058CH
    DW 00233H, 07BDCH, 077B9H, 07395H, 04620H, 05EE6H, 05AC5H, 0672CH, 05AC4H, 05282H
    DW 04620H, 05EE8H, 04620H, 05282H, 04A44H, 04200H, 04622H, 04200H, 03DE2H, 039C0H
    DW 035A2H, 03180H, 02942H, 08000H

_IMG:
    include chars\intros\fight\mkbfghtf.img
    include chars\intros\finhim\mkbhimf.img
    include chars\intros\finher\mkbherf.img
    include chars\intros\mercy\mercyf.img


END_CHAR
