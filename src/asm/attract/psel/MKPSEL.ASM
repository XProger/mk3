    include overlay.i

BEGIN_BKGD

    ALIGN 4
psel_MOD:
    SW 361,   279
    SW 1, psel_BLK - psel_MOD, psel_HDR - psel_MOD, psel_CLT - psel_MOD

psel_BLK:
    SW 24, 24, 64, 00000h, 0

    ALIGN 4
psel_HDR:
    SD img_psel - $
    SW 0, 0,   320,   240

psel_CLT:
    SD pal_psel - $

    PUBLIC _psel_module
_psel_module:
    SW 000h                 ; autoerase color
    SW 0                    ; initial _world y
    SW 0edh-32              ; ground y
    SW 0                    ; initial _worldx
    SW -050h                ; scroll left limit
    SW 0fffh                ; scroll right limit
    SD calla_return + scroll_no + dlists_psel
    SD psel_MOD - $
    SW 0ffe8h,0ffe8h
    SD FORCE_EXIT
    SD END_LIST


    ALIGN 4
ladder_MOD:
    SW 340,   259
    SW 7, ladder_BLK - ladder_MOD, ladder_HDR - ladder_MOD, ladder_CLT - ladder_MOD

ladder_BLK:
    SW   8,     9,    64, 00000h,     0
    SW   8,   173,    64, 00100h,     1
    SW  19,   166,    65, 00200h,     2
    SW  85,   193,    65, 00300h,     3
    SW 109,   183,    65, 00400h,     4
    SW 193,   154,    65, 00500h,     5
    SW 267,   134,    65, 00600h,     6

    ALIGN 4
ladder_HDR:
    SD img_sky - $
    SW 0, 0,   320,   164
    SD img_ground - $
    SW 0, 0,   320,    76
    SD img_ladder1 - $
    SW 0, 0,    22,    60
    SD img_ladder2 - $
    SW 0, 0,    10,    23
    SD img_ladder3 - $
    SW 0, 0,    23,    45
    SD img_ladder4 - $
    SW 0, 0,    35,    79
    SD img_ladder5 - $
    SW 0, 0,    49,   103

ladder_CLT:
    SD pal_sky - $
    SD pal_ground - $
    SD pal_ladder1 - $
    SD pal_ladder2 - $
    SD pal_ladder3 - $
    SD pal_ladder4 - $
    SD pal_ladder5 - $

    PUBLIC _ladder_module
_ladder_module:
    SW 0                ; autoerase color
    SW 000h             ; initial _world y
    SW 000h             ; ground y
    SW 000h             ; initial _worldx
    SW -0500h           ; scroll left limit
    SW 0500h            ; scroll right limit
    SD calla_return + scroll_no + dlists_ladder
    SD SKIP_BAKMOD      ; _baklst1 = lightning
    SD SKIP_BAKMOD      ; _baklst2 =
    SD SKIP_BAKMOD      ; _baklst3 =
    SD SKIP_BAKMOD      ; _baklst4 =
    SD SKIP_BAKMOD      ; _baklst5 =
    SD SKIP_BAKMOD      ; _baklst6 =
    SD ladder_MOD - $   ; _baklst7
    SW 0fff8h,0fff7h
    SD FORCE_EXIT
    SD END_LIST

    PUBLIC _ochar_picked_palettes
_ochar_picked_palettes:
    SD pal_hd_kano_d    - $
    SD pal_hd_sonya_d   - $
    SD pal_hd_jax_d     - $
    SD pal_hd_indian_d  - $
    SD pal_hd_subzero_d - $
    SD pal_hd_swat_d    - $
    SD pal_hd_lia_d     - $
    SD pal_hd_sektor_d  - $
    SD pal_hd_cyrax_d   - $
    SD pal_hd_lao_d     - $
    SD pal_hd_tusk_d    - $
    SD pal_hd_sheeva_d  - $
    SD pal_hd_shang_d   - $
    SD pal_hd_kang_d    - $
    SD pal_hd_smoke_d   - $
    SD pal_hd_motaro_d  - $
    SD pal_hd_shao_d    - $

    include MKPSEL.ANI
PAL
    include psel.pal
    include coin.pal
    include box.pal

    include hd_kano.pal
    include hd_kano_d.pal
    include hd_sonya.pal
    include hd_sonya_d.pal
    include hd_jax.pal
    include hd_jax_d.pal
    include hd_indian.pal
    include hd_indian_d.pal
    include hd_subzero.pal
    include hd_subzero_d.pal
    include hd_swat.pal
    include hd_swat_d.pal
    include hd_lia.pal
    include hd_lia_d.pal
    include hd_sektor.pal
    include hd_sektor_d.pal
    include hd_cyrax.pal
    include hd_cyrax_d.pal
    include hd_lao.pal
    include hd_lao_d.pal
    include hd_tusk.pal
    include hd_tusk_d.pal
    include hd_sheeva.pal
    include hd_sheeva_d.pal
    include hd_shang.pal
    include hd_shang_d.pal
    include hd_kang.pal
    include hd_kang_d.pal
    include hd_smoke.pal
    include hd_smoke_d.pal
    include hd_motaro.pal
    include hd_motaro_d.pal
    include hd_shao.pal
    include hd_shao_d.pal
    include hd_quest.pal
    include hd_flash.pal

    include brick1.pal
    include brick2.pal
    include upevil_a.pal
    include upevil_b.pal
    include txt_warrior.pal
    include txt_novice.pal
    include txt_master.pal

    include sky.pal
    include ground.pal
    include ladder1.pal
    include ladder2.pal
    include ladder3.pal
    include ladder4.pal
    include ladder5.pal

IMG
    include psel.img
    include coin1.img
    include coin2.img
    include coin3.img
    include coin4.img
    include coin5.img
    include coin6.img
    include coin7.img
    include coin8.img
    include coin9.img
    include box1.img
    include box2.img
    include box3.img
    include box4.img
    include box5.img
    include box6.img
    include box7.img
    include box8.img
    include box9.img
    include hd_kano.img
    include hd_sonya.img
    include hd_jax.img
    include hd_indian.img
    include hd_subzero.img
    include hd_swat.img
    include hd_lia.img
    include hd_sektor.img
    include hd_cyrax.img
    include hd_lao.img
    include hd_tusk.img
    include hd_sheeva.img
    include hd_shang.img
    include hd_kang.img
    include hd_smoke.img
    include hd_motaro.img
    include hd_shao.img
    include hd_quest.img
    include hd_flash.img

    include scursor.img
    include brick1.img
    include brick2.img
    include upevil_a.img
    include upevil_b.img
    include txt_warrior.img
    include txt_novice.img
    include txt_master.img

    include sky.img
    include ground.img
    include ladder1.img
    include ladder2.img
    include ladder3.img
    include ladder4.img
    include ladder5.img

END_BKGD
