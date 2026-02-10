    include overlay.i

BEGIN_BKGD

    ALIGN 4
    PUBLIC _character_sel_anitabs
_character_sel_anitabs:
    SD _kano_panitab1   - _character_sel_anitabs
    SD _sonya_panitab1  - _character_sel_anitabs
    SD _jax_panitab1    - _character_sel_anitabs
    SD _ind_panitab1    - _character_sel_anitabs
    SD _sz_panitab1     - _character_sel_anitabs
    SD _swat_panitab1   - _character_sel_anitabs
    SD _lia_panitab1    - _character_sel_anitabs
    SD _robo1_panitab1  - _character_sel_anitabs
    SD _robo2_panitab1  - _character_sel_anitabs
    SD _lao_panitab1    - _character_sel_anitabs
    SD _tusk_panitab1   - _character_sel_anitabs
    SD _sg_panitab1     - _character_sel_anitabs
    SD _st_panitab1     - _character_sel_anitabs
    SD _lk_panitab1     - _character_sel_anitabs
    SD _robo1_panitab1  - _character_sel_anitabs

    PUBLIC _character_sel_pals
_character_sel_pals:
    SD pal_kano_a       - _character_sel_pals
    SD pal_sonya_a      - _character_sel_pals
    SD pal_jax_a        - _character_sel_pals
    SD pal_indian_a     - _character_sel_pals
    SD pal_subzero_a    - _character_sel_pals
    SD pal_swat_a       - _character_sel_pals
    SD pal_lia_a        - _character_sel_pals
    SD pal_sektor_a     - _character_sel_pals
    SD pal_cyrax_a      - _character_sel_pals
    SD pal_lao_a        - _character_sel_pals
    SD pal_tusk_a       - _character_sel_pals
    SD pal_sheeva_a     - _character_sel_pals
    SD pal_shang_a      - _character_sel_pals
    SD pal_kang_a       - _character_sel_pals
    SD pal_smoke_a      - _character_sel_pals

    include kano.ani
    include sonya.ani
    include jax.ani
    include indian.ani
    include subzero.ani
    include swat.ani
    include lia.ani
    include sektor.ani
    include cyrax.ani
    include lao.ani
    include tusk.ani
    include sheeva.ani
    include shang.ani
    include kang.ani

PAL
    include kano.pal
    include sonya.pal
    include jax.pal
    include indian.pal
    include subzero.pal
    include swat.pal
    include lia.pal
    include sektor.pal
    include cyrax.pal
    include lao.pal
    include tusk.pal
    include sheeva.pal
    include shang.pal
    include kang.pal
    include smoke.pal
    
    include blast.pal
    include flame.pal
    include glow.pal

IMG
    include kano.img
    include sonya.img
    include jax.img
    include indian.img
    include subzero.img
    include swat.img
    include lia.img
    include sektor.img
    include cyrax.img
    include lao.img
    include tusk.img
    include sheeva.img
    include shang.img
    include kang.img

    include blast.img
    include flame.img
    include glow.img

END_BKGD
