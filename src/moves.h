/******************************************************************************
 File: moves.h

 By: David Schwartz

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III MOVES COMBOS HEADER
******************************************************************************/

#ifndef __mk_moves_h__
#define __mk_moves_h__

/*
 *	DEFINITIONS
 */
#define EOW_LX SCX(0x40)			// edge_of_world: left edge bound
#define EOW_RX SCX(0x40)			// edge_of_world: right edge bound

#define UP_GRAV SCY(0x8000)			// up gravity
#define UP_VEL -SCY(0xa0000)		// up velocity

#define ANGLE_GRAV SCY(0x8000)		// angle gravity

#define DONT_TOUCH	13							// command not to change velocity info (flight_call)

/* xfer types */
#define X_GROUND		0
#define X_AIRBORN		1
#define X_FATAL			2
#define X_MERCY			3
#define X_ANIMAL		4
#define X_CLOSE_ANIMAL	5
#define X_FRIEND		6
#define X_BABY			7
#define X_LASTONE		X_BABY


/* r_a10_offset indexes */
#define R_A10_SHAKE 0x00			// post shake reaction
#define R_A10_BIKE 0x01				// post bike reaction

/* secret move header */
/* NOTE, WHEN ADDING TABLES FROM ARCADE MAKE SURE FORMAT IS CORRECT */
typedef struct smove {
	uint16 s_p1leg;			// p1 requirements, format change long->word
	uint16 s_p2leg;			// p2 requirements, format change long->word
	FUNCW s_yes_no;			// yes/no routine
	FUNC s_routine;			// address of secret move

	uint8 s_xfer;			// xfer type index, format change word->long
	uint8 s_time;			// time for move
	uint8 s_r1;				// move right 1
	uint8 s_r2;				// move right 2
	uint8 s_r3;				// move right 3
	uint8 s_r4;				// move right 4
	uint8 s_r5;				// move right 5
	uint8 s_r6;				// move right 6
	uint8 s_l1;				// move left 1
	uint8 s_l2;				// move left 2
	uint8 s_l3;				// move left 3
	uint8 s_l4;				// move left 4
	uint8 s_l5;				// move left 5
	uint8 s_l6;				// move left 6
	uint16 s_last;			// padding added to keep alignment
} SMOVE;


/* power moves sets */
#define POW_FLIPKP	4


/* damage values */
#define ZOOM_DAMAGE	0x20

/*
 *	RAM
 */


/*
 *	PROTOTYPES
 */
void reaction_exit(OBJECT *obj);

void sg_block_close(void);
void sg_hk_open(void);
void sg_lp_close(void);
void sg_hk_close(void);
void sg_up(void);
void sg_hp_close(void);

void lk_down_close(void);
void lk_up_close(void);
void lk_block_close(void);
void lk_lk_close(void);
void lk_hp_close(void);
void lk_lp_close(void);
void lk_hk_close(void);
void lk_lk_open(void);

void st_hp_open(void);
void st_lp_open(void);
void st_lk_open(void);
void st_run_close(void);
void st_hk_close(void);
void st_lk_close(void);
void st_up_close(void);
void st_down_close(void);
void st_block_close(void);
void st_lp_close(void);
void st_hp_close(void);
void st_2_sonya(void);

void tusk_up(void);
void tusk_hk_close(void);
void tusk_block_close(void);
void tusk_run_close(void);
void tusk_lk_close(void);
void tusk_lp_close(void);
void tusk_hp_close(void);
void tusk_hp_open(void);

void smoke_lk_close(void);
void smoke_up_close(void);
void smoke_down_close(void);
void smoke_hk_close(void);
void smoke_run_close(void);
void smoke_lp_close(void);
void smoke_block_close(void);
void smoke_block_close2(void);

void kano_block_close(void);
void kano_lp_close(void);
void kano_hk_close(void);
void kano_lp_open(void);
void kano_hp_close(void);
void kano_lk_close(void);
void kano_hp_open(void);
void kano_lk_open(void);

void sonya_down_close(void);
void sonya_run_close(void);
void sonya_lp_open(void);
void sonya_lk_close(void);
void sonya_hk_close(void);
void sonya_hp_close(void);
void sonya_lp_close(void);
void sonya_block_close(void);
uint16 check_st_2_sonya(void);
uint16 check_sonya_legs(void);

void lia_up_close(void);
void lia_block_close(void);
void lia_lp_close(void);
void lia_lk_close(void);
void lia_hk_close(void);
void lia_hp_close(void);

void lao_lk_close(void);
void lao_block_close(void);
void lao_down_close(void);
void lao_hp_close(void);
void lao_run_close(void);
void lao_up(void);
void lao_lp_close(void);
void lao_hk_close(void);
void all_run_open(void);

void jax_lk_close(void);
void jax_block_close(void);
void jax_block_close2(void);
void jax_block_open(void);
void jax_lp_open(void);
void jax_hp_close(void);
void jax_lp_close(void);
void jax_hk_close(void);
void jax_lk_open(void);

void ind_block_close(void);
void ind_down_close(void);
void ind_hp_close(void);
void ind_hp_open(void);
void ind_lp_close(void);
void ind_lk_close(void);
void ind_hk_close(void);

