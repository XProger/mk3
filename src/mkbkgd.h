/******************************************************************************
 File: mkbkgd.h

 By: David Schwartz

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Background Header
******************************************************************************/

#ifndef __mk_bkgd_h__
#define __mk_bkgd_h__

/* 
 *	Format of Module Table 

 *	uint16	autoerase color
 *	uint16	ground y position
 *	uint16	initial world y coord
 *	uint16	initial world x coord
 *	uint16	scroll left limit
 *	uint16	scroll right limit
 *	PTR	ptr to a function that will initiate various processes for the background module 
 *	PTR	ptr to a table of longs used to specify scroll rates
 *	PTR	ptr to a table of two longs per record. [object list for module, worldtlx variable to use]
 *	PTR	ptr to first background mod variable to fill
 *	
 *	FOLLOWING DATA REPEATED DEPENDING ON BACKGROUND:
 *	PTR	command to skip background level 
 *	
 *	PTR	ptr to background module (OMODULE) data
 *	
 *	PTR	command to center x coord of background modules
 *	
 *	PTR,PTR	list of background modules and world x variables used to center
 */	


/* background modules */
#define BKGD_SUBWAY_MOD		0x00
#define BKGD_STREET_MOD		0x01
#define BKGD_BANK_MOD		0x02
#define BKGD_ROOF_MOD		0x03
#define BKGD_TOWER_MOD		0x04
#define BKGD_BRIDGE_MOD		0x05
#define BKGD_SOUL_MOD		0x06
#define BKGD_BELL_MOD		0x07
#define BKGD_TEMPLE_MOD		0x08
#define BKGD_GRAVE_MOD		0x09
#define BKGD_PIT_MOD		0x0a
#define BKGD_HIDDEN_MOD		0x0b

#define BKGD_MK3_BUYIN		0x0c
#define BKGD_MK3_HSCORE	0x0d
#define BKGD_LADDER_MOD		0x0e
#define BKGD_VS_MOD			0x0f
#define BKGD_MK3_COIN		0x10

#define BKGD_MK3VS_MOD		0x11
#define BKGD_NOWALL_MOD		0x12
#define BKGD_MK3_RGRAD	0x13
#define BKGD_MK3_GGRAD	0x14
#define BKGD_MK3_BGRAD	0x15

#define BKGD_MK3_RAIDFLY	0x16
#define BKGD_MK3_TITLE 		0x17
#define BKGD_MK3_PSEL		0x18

/* bios */
#define BKGD_BIO_KANO		0x19
#define BKGD_BIO_SONYA		0x1a
#define BKGD_BIO_JAX		0x1b
#define BKGD_BIO_INDIAN		0x1c
#define BKGD_BIO_SUBZERO	0x1d
#define BKGD_BIO_SWAT		0x1e
#define BKGD_BIO_LIA		0x1f
#define BKGD_BIO_ROBO1		0x20
#define BKGD_BIO_ROBO2		0x21
#define BKGD_BIO_LAO		0x22
#define BKGD_BIO_TUSK		0x23
#define BKGD_BIO_SG			0x24
#define BKGD_BIO_ST			0x25
#define BKGD_BIO_LK			0x26

/* other screens */
#define BKGD_MK3_OPTION		0x27
#define BKGD_MK3_COINOPT	0x28
#define BKGD_MK3_LEGAL		0x29

/* story stuff */
#define BKGD_MK3_STORIES	0x2a
#define BKGD_MK3_STORY2A	0x2a
#define BKGD_MK3_STORY2B	0x2b
#define BKGD_MK3_STORY2C	0x2c
#define BKGD_MK3_STORY3A	0x2d
#define BKGD_MK3_STORY3B	0x2e
#define BKGD_MK3_STORY3C	0x2f
#define BKGD_MK3_STORY3D	0x30
#define BKGD_MK3_KANOSTORY	0x31
#define BKGD_MK3_SZSTORY	0x32
#define BKGD_MK3_LKSTORY	0x33

/* endings */
#define BKGD_END_KANO		0x34
#define BKGD_END_SONYA		0x35
#define BKGD_END_JAX		0x36
#define BKGD_END_INDIAN		0x37
#define BKGD_END_SUBZERO	0x38
#define BKGD_END_SWAT		0x39
#define BKGD_END_LIA		0x3a
#define BKGD_END_ROBO1		0x3b
#define BKGD_END_ROBO2		0x3c
#define BKGD_END_LAO		0x3d
#define BKGD_END_TUSK		0x3e
#define BKGD_END_SG			0x3f
#define BKGD_END_ST			0x40
#define BKGD_END_LK			0x41
#define BKGD_END_SMOKE		0x42
#define BKGD_END_GODS		0x43

/* other */
#define BKGD_SKDIE1_MOD		0x44
#define BKGD_SKDIE2_MOD		0x45
#define BKGD_SKPIT_MOD		0x46
#define BKGD_MOCKPIT_MOD		0x47

/* scroll parameters */
#define SCROLL_FAR 100	// SCX(100)
#define SCROLL_MIDZONE 150 // SCX(150)
#define SCROLL_MZ_OUT ((SCRRGT-SCROLL_MIDZONE)/2)
#define SCROLL_SLEEP_TIME 1						/* sleep time between process updates */
#define SCROLL_Y_DOWN SCY(0x18000)				/* down scroll rate */
#define SCROLL_BARRIER_PAD SCY(40)+4		/* upward padding for scrolling */

