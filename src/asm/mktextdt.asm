;******************************************************************************
; File: mktextdt.s
;
; By: David Schwartz
;
; Date: Dec 1994
;
; (C) Williams Entertainment
;
; Mortal Kombat III Text Data
;******************************************************************************/

SD EQU DD
SW EQU DW
SB EQU DB

; names
ft_kano             equ 0
ft_sonya            equ 1
ft_jax              equ 2
ft_indian           equ 3
ft_subzero          equ 4
ft_swat             equ 5
ft_lia              equ 6
ft_robo1            equ 7
ft_robo2            equ 8
ft_lao              equ 9
ft_tusk             equ 10
ft_sg               equ 11        ; she goro
ft_st               equ 12        ; shang tsu
ft_lk               equ 13        ; liu kang
ft_smoke            equ 14
ft_motaro           equ 15
ft_sk               equ 16
ft_noob             equ 17

; FONT INFO
FONT15              equ 0         ; 15 pt italic
FONT7               equ 1         ; 7 pt italic
FONT7N              equ 2         ; 7 pt normal

; TEXT ROUTINES
STRCNRMOS           equ 0
STRCNRMOS_SCR       equ 1
STRLNRMOS_SCR       equ 2
STRRNRMOS_SCR       equ 3
STRCNRMO_SCR        equ 4
STRLNRMO_SCR        equ 5
STRRNRMO_SCR        equ 6

; FLASH STUFF
END_STUFF           equ 00000h
RGB_BLACK           equ 08000h
RGB_RED             equ 0001fh
RGB_BLUE            equ 07c00h
RGB_WHITE           equ 07fffh
RGB_GREY            equ 00636h
RGB_YELLOW          equ 003ffh
RGB_GREEN           equ 00380h
RGB_DARK_BLUE       equ 05000h

	include mkchar.i
	include mkbkgd.i

	EXTRN	_bpal_black_P:DWORD
	EXTRN	_bpal_white_P:DWORD
	EXTRN	_bpal_flash1_P:DWORD
	EXTRN	_bpal_flash2_P:DWORD
	EXTRN	_bpal_flash3_P:DWORD
	EXTRN	_WHITE_p:DWORD

	_DATA SEGMENT PARA PUBLIC USE32 'DATA'
;
; KEEP PALETTE FROM BEING NTSC CORRECTED, MAKES THIS LOOK UGLY IF IT IS
;
	ALIGN 4
	PUBLIC _YELLOW_p
_YELLOW_p:
	SD 16
	SW 00000h, 08000h, 00210h, 00231h, 00252h, 00294h, 002B5h, 002D6h, 002F7h, 00318h
	SW 00339h, 0035Ah, 0039Ch, 003BDh, 003DEh, 003FFh

;public on
;*************************************************
;buyin text, mkbuyin.c
;*************************************************
	ALIGN 4
PUBLIC _pf_credit_info1
_pf_credit_info1:
	SW FONT7N,2,84,200
	SD _WHITE_p
	SW STRCNRMOS,0
	SB "KREDITS %d",0

	ALIGN 4
PUBLIC _pf_credit_info2
_pf_credit_info2:
	SW FONT7N,2,244,200
	SD _WHITE_p
	SW STRCNRMOS,0
	SB "KREDITS %d",0

	ALIGN 4
PUBLIC _pf_player1
_pf_player1:
	SW FONT7N,2,84,143+12
	SD _WHITE_p
	SW STRCNRMOS,0
	SB "PLAYER 1",0

	ALIGN 4
PUBLIC _pf_player2
_pf_player2:
	SW FONT7N,2,244,143+12
	SD _WHITE_p
	SW STRCNRMOS,0
	SB "PLAYER 2",0

	ALIGN 4
PUBLIC _pf_pmessage
_pf_pmessage:
	SW FONT15,0,14,82
	SD _WHITE_p
	SW STRCNRMOS,0
	SB 0

PUBLIC _txt_prepare
_txt_prepare:
	SB "PREPARE",13
	SB "FOR YOUR",13
	SB "NEXT",13
	SB "CHALLENGE",0

PUBLIC _txt_start_to_continue
_txt_start_to_continue:
	SB "PRESS START",13
	SB "TO KONTINUE"
	SB 0

	ALIGN 4
PUBLIC _txt_press_join
_txt_press_join:
	SB "PRESS START",13
	SB "TO",13
	SB "JOIN IN"
	SB 0

	ALIGN 4
