    include overlay.i

BEGIN_CHAR

    PUBLIC pal_bar_count
    PUBLIC pal_bar_names
    PUBLIC pal_bar_medal
    PUBLIC pal_bar_power
    PUBLIC pal_blood
    PUBLIC pal_blood_smdrip
    PUBLIC pal_blood_xpd
    PUBLIC pal_flash1
    PUBLIC pal_flash2
    PUBLIC pal_flash3
    PUBLIC pal_fight_a
    PUBLIC pal_fight_b
    PUBLIC pal_mercy_a
    PUBLIC pal_mercy_b
    PUBLIC pal_white
    PUBLIC pal_yellow
    PUBLIC pal_red
    PUBLIC pal_bpal_black
    PUBLIC pal_bpal_white

    PUBLIC img_bar_combo
    PUBLIC img_bar_count
    PUBLIC img_bar_fill
    PUBLIC img_bar_info
    PUBLIC img_bar_medal
    PUBLIC img_bar_names
    PUBLIC img_bar_power
    PUBLIC img_font

    PUBLIC ochar_blood_pals
ochar_blood_pals:
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_oil          - $
    SD pal_oil          - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_she          - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_oil          - $
    SD pal_she          - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $
    SD pal_blood        - $

    PUBLIC ochar_xpd_pals
ochar_xpd_pals:
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_oil_xpd      - $
    SD pal_oil_xpd      - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_she_xpd      - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_oil_xpd      - $
    SD pal_she_xpd      - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $
    SD pal_blood_xpd    - $

    PUBLIC ochar_smdrip_pals
ochar_smdrip_pals:
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_oil_smdrip   - $
    SD pal_oil_smdrip   - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_she_smdrip   - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_oil_smdrip   - $
    SD pal_she_smdrip   - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $
    SD pal_blood_smdrip - $

ANI
    include mkbgname.ani
    include mkblood.ani
    include mkexp.ani
    include mkfight.ani
    include mktext.ani

PAL
    include common.pal

IMG
    include common.img

END_CHAR