#define SCROLL_GRACE_SIZE SCX(40)			/* scroll grace pixel size */

#define END_LIST 0 							/* background command end of data */
#define SKIP_BAKMOD	1						/* background command to skip module */
#define FORCE_EXIT -1						/* background command to force exit, end of data */
#define CENTER_X -2							/* background command to center x */

#define NULL_IRQSKYE 444					/* null background color, leave only */

#define BACKGROUND_SLEEP_TIME 8				/* # of games ticks before updating background dislay lists */
#define BACKGROUND_WIDEST_BLOCK 250			/* widest block size */

#define DUMB_BACKGROUND 0xffffffff			/* dumb background, terminates background update for pass */

#define BLSTSTRT 0x8000
#define BLSTEND 0x8001

#define MAX_BACKGROUNDS 0x0b					/* maximum # of backgrounds in the game */

/* background block */
typedef struct o_block {
	uint16 xoffset;						/* x offset within module */
	uint16 yoffset;						/* y offset within module */
	uint16 zdepth;						/* z priority within module */
	uint16 flags;							/* block flags, bit 0 = hflip, bit 1 = v flip, upper byte=CLUT offset*/
	uint16 hdr_index;						/* index into header array, indexes correct header (tile) */
} OBLOCK;

/* background header/tile */
typedef struct o_header {
	uint16 tpage;							/* texture page */
	uint16 t_xoffset;						/* x offset within texture page */
	uint16 t_yoffset;						/* y offset within texture page */
	uint16 t_width;						/* texture width */
	uint16 t_height;						/* texture height */
} OHEADER;

/* background animation header */
typedef struct obg_header {
	uint16 tpage;							/* texture page */
	uint16 t_xoffset;						/* x offset within texture page */
	uint16 t_yoffset;						/* y offset within texture page */
	uint16 padding;
} OBGHEADER;

/* layout for player multipart ram */
typedef struct p_ram {
	ADDRESS prsagptr;							// address to image data
	XYTYPE prsize;							// image size info Y:X
	uint16 prflags;								// flip flags and other stuff (bits 0=hflip, bits1=vflip), padded
	XYTYPE prpos;							// y:x delta offsets from object position for image
} P_RAM;

/* background module header definition */
typedef struct o_module {
	XYTYPE size;							/* width & height of module */
	uint32 blockcnt;						/* # of blocks in module */
	sint32 block_off;					/* ptr to array of blocks */
	sint32 header_off;				/* ptr to array of headers */
	sint32 clut_off;					/* ptr to table of cluts */
} OMODULE;

typedef struct oimgtbl {
	void *isagptr;				/* offset to actual image data */
	XYTYPE size;				/* x,y size of object */
	short anixoff;				/* animation x offset */
	short aniyoff;				/* animation y offset */
//	uint16 iflags;				/* image flags */
} OIMGTBL;

/* object init table definition */
typedef struct oinit_tbl {
	OIMGTBL *oimgptr;				/* ptr to image data */
	void *opalptr;				/* ptr to palette data */
	uint16 oid;					/* object id */
	short oxoff;				/* x offset */
	short oyoff;				/* y offset */
	short ozdepth;				/* z depth */
} OINIT_TBL;

/* dumb animator w init table struct */
typedef struct dtbl_init {
	uint16 ani_speed;
	short x;
	short y;
	void *a_list;
	struct object **baklst;
} DTBL_INIT;

/* dumb animator init table struct */
typedef struct dtbl_inita {
	uint16 ani_speed;
	short x;
	short y;
	void *a_list;
	struct object **baklst;
} DTBL_INITA;


/* Object Structure */
typedef struct object {
	struct object *olink;			/* link to next object, THIS MUST BE FIRST FILED IN STRUCTURE */
	//void *oplink;					/* ptr to misc data */
	struct process *oslink;			/* process slave link */
#define oplink oslink
/* ograv must be the first field after the above links, else mod copy_obj routine */
	POS ograv;						/* gravity */
	POS oxvel;						/* x velocity 16.16 */
	POS oyvel;						/* y velocity 16.16 */
	POS oxpos;						/* x position of object (16.16) */
	POS oypos;						/* y position of object (16.16) */
	short ozval;					/* z position of object (16.0) (priority with list) */
	uint32 oblockmask;				/* mask to access correct bit with block bit array */
	uint32 oflags2;					/* game flags, A7 */
	OHEADER header;					/* object display information */
	uint16 oid;						/* object id */
	ADDRESS *oshape;				/* multipart shape */
	uint16 ochar;						/* character id */
	void *oimg;						/* pointer to image data table	*/
	uint16 opal;						/* palette id #, A8 */
	uint16 stringid;					/* id for string object */
	XYTYPE osize;					/* size of object y:x, A9 */
	XYTYPE oscale;					/* scale factor y:x */
	uint16 oflags;					/* DMA control, flip stuff, A11 */
	uint16 ovcache;					/* entry in vcache */
	void *osag;						/* ptr to source address, A12 */
	void *oheap;					/* ptr to start of heap for object */
#if MULTI_OFF
	P_RAM opinfo;					/* mod from arcade, multi part objs are really one part */
#endif
} OBJECT;