void sz_run_close(void);
void sz_up(void);
void sz_hk_close(void);
void sz_hp_close(void);
void sky_ice_xfer(FUNC pa7);
void sz_lk_close(void);
void sz_block_close(void);
void sz_lp_close(void);
void slide_check(void);

void sw_block_close(void);
void sw_hk_close(void);
void sw_lk_close(void);
void sw_lp_close(void);
void sw_hp_close(void);

void robo2_up_close(void);
void robo2_down_close(void);
void robo_hk_close(void);
void robo_block_close(void);
void robo2_run_close(void);
void robo2_hp_close(void);
void robo2_lp_close(void);
void robo2_block_close(void);
void robo2_hk_close(void);
void robo_lp_close(void);
void robo_hp_close(void);
void robo1_down_close(void);
void robo1_up(void);
void robo1_lk_close(void);
void robo2_lk_close(void);

void check_tsl(uint16 xfer_flag,FUNC routine,uint16 *movetime,uint16 timer);
uint16 button_bit_check(OBJECT *obj,uint16 p1_legal,uint16 p2_legal);
uint16 illegal_button_check(OBJECT *obj,uint16 p1_legal,uint16 p2_legal);
uint16 buttons_in_a2(OBJECT *obj);

void do_baby(void);
void do_roundhouse(void);
void do_uppercut(void);
void do_duck_kickl(void);
void do_duck_kickh(void);
void do_duck_punch(void);
void do_sweep_kick(void);
void do_lo_kick(void);
void do_hi_kick(void);
void do_kano_swipe(void);
void do_leg_throw(void);
void do_inviso(void);
void do_quake(void);
void do_noogy(void);
void do_shake(void);
void do_reflect(void);
void do_fast_axe_up(void);
void do_axe_up(void);
void do_lia_scream(void);
void do_lao_spin(void);


void do_kano_roll(void);
void do_bike(void);
void do_ind_charge(void);
void jax_dash_punch(void);
void do_sz_decoy(void);
void do_lia_fly(void);
void do_lao_tele(void);
void do_lao_angle_kick(void);
void do_robo_tele(void);
#define do_smoke_tele do_robo_tele
void do_robo_air_grab(void);
void do_tele_explode(void);
void do_square_wave(void);
void lk_bike_kick(void);
void do_super_kang(void);
void do_sg_pounce(void);
void do_slide(void);
void do_swat_zoom(void);
void do_stick_sweep(void);
void do_tusk_blur(void);
void do_sg_quake(void);

void do_kano_zap(void);
void do_sonya_zap(void);
void do_jax_zap1(void);
void do_jax_zap2(void);
void do_ind_zap(void);
void do_sky_ice_on(void);
void do_sky_ice_behind(void);
void do_sky_ice_front(void);
void do_sw_zap(void);
void do_robo_zap(void);
void do_robo_zap2(void);
void do_robo_net(void);
void do_sz_forward_zap(void);
void do_lia_anglez(void);
void do_lao_zap(void);
void do_bomb_full(void);
void do_bomb_mid(void);
void do_tusk_zap(void);
void do_summon(void);
void do_st_zap1(void);
void do_st_zap2(void);
void do_st_zap3(void);
void lk_zap_hi(void);
void lk_zap_lo(void);
void do_sg_zap(void);
void do_swat_bomb_hi(void);
void do_swat_bomb_lo(void);
void do_lia_forward(void);
void do_floor_blade(void);
void do_smoke_spear(void);

void do_unblock_hi(void);
void do_block_hi(void);
void turn_around(void);
void duck_turnaround(void);
void do_jumpup_kick_punch(uint16 jtype);
void do_flip_kick(void);
void do_flip_punch(void);
uint16 air_strike(uint16 strkoff,uint16 framecnt,uint16 anispeed,sint32 gravity,uint16 anioff);
void mid_air_pause(OBJECT *obj,uint16 sleep);
void flight_call(OBJECT *obj,sint32 initx,sint32 inity,sint32 gravity,short anispeed,sint32 anioffset);
void flight_loop(OBJECT *obj);
void away_x_vel(PROCESS *proc,OBJECT *obj,sint32 initx);
void towards_x_vel(PROCESS *proc,OBJECT *obj,sint32 initx);
void fatality_xfer_range(short xmin,short xmax,FUNC fatal_func);
void fatality_xfer(FUNC fatal_func);
void close_animality_xfer(FUNC anim_func);
void animality_xfer(FUNC anim_func);
void babality_xfer(FUNC fatal_func);
void special_xfer(uint16 xfertype,FUNC routine);
uint16 is_my_proj_alive(void);
uint16 stick_look_lr(uint16 p1_legal, uint16 p2_legal, const uint8 *scom);
uint32 previous_q_entry(uint32 *qindex,uint32 *quebase);
uint32 get_bcq_next_pointer(uint32 **quebase);
uint32 get_jcq_next_pointer(uint32 **quebase);