PUBLIC _txt_insert_start
_txt_insert_start:
	SB 13,"GAME OVER",13,0
	SB "INSERT KOIN",13
	SB "TO",13
	SB "JOIN IN"
	SB 0

	ALIGN 4
PUBLIC _txt_1_coin
_txt_1_coin:
	SB "1 KREDIT",13
	SB "TO KONTINUE",0

	ALIGN 4
PUBLIC _txt_2_coins
_txt_2_coins:
	SB "2 KREDITS",13
	SB "TO KONTINUE",0

	ALIGN 4
PUBLIC _txt_x_coins
_txt_x_coins:
	SB "INSERT KOIN",13
	SB "TO KONTINUE",0

	ALIGN 4
PUBLIC _txt_press_start
_txt_press_start:
	SB "PRESS",13
	SB "START"
	SB 0

	ALIGN 4
PUBLIC _txt_insert_coin
_txt_insert_coin:
	SB "INSERT KOIN",0

	ALIGN 4
PUBLIC _fl_num
_fl_num:
	SD _bpal_flash2_P
	SW 6
	SW RGB_RED
	SW RGB_WHITE
	SW END_STUFF

;*************************************************
; main text, mkmain.c
;*************************************************
	ALIGN 4
PUBLIC _pf_round_num
_pf_round_num:
	SW FONT15,0ffffh,160,75
	SD _WHITE_p
	SW STRCNRMOS_SCR,0
	SB "ROUND %d",0

	ALIGN 4
PUBLIC _fl_entered
_fl_entered:
	SD _bpal_flash1_P
	SW 4
	SW RGB_BLUE
	SW 0ffffh
	SW END_STUFF

	ALIGN 4
PUBLIC _fl_finish
_fl_finish:
	SD _bpal_flash1_P
	SW 4
	SW 0ffffh
	SW RGB_RED
	SW END_STUFF


	ALIGN 4
PUBLIC _pf_entered
_pf_entered:
	SW FONT15,0,320/2,040h
	SD _bpal_flash1_P
	SW STRCNRMOS_SCR,0
	SB 0

;*************************************************
; text, mktext.c
;*************************************************
	ALIGN 4
PUBLIC _pf_15point
_pf_15point:
	SW FONT15,0ffffh,0,0
	SD _WHITE_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_15point_soff
_pf_15point_soff:
	SW FONT15,00h,0,0
	SD _WHITE_p
	SW STRCNRMO_SCR,0
	SB 0



	ALIGN 4
PUBLIC _pf_7point
_pf_7point:
	SW FONT7N,2,0,0
	SD _WHITE_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
public _pf_7point_soff
_pf_7point_soff:
	SW FONT7N,2,0,0
	SD _WHITE_p
	SW STRCNRMO_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_dave_smallc_soff
_pf_dave_smallc_soff:
	SW FONT7,00h,0,0
	SD _WHITE_p
	SW STRCNRMO_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_dave_smallc
_pf_dave_smallc:
	SW FONT7,00h,0,0
	SD _WHITE_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_dave_smallr
_pf_dave_smallr:
	SW FONT7,0ffffh,0,0
	SD _WHITE_p
	SW STRRNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_dave_smalll
_pf_dave_smalll:
	SW FONT7,0ffffh,0,0
	SD _WHITE_p
	SW STRLNRMOS_SCR,0
	SB 0

;*************************************************
; player select text, mksel.c
;*************************************************
	ALIGN 4
PUBLIC _fl_cursor1
_fl_cursor1:
	SD _bpal_flash1_P
	SW 4
	SW 001E0h ; %0000000111100000
	SW 002E0h ; %0000001111100000
	SW END_STUFF

	ALIGN 4
PUBLIC _fl_cursor2
_fl_cursor2:
	SD _bpal_flash2_P
	SW 4
	SW 0Fh ; %0000000000001111
	SW 01Fh ; %0000000000011111
	SW END_STUFF

	ALIGN 4
PUBLIC _fl_auto
_fl_auto:
	SD _bpal_flash3_P
	SD 4
	SW RGB_BLUE
	SW 0ffffh
	SW END_STUFF

	ALIGN 4
PUBLIC _pf_auto_msg_1
_pf_auto_msg_1:
	SW FONT7N,2,26,68
	SD _bpal_flash3_P
	SW STRCNRMOS_SCR,0
	SB "RANDOM",13,"SELECT",0

	ALIGN 4