/* plane table information structure */
typedef struct plane_tbl {
	uint32 *bakbit;						/* ptr to uint32 array of object display bits */
	OBJECT **baklst;					/* ptr to a ptr to bakground list for plane */
	POS *world_y;						/* ptr to world y variable for plane */
	POS *world_x;						/* ptr to world x variable for plane */
	void *mod_ptr;						/* ptr to a ptr to module block */
} PLANETBL;

/* floor call */
typedef void (*FLRCALL)(sint32);

/*
 *	RAM
 */
__EXTERN__ uint16 f_street;					/* indicate street floor uncompressed */
__EXTERN__ uint16 load_bkgd;				/* current bkgd # to load */
__EXTERN__ uint16 bkgd_base_x;
__EXTERN__ short f_only_t;				/* flag: only show background list _t's */
__EXTERN__ short ground_y;				/* ground level y coord */
__EXTERN__ short ceiling_y;				/* ceiling level y coord */
__EXTERN__ short left_edge;				/* left scroll limit */
__EXTERN__ short right_edge;				/* right scroll limit */
__EXTERN__ const sint32 *scrtab;				/* ptr to scroll tables */
__EXTERN__ const void *dlists;				/* ptr to display lists tables */
__EXTERN__ void *bakmods[8];			/* array of ptrs to background modules */
__EXTERN__ uint16 irqskye;				/* default background color */
__EXTERN__ const void *dark_dlist;

/* skewing floor related ram */
__EXTERN__ uint16 f_skew;				// flag: skew the ground
__EXTERN__ POS skew_dx;
__EXTERN__ sint32 skew_oc;			// how far off (and direction) center
__EXTERN__ short skew_y; 			// starting y position of floor
__EXTERN__ short skew_height;		// floor height
__EXTERN__ uint16 skew_stack;			// # of times to stack floor
__EXTERN__ uint16 skew_constpal;		// skew: const:pal
__EXTERN__ uint8 *skew_sag;		// skew ground image pointer
__EXTERN__ ADDRESS *skew_scroll;	// pointer to which scroller skew uses


/*
 *	PROTOTYPES
 */
void do_background(uint16 background);
void background_clear(void);
void init_background_module(void *);
void bkgd_texture_load(uint16 tsx,uint16 tsy);
void vram_texture_load(uint16 tsx,uint16 tsy,ADDRESS *text_tbl);
void setup_floor_info(void *modptr);
void use_next_y(void);
void use_worldtly(void);
void use_worldtly_t(void);
void check_only_t(void);
void background_routine(void);
void multi_plane(void);
void display_delete(OBJECT **baklst,XYTYPE *tl,XYTYPE *lr);
void display_modify(OBJECT **baklst,void *bak_info,uint32 *bakbit,XYTYPE *tl,XYTYPE *lr);
void display_add(OBJECT **baklst,OMODULE *bakmod,uint32 *bakbit,XYTYPE *tl,XYTYPE *lr,XYTYPE *start);
int add_block(OBJECT **baklst,uint32 *bakbit,OBLOCK *bakblk,OHEADER *hdr_info,XYTYPE *start,uint32 blkmask,uint16 **blkclt);
void background_blast(void);
OBJECT *gcb3(void *frame);
void calla_return(void);
void skew_7(sint32 scroll);
void wind_sound(void);
void garbage_straight(void);
void garbage_loop(void);
void paper_fly_offscreen(short pa1,short pa2);
void paper_loop_sleep(sint32 *pa1,sint32 *pa2);
void paper_glide(void);
void get_paper_object(void);
void paper_start_position(void);
void a4_to_world_coord(short pa0,short pa1);
void dumb_animator(void);
void stop_scrolling(void);
void scroll_a9(void);
void scroll_to_x_a9(void);
void scroll_center(void);
void keep_centered_on_a8(void);
void kcen_right(void);
void kcen_left(void);
void scroller(void);
void scroll_choose(uint16 neg_flag);
void ss_10000(uint16 neg_flag);
void ss_20000(uint16 neg_flag);
void ss_28000(uint16 neg_flag);
void ss_30000(uint16 neg_flag);
void ss_40000(uint16 neg_flag);
void ss_60000(uint16 neg_flag);
void ss_70000(uint16 neg_flag);
void ss_a0000(uint16 neg_flag);
void ss_80000(uint16 neg_flag);
void create_dumb_animators_w(DTBL_INIT *tbl,void *heap);
void create_dumb_animators(DTBL_INITA *tbl,void *heap);

void pit_scroll_proc(void);
void bridge_list_scroll(OBJECT **pa0,sint32 pa1);
void bridge_list_fixed(OBJECT **pa0,short pa5);
void saw_spin_proc(void);
void build_pit_saw(void);

__EXTERN__ OMODULE *mod_ptr;
__EXTERN__ void *modtbl_ptr;

/* IN FILE MKBT.S */
extern void *table_o_mods[];
extern uint8 table_o_levels[];

/* external display list setups */
extern void *dlists_bogus[];
extern void *dlists_objlst[];
extern void *dlists_subway_to_street[];
extern void *dlists_bank_to_roof[];
extern void *dlists_soul_to_tower[];
extern void *dlists_end[];
extern void *dlists_end1[];
extern void *dlists_end2[];

/*
 *	MACROS
 */