void do_st_2_kano(void);
void do_st_2_sonya(void);
void do_st_2_jax(void);
void do_st_2_ind(void);
void do_st_2_sz(void);
void do_st_2_swat(void);
void do_st_2_lia(void);
void do_st_2_robo1(void);
void do_st_2_robo2(void);
void do_st_2_lao(void);
void do_st_2_tusk(void);
void do_st_2_sg(void);
void do_st_2_lk(void);
void do_st_2_smoke(void);
void shang_morph(uint16 pa9);

void init_special(OBJECT *obj);
void air_init_special(OBJECT *obj);
void angle_jump_land_jsrp(void);
void land_on_yer_feet(void);
void jump_up_land_jump(void);
void do_jump_up(void *pa11);
void jump_up_land_jsrp(void);
void allow_moves(void);
void secret_move_search(const SMOVE *pa14);
void do_mercy(void);

uint16 q_smoke_tele(void);
uint16 q_spear_ok(void);
uint16 q_robo_flame_fatal(void);
uint16 q_robo_crush_fatal(void);
uint16 q_taser_fatal(void);
uint16 q_close_fatal(void);
uint16 q_half_screen_fatal(void);
uint16 q_fatal_dist(short pa5,short pa6);
uint16 q_fatality_req(void);
uint16 q_sz_decoy(void);
uint16 q_blurred_req(void);
uint16 q_pounce_ok_now(void);
uint16 q_bike_req(void);
uint16 q_lia_scream(void);
uint16 q_sz_forward_zap(void);
uint16 q_kabal_animal(void);
uint16 q_eatit_fatal(void);
uint16 q_bubble_fatal(void);
uint16 q_earth_fatal(void);
uint16 q_st_spike_fatal(void);
uint16 q_lk_mk_fatal(void);
uint16 q_pit_fatal(void);
uint16 q_inflate_fatal(void);
uint16 q_swat_animal(void);
uint16 q_lao_hat_fatal(void);
uint16 q_scream_fatal(void);
uint16 q_lia_hair_fatal(void);
uint16 q_grow_fatal(void);
uint16 q_kano_animal(void);
uint16 q_close_animal(void);
uint16 q_sherip_fatal(void);
uint16 q_skel_fatal(void);
uint16 q_ind_axe_fatal(void);
uint16 q_lk_animal(void);
uint16 q_smoke_animal(void);
uint16 q_shang_animal(void);
uint16 q_animal_dist(short pa5,short pa6);
uint16 is_master_in_finish(void);
uint16 q_mercy_req(void);
uint16 q_dinger_friend(void);
uint16 q_smoke_friend(void);
uint16 q_ind_friend(void);
uint16 q_sonya_friend(void);
uint16 q_friend(void);
uint16 q_babality(void);
uint16 q_animal_req(void);
uint16 q_floor_blade(void);
uint16 q_lk_friend(void);
uint16 q_shang_morph_lk(void);
uint16 q_shang_morph_smoke(void);
uint16 q_shang_morph_sg(void);
uint16 q_shang_morph_lao(void);
uint16 q_shang_morph_robo1(void);
uint16 q_shang_morph_swat(void);
uint16 q_shang_morph_tusk(void);
uint16 q_shang_morph_ind(void);
uint16 q_shang_morph_robo2(void);
uint16 q_shang_morph_kano(void);
uint16 q_shang_morph_jax(void);
uint16 q_shang_morph_sz(void);
uint16 q_shang_morph_lia(void);
uint16 q_shang_morph(uint16 pa0);
uint16 home_code_eval(uint16 ptype, uint16 p_legal, const uint8 *scom);
void home_code_check(uint16 ptype, const SMOVE *pa14);
void home_code_que(uint16 swoffset,uint32 *b_queue);
void hc_free_play(void);
void hc_smoke(void);
void hc_cheat(void);
void hc_cheat1(void);


/* switch tables */
extern const JUMPTBL *const switch_close_jumps[];
extern const JUMPTBL *const switch_open_jumps[];
//extern uint16 ta_speeds[][2];

/*
 *	MACROS
 */

/* init_special_act */
#define init_special_act(_act,_obj) \
		(current_proc->pdata.p_action=(_act)), (init_special((_obj)))

/* flight */
#define flight(_obj,_initx,_inity,_gravity,_anispeed,_anioffset) \
			current_proc->a6=0,flight_call(_obj,_initx,_inity,_gravity,_anispeed,_anioffset)

/* various xfer routines */
#define restricted_xfer(_func) (special_xfer(0,(_func)))
#define airborn_xfer(_func) (special_xfer(1,(_func)))
#define free_xfer(_func) (special_xfer(2,(_func)))
#define fatality_xfer_close(_xmax,_ffunc) fatality_xfer_range(0,(_xmax),(_ffunc))
#define friendship_xfer(_func) babality_xfer(_func)
#define mercy_xfer(_func) babality_xfer(_func)

/* jumpup punch kick */
#define do_jumpup_punch do_jumpup_kick_punch(JUP_PUNCH)
#define do_jumpup_kick do_jumpup_kick_punch(JUP_KICK)

/* p hit status */
#define get_his_p_hit(_la13) ((_la13)->pdata.p_otherproc)->pdata.p_hit

#endif /* __mk_moves_h__ */