PUBLIC _pf_auto_msg_2
_pf_auto_msg_2:
	SW FONT7N,2,290,68
	SD _bpal_flash3_P
	SW STRCNRMOS_SCR,0
	SB "RANDOM",13,"SELECT",0

	ALIGN 4
PUBLIC _pf_bk_setup
_pf_bk_setup:
	SW FONT7N,2,160,214
	SD _YELLOW_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_iar_num
_pf_iar_num:
	SW FONT7N,2,38,54
	SD _YELLOW_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _pf_new_champ
_pf_new_champ:
	SW FONT7N,2,160,54
	SD _YELLOW_p
	SW STRCNRMOS_SCR,0
	SB 0

	ALIGN 4
PUBLIC _coin_mess
_coin_mess:
	SW FONT7,1,160,198
	SD _YELLOW_p
	SW STRCNRMOS,0
	SB 0

	ALIGN 4
PUBLIC buyin_coin_mess
buyin_coin_mess:
	SW FONT7,1,160,198
	SD _YELLOW_p
	SW STRCNRMOS,0
	SB 0

	ALIGN 4
PUBLIC _txt_p1_entered
_txt_p1_entered:
	SB "PLAYER 1 HAS ENTERED",13,"THE TOURNAMENT !"

	ALIGN 4
PUBLIC _txt_p2_entered
_txt_p2_entered:
	SB "PLAYER 2 HAS ENTERED",13,"THE TOURNAMENT !"


;*************************************************
; round intro messages, mkr1.asm
;*************************************************
	ALIGN 4
PUBLIC _fl_r1
_fl_r1:
	SD _bpal_white_P
	SW 4
	SW RGB_BLUE
	SW 0ffffh
	SW END_STUFF

;*************************************************
; attract mode, amode
;*************************************************
	ALIGN 4
PUBLIC _txt_quote1
_txt_quote1:
	SB "THERE IS NO KNOWLEDGE THAT IS NOT POWER",0

	ALIGN 4
PUBLIC _txt_quote2
_txt_quote2:
	SB "YOU KNOW, THATS THE THING",0

	ALIGN 4
PUBLIC _txt_quote3
_txt_quote3:
	SB "THE MEEK SHALL INHERIT THE EARTH",0

	ALIGN 4
PUBLIC _txt_quote4
_txt_quote4:
	SB "IMAGINATION IS MORE IMPORTANT",13,"THAN KNOWLEDGE",0

	ALIGN 4
PUBLIC _txt_space_game_intro
_txt_space_game_intro:
	SB "YOU HAVE BEEN TRANSPORTED",13
	SB "TO ANOTHER REALM",13,13
	SB "A REALM WHERE NEITHER",13
	SB "THE EARTH WARRIORS",13
	SB "NOR SHAO KAHN HAVE ANY CONTROL",13,13
	SB "BEWARE THE REALM OF",13
	SB "RELLIM OHCANEP",0


; Ending Stuff (MKEND.C)
	ALIGN 4
PUBLIC _txt_smoke1
_txt_smoke1:
	 SB "ENTER",13,"THE ULTIMATE KOMBAT KODE",0


	ALIGN 4
PUBLIC _end_winner_text
_end_winner_text:
	SD _txt_victory1
	SD _txt_victory2

	ALIGN 4
PUBLIC _txt_victory1
_txt_victory1:
	SB "SHAO KAHN IS NO MORE",0

	ALIGN 4
PUBLIC _txt_victory2
_txt_victory2:
	SB "YOU ARE THE MK3",13
	SB "CHAMPION",0

	ALIGN 4
PUBLIC _pf_rise
_pf_rise:
	SW FONT15,0ffffh,160,240
	SD _WHITE_p
	SW STRCNRMOS_SCR,0
	SB 0

;*********************************
	ALIGN 4
PUBLIC _txt_execs
_txt_execs:
	SB "EXECUTIVE PRODUCERS",13,13
	SB "NEIL NICASTRO",13
	SB "KEN FEDESNA",13
	SB "PAUL DUSSAULT",13
	SB "JOHN ROWE",13
	SB "MIKE ABBOT",13
	SB "KEVIN LYDY",13,13,0

;	CNOP 0,4
;txt_dcs
;	SB "WILLIAMS AUDIO SOUND SYSTEM:",13
;	SB "SCOTT PATTERSON",13,13,0

	ALIGN 4