#define bak1mods bakmods[0]
#define bak2mods bakmods[1]
#define bak3mods bakmods[2]
#define bak4mods bakmods[3]
#define bak5mods bakmods[4]
#define bak6mods bakmods[5]
#define bak7mods bakmods[6]
#define bak8mods bakmods[7]


#define get_ceiling_block3(_lab) gcb3(_lab)
#define get_ceiling_block2(_lab) gcb3(_lab)
#define get_ceiling_block1(_lab) gcb3(_lab)

#define GET_ITEM(heap, list, index) (void*)(((ADDRESS)&(heap) + ((sint32*)&(list))[index]))

// common
// - mkfight
#define FINFITE1                (*(OIMGTBL*)&common_heap[0x00000000])
#define fight_fx_anims          common_heap[0x00000000]
#define FINHIM1                 (*(OIMGTBL*)&common_heap[0x00000010])
#define FINHER1                 (*(OIMGTBL*)&common_heap[0x00000020])
#define MERCY_13                (*(OIMGTBL*)&common_heap[0x00000030])
#define misc_anims              common_heap[0x00000040] // TODO move to Smoke fatal data
#define smstar                  common_heap[0x00000040] // TODO 

// - mkblood
#define a_face_blood            common_heap[0x00000050]
#define blood_anims             common_heap[0x00000050]
#define a_decap_spray           common_heap[0x00000070]
#define a_skinny_blood          common_heap[0x000000a4]
#define a_bigger                common_heap[0x000000d4]
#define a_drip                  common_heap[0x000000f8]
#define a_drip_splat            common_heap[0x0000010c] // TODO unused?
#define drip_ani_table          common_heap[0x00000150]
#define blood_list              common_heap[0x00000300]
#define ochar_blood_palettes        common_heap[0x00000428]
#define ochar_bloodxpd_palettes     common_heap[0x00000478]
#define ochar_blooddrip_palettes    common_heap[0x000004c8]

#define STAB1                   GET_ITEM(blood_list, blood_list, 0)
#define BIGBLD1                 GET_ITEM(blood_list, blood_list, 1)
#define BLOOD_P                 (ADDRESS)GET_ITEM(ochar_blood_palettes, ochar_blood_palettes, 0)
#define BLDXPD_P                (ADDRESS)GET_ITEM(ochar_bloodxpd_palettes, ochar_bloodxpd_palettes, 0)
#define SMDRIP_P                (ADDRESS)GET_ITEM(ochar_blooddrip_palettes, ochar_blooddrip_palettes, 0)

// - mkexp
#define explode_anims           common_heap[0x00000518]
#define a_puff                  common_heap[0x00000520]
#define a_dave_explode          common_heap[0x00000538]

#define PUFF1                   GET_ITEM(explode_anims, a_puff, 0)

// - mkbgname
#define combo_heap              common_heap[0x00000664]
#define name_anim_imgs          common_heap[0x000006c4]
#define combo_perm_list         common_heap[0x0000070c]
#define misc_perm_list          common_heap[0x0000071c]

#define damage_s                GET_ITEM(combo_perm_list, combo_perm_list, 0)
#define hit_s                   GET_ITEM(combo_perm_list, combo_perm_list, 1)
#define DANGER                  GET_ITEM(combo_perm_list, combo_perm_list, 2)
#define TOASTY                  GET_ITEM(misc_perm_list, misc_perm_list, 0)

