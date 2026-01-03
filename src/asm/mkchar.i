;****************************************
;** MUST MATCH DEFINITIONS IN mkutil.h **
;****************************************
ani_jump            equ 1       ; animation script "jump" command
ani_flip            equ 2       ; animation script "flip" command
ani_adjustx         equ 3       ; animation script "adjust x" command
ani_adjustxy        equ 4       ; animation script "adjust xy" command
ani_nosleep         equ 5       ; animation script "skip sleep" command
ani_calla           equ 6       ; animation script call routine (next long)
ani_sound           equ 7       ; animation script make a sound call
ani_ochar_jump      equ 8       ; animation script ochar conditional jump
ani_flip_v          equ 9       ; animation script vertical flip
ani_offset_xy       equ 10      ; animation script offset xy
ani_sladd           equ 11      ; animation script add slave
ani_slani           equ 12      ; animation script slave animate
ani_swpal           equ 13      ; animation script switch to next img pal
ani_slani_sleep     equ 14      ; animation script slave animate then sleep
ani_ochar_sound     equ 15      ; animation script player char sound
ani_lastcom         equ 15      ; last animation command

;calla codes index, must match in mkani.h
;JAX
sweep_sounds        equ 1
lineup_number_2     equ 2

;INDIAN
delete_slave        equ 3

;TUSK
rsnd_big_whoosh     equ 4       ; unused

;SONYA
player_normpal      equ 5
sans_repell_3       equ 6
sonya_zap_pal       equ 7
rsnd_footstep       equ 8

;LIU KANG
air_dragon          equ 9
lower_dragon        equ 10

;LIA
slave_inviso        equ 11
slave_viso          equ 12
new_float_ani       equ 13

;ROBO1 ROBO2
shock_init          equ 14
stun_speed_3        equ 15
stun_speed_6        equ 16
shock_check         equ 17
set_a10_to_him      equ 18
set_a10_to_slave    equ 19

;SWAT
stsw_sound          equ 20

;SHANG
st_tumble_sound     equ 21
morph_swpal         equ 22

;MOTARO
motaro_leg_stance   equ 23

rsnd_stab           equ 24
rsnd_whoosh         equ 25
rsnd_big_block      equ 26
camp_fire_sound     equ 27
beep_sound          equ 28
robo_laugh_sound    equ 29

;Shao
sk_ray1             equ 30
sk_ray2             equ 31
sk_ray3             equ 32