PUBLIC _txt_ssr
_txt_ssr:
	SB "STEVE RITCHIE",13,"AS",13,"THE VOICE OF SHAO KAHN",13,0

	ALIGN 4
PUBLIC _txt_voices
_txt_voices:
	SB "GRUNTS, SCREAMS, GROANS AND GIBBERISH",13,13
	SB "JON HEY",13
	SB "PEG BURR",13
	SB "DAN FORDEN",13
	SB "ANN MAZZA",13
	SB "VINCE PONTARELLI",13
	SB "ED BOON",13,13,0

	ALIGN 4
PUBLIC _txt_scea
_txt_scea:
	SB "SCEA PRODUCER",13,13
	SB "PERRY RODGERS",13,13,0

	ALIGN 4
PUBLIC _txt_thanx_alot
_txt_thanx_alot:
	SB "MANY THANKS GO TO",13,13
	SB "ED BOON",13,13
	SB "JOHN TOBIAS",13,13
	SB "DAN FORDEN",13,13
	SB "TOM BOYD",13,13
	SB "ANGUS GUSCHWAN",13,13
	SB "PETER CLARK",13,13
	SB "KERRY",13,13,0

	ALIGN 4
PUBLIC _txt_testers
_txt_testers:
	SB "UNBEATABLE KOMBAT MASTERS",13,"(GAME TESTERS)",13,13
	SB "BRIAN JOHNSON",13
	SB "WILL SHEN",13
	SB "TIM HEYDELAAR",13
	SB "JOHN STOOKEY",13
	SB "STEVE KRAMER",13
	SB "DANNY LEWIS",13
	SB "RANDY ESTRELLA",13
	SB "EDDIE FERRIER",13
	SB "MIKE VINIKOUR",13,13,0

PUBLIC _txt_mk3_design
_txt_mk3_design:
	SB "MK3 DESIGN TEAM",13,13
	SB "ED BOON",13
	SB "JOHN TOBIAS",13
	SB "STEVE BERAN",13
	SB "DAN FORDEN",13
	SB "TONY GOSKIE",13
	SB "DAVE MICHICICH",13
	SB "JOHN VOGEL",13,13,0

;high score stuff (mkhstd.h)
	ALIGN 4
PUBLIC _txt_p1_enter
_txt_p1_enter:
	SB "PLAYER 1",13
	SB "INCREDIBLE WINNING STREAK",0

	ALIGN 4
PUBLIC _txt_p2_enter
_txt_p2_enter:
	SB "PLAYER 2",13
	SB "INCREDIBLE WINNING STREAK",0

	ALIGN 4
PUBLIC _txt_enter_your
_txt_enter_your:
	SB "ENTER YOUR INITIALS",13
	SB "TO BECOME IMMORTALIZED",0

	ALIGN 4
PUBLIC _txt_gods
_txt_gods:
	SB "YOU HAVE PROVEN TO BE THE SUPREME",13
	SB "MORTAL KOMBAT WARRIOR. THE ELDER",13
	SB "GODS NOW DESCEND UPON YOUR WORLD TO",13
	SB "GRANT YOU ETERNAL POWER.",13,13,0
	SB "MORE KOMBAT . . . . WINTER OF 96",0

	ALIGN 4
PUBLIC _pf_dave_smalll_soff
_pf_dave_smalll_soff:
	SW FONT7,00h,8,16
	SD _WHITE_p
	SW STRLNRMO_SCR,0
	SB 0


	ALIGN 4
PUBLIC _pf_dave_smallr_soff
_pf_dave_smallr_soff:
	SW FONT7,00h,8,16
	SD _WHITE_p
	SW STRRNRMO_SCR,0
	SB 0


	ALIGN 4
PUBLIC _txt_rank_wiar
_txt_rank_wiar:
	SB "%d  WINS IN A ROW",13,0

;ending stuff
	ALIGN 4
PUBLIC _txt_david
_txt_david:
	SB "DAVID SCHWARTZ",13,"SOFTWARE",0

	ALIGN 4
PUBLIC _txt_greg
_txt_greg:
	SB "GREG MILLER",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_markm
_txt_markm:
	SB "MARK MAY",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_markg
_txt_markg:
	SB "MARK GUIDARELLI",13,"ART TOOLS",0

	ALIGN 4
PUBLIC _txt_scott
_txt_scott:
	SB "SCOTT PATTERSON",13,"WILLIAMS AUDIO SOUND SYSTEM",0

	ALIGN 4