// - mktext
#define pf_credit_info1         (FNTSETUP*)&common_heap[0x00000724]
#define pf_credit_info2         (FNTSETUP*)&common_heap[0x00000740]
#define pf_player1              (FNTSETUP*)&common_heap[0x0000075c]
#define pf_player2              (FNTSETUP*)&common_heap[0x00000778]
#define pf_pmessage             (FNTSETUP*)&common_heap[0x00000794]
#define txt_prepare             (char*)&common_heap[0x000007a5]
#define txt_start_to_continue   (char*)&common_heap[0x000007c5]
#define txt_press_join          (char*)&common_heap[0x000007e0]
#define txt_insert_start        (char*)&common_heap[0x000007f8]
#define fl_num                  &common_heap[0x0000081c]
#define pf_round_num            (FNTSETUP*)&common_heap[0x00000828]
#define fl_entered              &common_heap[0x00000844]
#define pf_entered              (FNTSETUP*)&common_heap[0x00000850]
#define pf_15point              (FNTSETUP*)&common_heap[0x00000864]
#define pf_15point_soff         (FNTSETUP*)&common_heap[0x00000878]
#define pf_7point               (FNTSETUP*)&common_heap[0x0000088c]
#define pf_7point_soff          (FNTSETUP*)&common_heap[0x000008a0]
#define pf_dave_smallc_soff     (FNTSETUP*)&common_heap[0x000008b4]
#define pf_dave_smallc          (FNTSETUP*)&common_heap[0x000008c8]
#define pf_dave_smallr          (FNTSETUP*)&common_heap[0x000008dc]
#define pf_dave_smalll          (FNTSETUP*)&common_heap[0x000008f0]
#define fl_cursor1              &common_heap[0x00000904]
#define fl_cursor2              &common_heap[0x00000910]
#define fl_auto                 &common_heap[0x0000091c]
#define pf_auto_msg_1           (FNTSETUP*)&common_heap[0x0000092c]
#define pf_auto_msg_2           (FNTSETUP*)&common_heap[0x0000094c]
#define pf_bk_setup             (FNTSETUP*)&common_heap[0x0000096c]
#define pf_iar_num              (FNTSETUP*)&common_heap[0x00000980]
#define pf_new_champ            (FNTSETUP*)&common_heap[0x00000994]
#define quote_table             common_heap[0x00000a24]
#define txt_space_game_intro    (char*)&common_heap[0x00000a30]
#define txt_smoke1              (char*)&common_heap[0x00000ac8]
#define end_winner_text         common_heap[0x00000ae8]
#define pf_rise                 (FNTSETUP*)&common_heap[0x00000b24]
#define txt_execs               (char*)&common_heap[0x00000b38]
#define txt_ssr                 (char*)&common_heap[0x00000b98]
#define txt_voices              (char*)&common_heap[0x00000bc4]
#define txt_scea                (char*)&common_heap[0x00000c2c]
#define txt_thanx_alot          (char*)&common_heap[0x00000c4c]
#define txt_testers             (char*)&common_heap[0x00000cb0]
#define txt_p1_enter            (char*)&common_heap[0x00000d54]
#define txt_p2_enter            (char*)&common_heap[0x00000d78]
#define txt_enter_your          (char*)&common_heap[0x00000d9c]
#define txt_gods                (char*)&common_heap[0x00000dc8]
#define pf_dave_smalll_soff     (FNTSETUP*)&common_heap[0x00000e6c]
#define pf_dave_smallr_soff     (FNTSETUP*)&common_heap[0x00000e80]
#define txt_rank_wiar           (char*)&common_heap[0x00000e94]
#define txt_david               (char*)&common_heap[0x00000ea8]
#define txt_greg                (char*)&common_heap[0x00000ec0]
#define txt_markm               (char*)&common_heap[0x00000ed8]
#define txt_markg               (char*)&common_heap[0x00000eec]
#define txt_scott               (char*)&common_heap[0x00000f08]
#define txt_rob                 (char*)&common_heap[0x00000f34]
#define txt_ed                  (char*)&common_heap[0x00000f48]
#define txt_johnt               (char*)&common_heap[0x00000f5c]
#define txt_steve               (char*)&common_heap[0x00000f74]
#define txt_dan                 (char*)&common_heap[0x00000f8c]
#define txt_tonyg               (char*)&common_heap[0x00000fa8]
#define txt_dave                (char*)&common_heap[0x00000fc0]
#define txt_johnv               (char*)&common_heap[0x00000fd8]
#define cast_table              &common_heap[0x00000fec]

// - common palettes
#define MKFIGHT_P               (uint16*)&common_heap[0x00001200]
#define MERCY_P                 (uint16*)&common_heap[0x00001244]
#define FITEYEL_P               (uint16*)&common_heap[0x000012c8]
#define MERCYA_P                (uint16*)&common_heap[0x0000130c]
#define SCORE_P                 (uint16*)&common_heap[0x000014f0]
#define BLACK_p                 (uint16*)&common_heap[0x000015e4]
#define WHITE_p                 (uint16*)&common_heap[0x00001608]
#define LOADING_P               (uint16*)&common_heap[0x0000162c]
#define YELLOW_p                (uint16*)&common_heap[0x00001728]
#define bpal_flash1_P           (uint16*)&common_heap[0x0000174c]
#define bpal_flash2_P           (uint16*)&common_heap[0x00001850]
#define bpal_flash3_P           (uint16*)&common_heap[0x00001954]
#define bpal_black_P            (uint16*)&common_heap[0x00001a58]
#define bpal_white_P            (uint16*)&common_heap[0x00001b5c]
#define BUZZER                  (uint16*)&common_heap[0x00001c60]
#define SHADOW_P                bpal_black_P

// mktitle
#define title_module            player_heap[0x00000040]
#define raidfly_module          player_heap[0x000000C8]

// mkhscore
#define hscore_module           player_heap[0x00000050]

// mkcoin
#define coin_module             player_heap[0x00000160]

// mkknstry
#define storykn_module          player_heap[0x000001E4]

// mklkstry
#define storylk_module          player_heap[0x000001E4]

// mkstry2
#define story2a_module          player_heap[0x000005AC]
#define story2b_module          player_heap[0x000005D8]
#define story2c_module          player_heap[0x00000604]

// mkstry3
#define story3a_module          player_heap[0x00000790]
#define story3b_module          player_heap[0x000007BC]
#define story3c_module          player_heap[0x000007E8]
#define story3d_module          player_heap[0x00000814]

// mkszstry
#define storysz_module          player_heap[0x000001E4]

// mkbio
#define indbio_module           player_heap[0x00000000]
#define jaxbio_module           player_heap[0x00000000]
#define kanobio_module          player_heap[0x00000000]
#define laobio_module           player_heap[0x00000000]
#define liabio_module           player_heap[0x00000000]
#define lkbio_module            player_heap[0x00000000]
#define robo1bio_module         player_heap[0x00000000]
#define robo2bio_module         player_heap[0x00000000]
#define sgbio_module            player_heap[0x00000000]
#define sonyabio_module         player_heap[0x00000000]
#define stbio_module            player_heap[0x00000000]
#define swatbio_module          player_heap[0x00000000]
#define subbio_module           player_heap[0x00000000]
#define tuskbio_module          player_heap[0x00000000]

// mkgrad
#define redgrad_module          player_heap[0x00000084]
#define greengrad_module        player_heap[0x000000B0]
#define bluegrad_module         player_heap[0x000000DC]
#define ultimate_anims          player_heap[0x00000108]

// mkmarkdt
#define hidden_anims            player_heap[0x00000000]
#define expld1                  (*(OIMGTBL*)&player_heap[0x00000000])
#define expld2                  (*(OIMGTBL*)&player_heap[0x00000010])
#define expld3                  (*(OIMGTBL*)&player_heap[0x00000020])
#define expld4                  (*(OIMGTBL*)&player_heap[0x00000030])
#define expld5                  (*(OIMGTBL*)&player_heap[0x00000040])
#define expld6                  (*(OIMGTBL*)&player_heap[0x00000050])
#define expld7                  (*(OIMGTBL*)&player_heap[0x00000060])
#define expld8                  (*(OIMGTBL*)&player_heap[0x00000070])
#define ship1                   (*(OIMGTBL*)&player_heap[0x0000007C])
#define ship2                   (*(OIMGTBL*)&player_heap[0x0000008C])
#define ship3                   (*(OIMGTBL*)&player_heap[0x0000009C])
#define ship4                   (*(OIMGTBL*)&player_heap[0x000000AC])
#define enemy1                  (*(OIMGTBL*)&player_heap[0x000000BC])
#define enemy2                  (*(OIMGTBL*)&player_heap[0x000000CC])
#define enemy3                  (*(OIMGTBL*)&player_heap[0x000000DC])
#define enemy4                  (*(OIMGTBL*)&player_heap[0x000000EC])
#define enemy5                  (*(OIMGTBL*)&player_heap[0x000000FC])
#define enemy6                  (*(OIMGTBL*)&player_heap[0x0000010C])
#define enemy7                  (*(OIMGTBL*)&player_heap[0x0000011C])
#define enemy8                  (*(OIMGTBL*)&player_heap[0x0000012C])
#define enemy9                  (*(OIMGTBL*)&player_heap[0x0000013C])
#define enemy10                 (*(OIMGTBL*)&player_heap[0x0000014C])
#define star                    (*(OIMGTBL*)&player_heap[0x0000015C])

// mkdteam
#define team_anims              player_heap[0x00000000]
#define a_DAVE                  (*(OIMGTBL*)&player_heap[0x00000000])
#define a_GREG                  (*(OIMGTBL*)&player_heap[0x00000010])
#define a_GUIDO                 (*(OIMGTBL*)&player_heap[0x00000020])
#define a_MARK                  (*(OIMGTBL*)&player_heap[0x00000030])
#define a_ROB                   (*(OIMGTBL*)&player_heap[0x00000040])
#define a_SCOTT                 (*(OIMGTBL*)&player_heap[0x00000050])
#define T_DFORDEN               (*(OIMGTBL*)&player_heap[0x00000060])
#define T_MICHIC                (*(OIMGTBL*)&player_heap[0x00000070])
#define T_JOHNV                 (*(OIMGTBL*)&player_heap[0x00000080])
#define T_BERAN                 (*(OIMGTBL*)&player_heap[0x00000090])
#define T_ED                    (*(OIMGTBL*)&player_heap[0x000000A0])
#define T_GOSKIE                (*(OIMGTBL*)&player_heap[0x000000B0])
#define T_TOBIAS                (*(OIMGTBL*)&player_heap[0x000000C0])

// mkoption
#define options_module          player_heap[0x00000000]
#define optcoin_module          player_heap[0x0000002C]
#define a_opt_dragon            player_heap[0x00000250]
#define options_anims           player_heap[0x00000250]
#define a_logo                  player_heap[0x00000314]
#define a_credit                player_heap[0x00000474]
#define FRAME01                 player_heap[0x000004EC]
#define POLE01                  player_heap[0x000005EC]
#define optextbg_PAL            player_heap[0x00000970]

// mkpsel
#define psel_module             player_heap[0x000001E0]
#define psel_perm_list          player_heap[0x0000020C]
#define ladder_module           player_heap[0x000003B8]
#define ladder_perm_list        player_heap[0x000003FC]
#define a_box_flip              player_heap[0x00000484]
#define psel_anims              player_heap[0x00000484]
#define a_badge_spin            player_heap[0x000004D0]
#define MKCOIN_01               player_heap[0x000004FC]
#define BOX_01                  player_heap[0x00000764]
#define SCURSOR                 player_heap[0x0000081C]
#define MKBRICK                 player_heap[0x00000830]
#define MKBRICK2                player_heap[0x00000848]
#define UPEVILA                 player_heap[0x00000860]
#define UPEVILB                 player_heap[0x00000878]
#define ochar_order_mugs        player_heap[0x000008D8]
#define ochar_picked_palettes   player_heap[0x0000091C]
#define emh_images              player_heap[0x00000960]

#define OCHAR_ORDER_MUG(index)      (ADDRESS)GET_ITEM(ochar_order_mugs, ochar_order_mugs, index)
#define OCHAR_PICKED_PALETTE(index) (void*)GET_ITEM(ochar_picked_palettes, ochar_picked_palettes, index)

// mkselvic
#define character_sel_anitabs   ((sint32*)ovl_start)
#define character_sel_pals      (character_sel_anitabs + FT_MOTARO)

// mkbuydt
#define buyin_module            player_heap[0x00000000]