PUBLIC _txt_rob
_txt_rob:
	SB "ROB ATESALP",13,"SOUND",0

	ALIGN 4
PUBLIC _txt_ed
_txt_ed:
	SB "ED BOON",13,"SOFTWARE",0

	ALIGN 4
PUBLIC _txt_johnt
_txt_johnt:
	SB "JOHN TOBIAS",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_steve
_txt_steve:
	SB "STEVE BERAN",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_dan
_txt_dan:
	SB "DAN FORDEN",13,"SOUNDS AND MUSIC",0

	ALIGN 4
PUBLIC _txt_tonyg
_txt_tonyg:
	SB "TONY GOSKIE",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_dave
_txt_dave:
	SB "DAVE MICHICICH",13,"GRAPHICS",0

	ALIGN 4
PUBLIC _txt_johnv
_txt_johnv:
	SB "JOHN VOGEL",13,"GRAPHICS",0

;cast table
	ALIGN 4
PUBLIC _cast_table
_cast_table:
	SD _txt_rich		; name
	SW 160,020h			; position
	SD 0				; terminate names
	SW ft_kano,90		; character & x pos
	SW ft_tusk,230

	SD _txt_kerri
	SW 80,020h
	SD _txt_johnp
	SW 240,020h
	SD 0
	SW ft_sonya,86		; character & x pos
	SW ft_jax,238

	SD _txt_tony
	SW 80,020h
	SD _txt_mike
	SW 240,020h
	SD 0
	SW ft_lao,86		; character & x pos
	SW ft_swat,236

	SD _txt_sal1		; name
	SW 160,020h			; position
	SD 0				; terminate names
	SW ft_indian,86		; character & x pos
	SW ft_robo1,246

	SD _txt_turk		; name
	SW 160,020h			; position
	SD 0				; terminate names
	SW ft_subzero,86		; character & x pos
	SW ft_st,230

	SD _txt_lia
	SW 80,020h
	SD _txt_wong
	SW 240,020h
	SD 0
	SW ft_lia,70		; character & x pos
	SW ft_lk,234

	SD _txt_sal2		; name
	SW 160,020h			; position
	SD 0				; terminate names
	SW ft_robo2,74		; character & x pos
	SW ft_smoke,230

	SD _txt_brian		; name
	SW 160,020h			; position
	SD 0				; terminate names
	SW ft_sk,160		; character & x pos
	SW 0ffffh,0

	SD 0				; terminate cast list



	ALIGN 4
PUBLIC _txt_rich
_txt_rich:
	SB "RICHARD DIVIZIO",13,"AS",13,"KANO AND KABAL",0

	ALIGN 4
PUBLIC _txt_kerri
_txt_kerri:
	SB "KERRI HOSKINS",13,"AS",13,"SONYA",0

	ALIGN 4
PUBLIC _txt_johnp
_txt_johnp:
	SB "JOHN PARRISH",13,"AS",13,"JAX",0

	ALIGN 4
PUBLIC _txt_tony
_txt_tony:
	SB "TONY MARQUEZ",13,"AS",13,"KUNG LAO",0

	ALIGN 4
PUBLIC _txt_mike
_txt_mike:
	SB "MICHAEL OBRIEN",13,"AS",13,"STRYKER",0

	ALIGN 4
PUBLIC _txt_turk
_txt_turk:
	SB "JOHN TURK",13,"AS",13,"SUB-ZERO  AND  SHANG TSUNG",0

	ALIGN 4
PUBLIC _txt_lia
_txt_lia:
	SB "LIA MONTELONGO",13,"AS",13,"SINDEL",0

	ALIGN 4
PUBLIC _txt_wong
_txt_wong:
	SB "EDDIE WONG",13,"AS",13,"LIU KANG",0

	ALIGN 4
PUBLIC _txt_sal1
_txt_sal1:
	SB "SAL DIVITA",13,"AS",13,"NIGHTWOLF  AND  SEKTOR",0

	ALIGN 4
PUBLIC _txt_sal2
_txt_sal2:
	SB "SAL DIVITA",13,"AS",13,"CYRAX  AND  SMOKE",0

	ALIGN 4
PUBLIC _txt_brian
_txt_brian:
	SB "BRIAN GLYNN",13,"AS",13,"SHAO KAHN",0

	_DATA ENDS
	end