// mkverse
#define vs_module               player_heap[0x00000050]
#define a_mklight               player_heap[0x0000007C]
#define vs_anims                player_heap[0x0000007C]
#define symbol_table            player_heap[0x000001C8]
#define a_vs_v                  player_heap[0x000002A4]
#define a_vs_s                  player_heap[0x0000037C]
#define battle_digits           player_heap[0x00000474]

#define BURNV1                  GET_ITEM(vs_anims, a_vs_v, 0)
#define BURNS1                  GET_ITEM(vs_anims, a_vs_s, 0)
#define MKLIGHT1                GET_ITEM(vs_anims, a_mklight, 0)
#define I_DRAGON                GET_ITEM(vs_anims, symbol_table, 0)
#define BOX2                    GET_ITEM(vs_anims, symbol_table, 10)

#define BATTLE0                 GET_ITEM(vs_anims, battle_digits, 0)
#define BATTLE                  ((void*)((ADDRESS)BATTLE0 - 16))

// mkbell
#define bell_module             player_heap[0x00000658]
#define bell_perm_list          player_heap[0x00000700]
#define bell2_module            player_heap[0x00000900]
#define bell_anims              player_heap[0x00000954]

#define BELLHOLE2               GET_ITEM(bell_perm_list, bell_perm_list, 0)
#define BELLHOLE1A              GET_ITEM(bell_perm_list, bell_perm_list, 1)
#define BELLHOLE1B              GET_ITEM(bell_perm_list, bell_perm_list, 2)
#define EJBSPIKE                GET_ITEM(bell_perm_list, bell_perm_list, 3)

// mktemp
#define temple_module           player_heap[0x0000079C]
#define temple_perm_list        player_heap[0x00000824]
#define temple_anims            player_heap[0x00000854]
#define a_tflame                player_heap[0x00000854]
#define a_candle_flame          player_heap[0x00000874]

#define SKTORCH1                GET_ITEM(temple_perm_list, temple_perm_list, 0)
#define SKTORCH2                GET_ITEM(temple_perm_list, temple_perm_list, 1)
#define SKTORCH3                GET_ITEM(temple_perm_list, temple_perm_list, 2)
#define SKTORCH4                GET_ITEM(temple_perm_list, temple_perm_list, 3)
#define SKTORCH5                GET_ITEM(temple_perm_list, temple_perm_list, 4)
#define SKTORCH6                GET_ITEM(temple_perm_list, temple_perm_list, 5)
#define wik1                    GET_ITEM(temple_perm_list, temple_perm_list, 6)
#define wik2                    GET_ITEM(temple_perm_list, temple_perm_list, 7)
#define wik3                    GET_ITEM(temple_perm_list, temple_perm_list, 8)
#define wik4                    GET_ITEM(temple_perm_list, temple_perm_list, 9)
#define KANDLE1                 GET_ITEM(temple_perm_list, temple_perm_list, 10)

// mkgrav
#define grave_module            player_heap[0x0000085C]
#define grave_perm_list         player_heap[0x000008FC]
#define tomb_table              player_heap[0x00000968]
#define a_moon                  player_heap[0x000009C8]
#define grave_anims             player_heap[0x000009C8]

#define MOONA28                 GET_ITEM(grave_perm_list, grave_perm_list, 13)

// mkpit
#define pit_module              player_heap[0x000009F8]
#define pit_perm_list           player_heap[0x00000A60]
#define pit_anims               player_heap[0x00000A74]
#define a_saw                   player_heap[0x00000A78]
#define a_arm2                  player_heap[0x00000AE0]
#define a_leg                   player_heap[0x00000B1C]
#define a_bone                  player_heap[0x00000B70]
#define a_blood_explode         player_heap[0x00000BB4]
#define a_pork                  player_heap[0x00000BDC]

#define SAW2                    GET_ITEM(pit_perm_list, pit_perm_list, 0)
#define SAW4                    GET_ITEM(pit_perm_list, pit_perm_list, 1)
#define SAW6                    GET_ITEM(pit_perm_list, pit_perm_list, 2)
#define THRONEWALL              GET_ITEM(pit_perm_list, pit_perm_list, 3)

// mksbst
#define subway_module           player_heap[0x00000934]
#define street_module           player_heap[0x000009B8]
#define subway_perm_list        player_heap[0x00000A34]
#define street_perm_list        player_heap[0x00000B6C]
#define train_pieces            player_heap[0x00000CD4]
#define unlit_object_table      player_heap[0x00000CE0]
#define lit_object_table        player_heap[0x00000E40]
#define street_anims            player_heap[0x00000FA0]
#define a_storm                 player_heap[0x00001208]
#define a_paper1_strt           player_heap[0x000012A4]
#define a_big_paper_strt        player_heap[0x000012CC]
#define a_lil_paper_strt        player_heap[0x000012F8]
#define a_leaf_strt             player_heap[0x00001324]
#define a_small_rock            player_heap[0x00001A98]
#define a_med_rock              player_heap[0x00001AD0]
#define a_large_rock            player_heap[0x00001B08]
#define a_crumple               player_heap[0x00001B40]
#define subflor_addr            player_heap[0x00001B74]

#define bkgd_subway_anims       street_anims
#define BKRAIL                  GET_ITEM(subway_perm_list, subway_perm_list, 0)
#define FRTRAIL                 GET_ITEM(subway_perm_list, subway_perm_list, 1)
#define RAILGLEAM               GET_ITEM(subway_perm_list, subway_perm_list, 2)
#define STBREAK1                GET_ITEM(subway_perm_list, subway_perm_list, 26)
#define STBREAK2                GET_ITEM(subway_perm_list, subway_perm_list, 27)
#define STBREAK3                GET_ITEM(subway_perm_list, subway_perm_list, 28)

#define STORM01                 GET_ITEM(street_perm_list, street_perm_list, 0)
#define MEDIUM01                GET_ITEM(street_perm_list, street_perm_list, 53)

// mkcity
#define bank_module             player_heap[0x0000097C]
#define roof_module             player_heap[0x000009D4]
#define bank_perm_list          player_heap[0x00000A70]
#define city_perm_list          player_heap[0x00000A80]
#define bank_anims              player_heap[0x00000B7C]
#define a_burn                  player_heap[0x00000BC4]
#define city_anims              player_heap[0x00000BC4]
#define a_storm_city            player_heap[0x00000BEC]
#define a_city_small_rock       player_heap[0x000011AC]
#define a_city_med_rock         player_heap[0x000011E4]
#define a_city_large_rock       player_heap[0x0000121C]
#define a_city_crumple          player_heap[0x00001254]

#define BANK_STBREAK1           GET_ITEM(bank_perm_list, bank_perm_list, 0)
#define BANK_STBREAK2           GET_ITEM(bank_perm_list, bank_perm_list, 1)
#define BANK_STBREAK3           GET_ITEM(bank_perm_list, bank_perm_list, 2)

#define CSTORM01                GET_ITEM(city_perm_list, city_perm_list, 8)
#define CITY_MEDIUM01           GET_ITEM(city_perm_list, city_perm_list, 26)

// mksoul
#define soul_module             player_heap[0x00000C0C]
#define tower_module            player_heap[0x00000CA0]
#define nowall_module           player_heap[0x00000D28]
#define soul_perm_list          player_heap[0x00000DAC]
#define tower_perm_list         player_heap[0x00000DEC]
#define soul_anims              player_heap[0x00000EC8]
#define a_soul_na_do            player_heap[0x00000F10]
#define a_torch                 player_heap[0x0000103C]
#define tower_anims             player_heap[0x0000103C]
#define a_tower_small_rock      player_heap[0x00001558]
#define a_tower_med_rock        player_heap[0x00001590]
#define a_tower_large_rock      player_heap[0x000015C8]
#define a_tower_crumple         player_heap[0x00001600]
#define soflor_addr             player_heap[0x0002AD7C]

#define SONADO1                 GET_ITEM(soul_perm_list, soul_perm_list, 0)
#define SOUL_STBREAK1           GET_ITEM(soul_perm_list, soul_perm_list, 12)
#define SOUL_STBREAK2           GET_ITEM(soul_perm_list, soul_perm_list, 13)
#define SOUL_STBREAK3           GET_ITEM(soul_perm_list, soul_perm_list, 14)

#define TOWER_MEDIUM01          GET_ITEM(tower_perm_list, tower_perm_list, 18)

// mkbrig
#define bridge_module           player_heap[0x00000338]
#define bridge_perm_list        player_heap[0x00000398]
#define bridge_anims            player_heap[0x00000428]
#define a_paper1                player_heap[0x00000428]
#define a_big_paper             player_heap[0x00000450]
#define a_lil_paper             player_heap[0x0000047C]
#define a_leaf                  player_heap[0x000004A8]

// mkportal
#define portal_module           player_heap[0x000001E4]
#define portal_perm_list        player_heap[0x00000238]
#define portal_anims            player_heap[0x00000274]
#define a_portal_zap            player_heap[0x00000274]

#define PORTAL01                GET_ITEM(portal_perm_list, portal_perm_list, 0)

// mkmock
#define mockpit_module          player_heap[0x000004C0]

// mksken
#define skdie1_module           player_heap[0x000003E4]
#define skdie2_module           player_heap[0x0000045C]
#define skdiepit_module         player_heap[0x000004C4]
#define skend_perm_list         player_heap[0x0000052C]
#define a_sknado                player_heap[0x00000568]
#define sk_anims                player_heap[0x00000568]
#define a_storm_shao            player_heap[0x00000630]

#define SSTORM01                GET_ITEM(skend_perm_list, skend_perm_list, 8)

// mkenddt
#define kanoend_module          player_heap[0x00000000]
#define sonyaend_module         player_heap[0x00000000]
#define jaxend_module           player_heap[0x00000000]
#define indianend_module        player_heap[0x00000000]
#define subzeroend_module       player_heap[0x00000000]
#define swatend_module          player_heap[0x00000000]
#define liaend_module           player_heap[0x00000000]
#define robo1end_module         player_heap[0x00000000]
#define robo2end_module         player_heap[0x00000000]
#define laoend_module           player_heap[0x00000000]
#define tuskend_module          player_heap[0x00000000]
#define sheevaend_module        player_heap[0x00000000]
#define shangend_module         player_heap[0x00000000]
#define lkangend_module         player_heap[0x00000000]
#define smokeend_module         player_heap[0x00000000]
#define godsend_module          player_heap[0x00000000]

#endif /* __mk_bkgd_h__ */
