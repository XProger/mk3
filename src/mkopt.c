/******************************************************************************
 File: mkopt.c

 Date: April 1995

 (C) Williams Entertainment

 Mortal Kombat III SONY OPTION SCREENS ROUTINES
******************************************************************************/

/* INCLUDES */
#include "system.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkutil.h"
#include "mkani.h"
#include "mkopt.h"
#include "mkinit.h"
#include "mkjoy.h"
#include "mktext.h"
#include "mkdiag.h"
#include "mkfade.h"
#include "mkguys.h"
#include "mksound.h"
#include "mkfile.h"

/***************************************************
 Joystick Remap Setup and Convert Tables
***************************************************/

OPTMAP opt_p1bridge[] =
{
	{B_TRI,&pad_tri[0]},
	{B_X,&pad_x[0]},
	{B_CIRCLE,&pad_circle[0]},
	{B_SQUARE,&pad_square[0]},
	{B_TRI,&pad_l1[0]},
	{B_X,&pad_l2[0]},
	{B_R1,&pad_r1[0]},
	{B_R2,&pad_r2[0]},
	{0,NULL}
};

OPTMAP opt_p2bridge[]=
{
	{B_TRI,&pad_tri[1]},
	{B_X,&pad_x[1]},
	{B_CIRCLE,&pad_circle[1]},
	{B_SQUARE,&pad_square[1]},
	{B_TRI,&pad_l1[1]},
	{B_X,&pad_l2[1]},
	{B_R1,&pad_r1[1]},
	{B_R2,&pad_r2[1]},
	{0,NULL}
};

static uint16 opt_hard_log[] =
{
    MASK_JHIP,
    MASK_JLOP,
    MASK_JHIK,
    MASK_JLOK,
    MASK_JRUN,
    MASK_JBLOCK,
    0x0000
};

static const char* opt_screen_list[] =
{
	"GAME KONFIGURE",
	"SOUND AND MUSIC",
	"KONTROL KONFIGURE",
	"CHEATS",
};

static const char* opt_en_dis[] =
{
    "ENABLED",
    "DISABLED",
    NULL
};

static const char* opt_off_on[] =
{
    "OFF",
    "ON",
    NULL
};

static const char* opt_on_off[] =
{
    "ON",
    "OFF",
    NULL
};

static const char* opt_diff[] =
{
    "VERY EASY",
    "EASY",
    "NORMAL",
    "HARD",
    "VERY HARD",
    NULL
};

static const char* opt_shang[] =
{
    "DISABLED",
    "OPPONENT",
    "ALL",
    NULL
};

static const char* opt_music[] =
{
    "SILENT",
    "QUIET",
    "ROCKIN'",
    "KRANKED!",
    NULL
};

static const char* opt_control[] =
{
    "HIGH PUNCH",
    "LOW PUNCH",
    "HIGH KICK",
    "LOW KICK",
    "RUN",
    "BLOCK",
    NULL
};

static const OPTLIST music_opts[]=
{
    {&f_no_sfx,         FONT_15,    OPT_TOP_Y+30*0,     OPT_TOP_X_L,    OPT_TOP_X_C,    "SOUND",            opt_on_off},
    {&f_music,          FONT_15,    OPT_TOP_Y+30*1,     OPT_TOP_X_L,    OPT_TOP_X_C,    "MUSIC",            opt_music},
    {NULL,              FONT_15,    OPT_TOP_Y+30*4,     OPT_EXIT_X,     OPT_EXIT_X,     "EXIT",             NULL}
};

static const OPTLIST control1_opts[] =
{
    {&pad_tri[0],       FONT_7,     OPT_TOP_Y+14*0,     OPT_CC_X_L + 3, OPT_CC_X1_C,    "R",                opt_control},
    {&pad_square[0],    FONT_7,     OPT_TOP_Y+14*1,     OPT_CC_X_L + 5, OPT_CC_X1_C,    "L",                opt_control},
    {&pad_circle[0],    FONT_7,     OPT_TOP_Y+14*2,     OPT_CC_X_L + 5, OPT_CC_X1_C,    "C",                opt_control},
    {&pad_x[0],         FONT_7,     OPT_TOP_Y+14*3,     OPT_CC_X_L + 4, OPT_CC_X1_C,    "A",                opt_control},
    {&pad_r2[0],        FONT_7,     OPT_TOP_Y+14*4,     OPT_CC_X_L + 4, OPT_CC_X1_C,    "P",                opt_control},
    {&pad_r1[0],        FONT_7,     OPT_TOP_Y+14*5,     OPT_CC_X_L + 4, OPT_CC_X1_C,    "B",                opt_control},
    {&pad_l2[0],        FONT_7,     OPT_TOP_Y+14*6,     OPT_CC_X_L - 3, OPT_CC_X1_C,    "A B",              opt_control},
    {&pad_l1[0],        FONT_7,     OPT_TOP_Y+14*7,     OPT_CC_X_L - 4, OPT_CC_X1_C,    "B C",              opt_control},
    {NULL,              FONT_15,    OPT_TOP_Y+30*4,     OPT_CC_X1_C-24, OPT_CC_X1_C-24, "EXIT",             NULL}
};

static const OPTLIST control2_opts[] =
{
    {&pad_tri[1],       FONT_7,     OPT_TOP_Y+14*0,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_square[1],    FONT_7,     OPT_TOP_Y+14*1,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_circle[1],    FONT_7,     OPT_TOP_Y+14*2,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_x[1],         FONT_7,     OPT_TOP_Y+14*3,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_r2[1],        FONT_7,     OPT_TOP_Y+14*4,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_r1[1],        FONT_7,     OPT_TOP_Y+14*5,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_l2[1],        FONT_7,     OPT_TOP_Y+14*6,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {&pad_l1[1],        FONT_7,     OPT_TOP_Y+14*7,     OPT_CC_X_L,     OPT_CC_X2_C,    NULL,               opt_control},
    {NULL,              FONT_15,    OPT_TOP_Y+30*4,     OPT_CC_X2_C-24, OPT_CC_X2_C-24, "EXIT",             NULL}
};

static const OPTLIST game_opts[] =
{
    {&cmos_diff,        FONT_15,    OPT_TOP_Y+20*0,    OPT_TOP_X_L,    OPT_TOP_X_C,    "DIFFICULTY",       opt_diff},
    {&f_no_violence,    FONT_15,    OPT_TOP_Y+20*1,    OPT_TOP_X_L,    OPT_TOP_X_C,    "VIOLENCE LEVEL",   opt_on_off},
    {&f_no_blood,       FONT_15,    OPT_TOP_Y+20*2,    OPT_TOP_X_L,    OPT_TOP_X_C,    "BLOOD",            opt_on_off},
    {&f_shang_morph,    FONT_15,    OPT_TOP_Y+20*3,    OPT_TOP_X_L,    OPT_TOP_X_C,    "SHANG MORPH",      opt_shang},
    {&f_no_clock,       FONT_15,    OPT_TOP_Y+20*4,    OPT_TOP_X_L,    OPT_TOP_X_C,    "CLOCK",            opt_en_dis},
    {&f_no_vs,          FONT_15,    OPT_TOP_Y+20*5,    OPT_TOP_X_L,    OPT_TOP_X_C,    "VS SCREEN",        opt_en_dis},
    {NULL,              FONT_15,    OPT_TOP_Y+30*4,    OPT_EXIT_X,     OPT_EXIT_X,     "EXIT",             NULL}
};

static const OPTLIST cheat_opts[] =
{
    {&f_freeplay,       FONT_15,    OPT_TOP_Y+20*0,    OPT_TOP_X_L,    OPT_TOP_X_C,    "FREE PLAY",        opt_off_on},
    {&f_smoke,          FONT_15,    OPT_TOP_Y+20*1,    OPT_TOP_X_L,    OPT_TOP_X_C,    "SMOKE",            opt_off_on},
    {&f_unlim_fatal,    FONT_15,    OPT_TOP_Y+20*2,    OPT_TOP_X_L,    OPT_TOP_X_C,    "FATALTITY TIME",   opt_on_off},
    {&f_level_select,   FONT_15,    OPT_TOP_Y+20*3,    OPT_TOP_X_L,    OPT_TOP_X_C,    "LEVEL SELECT",     opt_off_on},
    {&f_one_win,        FONT_15,    OPT_TOP_Y+20*4,    OPT_TOP_X_L,    OPT_TOP_X_C,    "1 ROUND MATCH",    opt_off_on},
    {&f_nopower,        FONT_15,    OPT_TOP_Y+20*5,    OPT_TOP_X_L,    OPT_TOP_X_C,    "1 HIT DEATH",      opt_off_on},
    {NULL,              FONT_15,    OPT_TOP_Y+30*4,    OPT_EXIT_X,     OPT_EXIT_X,     "EXIT",             NULL}
};

static const OPTLIST *opt_tables[] =
{
    game_opts,
    music_opts,
    control1_opts,
    cheat_opts
};

void option_select(uint16 scrnindex);
void opt_proc(uint32 mask, const OPTLIST *opt_table, const char *title, uint32 player);

#define MAX_OPT     32

/******************************************************************************
 Function: void opt_pad_setup(OPTMAP *omap, uint16 *padmap)

 By: David Schwartz

 Date: April 1995

 Parameters: omap - init table
						 index - 0=p1 1=p2

 Returns: None

 Description: read the current logical joystick values and convert them to viewable
							indecies for the option remap routines

 pad?_map_table[X] -> logical hardware value -> display object index
******************************************************************************/
void opt_pad_setup(OPTMAP *omap, uint16 *padmap)
{
    uint16 log_hard_val;

    while (omap->storage != NULL)
    {
        /* retrieve current logical hardware value from remap table */
        log_hard_val = *(padmap + omap->b_index);

        /* assign storage, dispaly object index with correct index type */
        switch (log_hard_val)
        {
            case MASK_JHIP:
                *(omap->storage) = OCL_HP;
                break;
            case MASK_JLOP:
                *(omap->storage) = OCL_LP;
                break;
            case MASK_JHIK:
                *(omap->storage) = OCL_HK;
                break;
            case MASK_JLOK:
                *(omap->storage) = OCL_LK;
                break;
            case MASK_JRUN:
                *(omap->storage) = OCL_RUN;
                break;
            case MASK_JBLOCK:
                *(omap->storage) = OCL_BLOCK;
                break;
            default:
                *(omap->storage) = OCL_OFF;
                break;
        }
        omap++;
    }

    return;
}

/******************************************************************************
 Function: void opt_pad_remap(OPTMAP *omap, uint16 *padmap)

 By: David Schwartz

 Date: April 1995

 Parameters: omap - init table
						 index - 0=p1 1=p2

 Returns: None

 Description: converts readable index into logical hardware value and stores into remap table

 display object index -> logical hardware value -> pad?_map_table[X]
******************************************************************************/
void opt_pad_remap(OPTMAP *omap, uint16 *padmap)
{
    uint16 log_hard_val;

    while (omap->storage != NULL)
    {
        /* retrieve current display index */
        log_hard_val=opt_hard_log[*(omap->storage)];

        /* assign storage, dispaly object index with correct index type */
        *(padmap+omap->b_index)=log_hard_val;

        omap++;
    }

    return;
}


/******************************************************************************
 Function: void opt_main(void)

 By: David Schwartz

 Date: March 1995

 Parameters: None

 Returns: None

 Description:	main routine for the options
******************************************************************************/
void opt_main(void)
{
    OBJECT *obj;
    PROCESS *ptemp;
    PROCESS *pcube;
    uint32 jpad;

    current_proc->pdata.p_store5 = gstate;		// save current state so we can restore it

    gstate = GS_OPTIONS;					// set game state so that we don't have multiple copies runned

    murder_myoinit();
    f_doscore = 0;

    //WIN95:KLUDGE TO CONFIG CD SOUND TO ON AND OFF ONLY 
    if (f_music > 1)
        f_music = 1;

    /* generic sound effects load */
    sound_module_load(SMOD_SELECT);
    //play_generic_tune(TRK_OPT_ATTRACT);
    psxcd_play_at_andloop(TRK_OPT_ATTRACT, cd_vol_tbl[f_music], 2, 0,
        TRK_OPT_ATTRACT, cd_vol_tbl[f_music], 2, 3000);

    f_load = 0;

    for (;;)
    {
        murder_myoinit_score();

        do_background(BKGD_MK3_OPTION);
        //init_background_module(options_module);
        //multi_plane();
        //dlists=dlists_bogus;

        /* setup and create spinning cube */
        current_proc->pdata.p_store1 = OPT_START;			// which cube face where on

        pcube = CREATE(PID_OPTION, opt_logo);
        pcube->a10 = OPT_START;					// current cube face
        pcube->a11 = 0;						// cube not spinning

        /* setup and create spinning dragon */
        gso_dmawnz_ns(obj, (OIMGTBL*)&POLE01, &options_anims, PFLAG_CLEAR);
        alloc_cache((OIMGTBL*)&POLE01, &options_anims, obj);
        insert_object(obj, &objlst);
        obj->ozval = 2;
        obj->oxpos.u.intpos = OPT_DRAGON_X;
        obj->oypos.u.intpos = OPT_DRAGON_Y;

        //process_sleep(2);
        //fadein_jsrp(0x16); // TODO fade in

        ptemp = CREATE(PID_BANI, opt_dragon);
        ptemp->a10 = DRAGON_SPIN;
        current_proc->pdata.p_store2 = (ADDRESS)ptemp;			// keep ptr to dragon so that we can control him

        current_proc->a10 = 0;					// joy debounce
        /* main select loop */
        for (;;)
        {
            process_sleep(1);

            if (current_proc->a10 != 0)
            {
                current_proc->a10--;
            }

            jpad = pad_hit_state;

            if (jpad)
            {
                current_proc->a10 = IN_UI_DELAY;
            }

            if (jpad & (P1P2_ACTION | (MASK_START | (MASK_START << 16))))
            {
                ptemp = (PROCESS*)current_proc->pdata.p_store2;			// get dragon spin process and tell him to finish
                ptemp->a10 = DRAGON_FINISH;
                break;
            }

            if (current_proc->a10 == 0)
            {
                jpad = swcurr.padvalue;
            }

            if (pcube->a11 == 0 && jpad & (P1P2_LEFT|P1P2_RIGHT|P1P2_UP|P1P2_DOWN))
            {
                if ((jpad & P1P2_LEFT) && current_proc->pdata.p_store1 != OPT_CREDIT)
                {
                    /* turn cube to the left */
                    if (current_proc->a10 == 0)
                    {
                        current_proc->a10 = IN_UI_DEBOUNCE;
                    }

                    if (current_proc->pdata.p_store1 == 0)
                    {
                        current_proc->pdata.p_store1 = OPT_MAX_SEL;
                    }
                    else
                    {
                        current_proc->pdata.p_store1--;
                    }

                    pcube->a10 = current_proc->pdata.p_store1;			// set new cube face
                    tsound(0x5e);

                }
                else if ((jpad & P1P2_RIGHT) && current_proc->pdata.p_store1 != OPT_CREDIT)
                {
                    /* turn cube to the right */
                    if (current_proc->pdata.p_store1 == OPT_MAX_SEL)
                    {
                        current_proc->pdata.p_store1 = 0;
                    }
                    else
                    {
                        current_proc->pdata.p_store1++;
                    }

                    pcube->a10 = current_proc->pdata.p_store1;			// set new cube face
                    tsound(0x5e);

                }
                else if (jpad & P1P2_UP)
                {
                    if (current_proc->pdata.p_store1 == OPT_START && f_cheat_menu != 0)
                    {
                        /* ONLY START CAN GOTO CREDITS w/ cheats enabled */
                        current_proc->pdata.p_store1 = pcube->a10 = OPT_CREDIT;
                        tsound(0x5e);
                    }
                }
                else if (jpad & P1P2_DOWN)
                {
                    if (current_proc->pdata.p_store1 == OPT_CREDIT)
                    {
                        /* ONLY CREDIT CAN GOTO START */
                        current_proc->pdata.p_store1 = pcube->a10 = OPT_START;
                        tsound(0x5e);
                    }
                }

                if (current_proc->a10 == 0)
                {
                    current_proc->a10 = IN_UI_DEBOUNCE;
                }
            }
        }

        /* selection made, do it */
        while (ptemp->a10 != DRAGON_STOP)
        {
            process_sleep(1);   // wait for dragon to stop spinning
        }

        //process_sleep(30); // TODO removed extra sleep on option select
        //fast_fadeout_jsrp(20); // TODO fadeout

        murder_myoinit_score();

        switch (current_proc->pdata.p_store1)
        {
            case OPT_START:     // ready to start playing
            {
                gstate = current_proc->pdata.p_store5;
                //WIN95: CD just to make sure it's really stoped
                if (!f_music)
                    psxcd_stop();
                return;
            }

            case OPT_GAME:      // game options
            {
                option_select(OPT_SCRN_GAME);
                break;
            }

            case OPT_MUSIC:     // music options
            {
                option_select(OPT_SCRN_MUSIC);
                //WIN95: CD hack silence music after selection 
                if (!f_music)
                    psxcd_pause();
                else
                    psxcd_restart(cd_vol_tbl[f_music]);
                break;
            }

            case OPT_CONTROL:   // joystick configuration
            {
                opt_pad_setup(opt_p1bridge,pad1_map_tbl);
                opt_pad_setup(opt_p2bridge,pad2_map_tbl);
                option_select(OPT_SCRN_CONTROLS);
                opt_pad_remap(opt_p1bridge,pad1_map_tbl);
                opt_pad_remap(opt_p2bridge,pad2_map_tbl);
                break;
            }

            case OPT_CREDIT:
            {
                murder_myoinit_score();
                if (f_cheat_menu)
                {
                    option_select(OPT_SCRN_CHEAT);
                }
                break;
            }
        }
    }
}

/******************************************************************************
 Function: void opt_dragon(void)

 By: David Schwartz

 Date: March 1995

 Parameters: None

 Returns: None

 Description:	show the dragon part
******************************************************************************/
void opt_dragon(void)
{
	OBJECT *obj=current_proc->pa8;

	current_proc->pa9=(ADDRESS*)&a_opt_dragon;
	init_anirate(DRAGON_SPIN_SLOW);								  

	while (1)
	{
		switch (current_proc->a10)
		{
			case DRAGON_SPIN:
				if (GET_LONG(current_proc->pa9)==ANI_END)
					current_proc->pa9=(ADDRESS*)&a_opt_dragon;				// at end restart
				next_anirate();
				process_sleep(1);
				break;
			case DRAGON_FINISH:
				tsound(0x5f);
				init_anirate(DRAGON_SPIN_FAST);				// spin faster
				while (GET_LONG(current_proc->pa9)!=ANI_END)
				{
					next_anirate();							// spin until revolved around completely
					process_sleep(1);
				}

				/* spin one more time */
				tsound(0x5f);
				current_proc->pa9=(ADDRESS*)&a_opt_dragon;
				while (GET_LONG(current_proc->pa9)!=ANI_END)
				{
					next_anirate();							// spin until revolved around completely
					process_sleep(1);
				}

				current_proc->pa9=(ADDRESS*)&a_opt_dragon;
				frame_a9(obj);				// show first frame
				current_proc->a10=DRAGON_STOP;			// all done wait forever
			case DRAGON_STOP:
				wait_forever();
				break;
		}
	}
}

/******************************************************************************
 Function: void opt_logo(void)

 By: David Schwartz
			 
 Date: March 1995

 Parameters: None

 Returns: None

 Description:	show the logo part
******************************************************************************/
void opt_logo(void)
{
	OBJECT *obj;

	current_proc->pdata.p_store1=current_proc->a10;			// get current face

	gso_dmawnz_ns(obj, (OIMGTBL*)&FRAME01,&options_anims,PFLAG_CLEAR);
	alloc_cache((OIMGTBL*)&FRAME01,&options_anims,obj);
	insert_object(obj,&objlst);
	obj->ozval=0;
	obj->oxpos.u.intpos=OPT_CUBE_X;			// start at left edge
	obj->oypos.u.intpos=OPT_CUBE_Y;

	while (1)
	{
		if (current_proc->a10==current_proc->pdata.p_store1)
			process_sleep(1);						// no change do nada
		else
		{
			/* time to change */
			current_proc->a11=1;				// set spinning flag

			if ( current_proc->a10==OPT_CREDIT || current_proc->pdata.p_store1==OPT_CREDIT)
			{
				current_proc->pa9=(ADDRESS*)&a_credit;

				if ( current_proc->pdata.p_store1==OPT_CREDIT)
					find_part2();

				framew(CUBE_SPIN);
			}
			else
			{
				/* determine spin direction */
				if (((current_proc->pdata.p_store1+1) & 3)==current_proc->a10)
				{
					/* spin right */
					current_proc->pa9=(ADDRESS*)&a_logo;
					find_part_a14(current_proc->pdata.p_store1+1);			// set at current
					framew(CUBE_SPIN);
				}
				else
				{
					/* spin left */
					current_proc->pa9=(ADDRESS*)&a_logo;
					find_part_a14(current_proc->a10+1+4);			// set at current
					framew(CUBE_SPIN);
				}
			}

			current_proc->pdata.p_store1=current_proc->a10;			// set new current
			current_proc->a11=0;									// done spinning, ready to do more
		}
	}
}

static void opt_p2control(void)
{
    opt_proc(OPT_P2MASK, control2_opts, NULL, 1);
    //kontrol_opt_proc();
    process_suicide();
}

hString add_str(sint32 font, sint32 oid, const char *str, sint16 x, sint16 y, uint16 *pal, uint32 routine)
{
    fnt_state.fnt_num = font;
    fnt_state.fnt_spacing = (font == FONT_15) ? -1 : 0;
    fnt_state.fnt_posx = x;
    fnt_state.fnt_posy = y;
    fnt_state.fnt_pal = pal;
    fnt_state.fnt_routine = routine;
    fnt_state.fnt_sleep = -oid;
    return mk_printf(str);
}

/******************************************************************************
 Function: void option_select(uint16 scrnindex)

 By: David Schwartz

 Date: April 1995

 Parameters: scrnindex = which option screen
			0 - game configure
			1 - music configure
			2 - control configure

 Returns: None

 Description:	game selection options
******************************************************************************/
void option_select(uint16 scrnindex)
{
    load_bkgd = BKGD_MK3_COINOPT;

    init_background_module(&optcoin_module);
    multi_plane();

    f_novel = 1;            // disable velocities // TODO wtf?
    opt_done = 0;           // # of process using routine
    current_proc->a11 = scrnindex;
	
    // init_scrn_controls();


    /* activate 2nd player controls */

    if (scrnindex == OPT_SCRN_CONTROLS)
    {
        CREATE(PID_OPTCONTROL, opt_p2control);
        opt_proc(OPT_P1MASK, opt_tables[scrnindex], opt_screen_list[scrnindex], 0);
    }
    else
    {
        opt_proc(OPT_P1MASK | OPT_P2MASK, opt_tables[scrnindex], opt_screen_list[scrnindex], 0);
    }

    while (opt_done != 0)
        process_sleep(1);

    pad_hit_state = 0; // just in case
    //fadeout_jsrp(0x30);						// TODO fade down
}

void set_pal(const OPTLIST *opt, uint16 *pal)
{
    OBJECT *obj;
    uint32 oid;

    oid = (current_proc->pdata.p_store1 * 2 + 0) + current_proc->pdata.p_store5; // label index + base oid

    if (opt->var)
    {
        oid += 1; // it has var -> use choice index
    }

    obj = (OBJECT*)&objlst2;
    while (obj->olink != NULL)
    {
        obj = obj->olink;
        if (obj->oid == oid)
        {
            obj->opal = pal;
        }
    }
}

void set_choice(const OPTLIST *opt)
{
    uint32 oid = (current_proc->pdata.p_store1 * 2 + 1) + current_proc->pdata.p_store5; // choice index + base oid

    koc2(&objlst2, oid, 0xFFFF);
    if (opt)
    {
        add_str(opt->font, oid, opt->choicetbl[*opt->var], opt->xchoice, opt->y, OPT_HILITE_COLOR, STRCNRMO_SCR);
    }
}

sint32 init_option_table(const char *title, const OPTLIST *otbl)
{
    uint32 value;
    uint32 index = 0;
    uint32 base_oid;
    
    base_oid = current_proc->pdata.p_store5;

    if (title)
    {
        add_str(FONT_15, OID_TEXT, title, 160, 16, OPT_NORMAL_COLOR, STRCNRMOS_SCR);
    }

    while (1)
    {
        /* Create Label Object */
        if (otbl->label != NULL)
        {
            add_str(otbl->font, base_oid + index * 2 + 0, otbl->label, otbl->xlabel, otbl->y, OPT_NORMAL_COLOR, STRRNRMO_SCR);
        }

        /* Create Choice Object */
        if (otbl->choicetbl != NULL)
        {
            add_str(otbl->font, base_oid + index * 2 + 1, otbl->choicetbl[*otbl->var], otbl->xchoice, otbl->y, OPT_NORMAL_COLOR, STRCNRMO_SCR);
        }

        index++;

        if (otbl->var == NULL) // EXIT
            break;

        otbl++;
    }

    return index;
}

void option_exit(uint32 jpad)
{
    if (jpad & OPTION_EXIT)
    {
        current_proc->pdata.p_store6 = 0;
    }
}

void option_toggle(uint32 jpad, const OPTLIST *opt)
{
    if (!opt->choicetbl)
        return;

    if (jpad & P1P2_RIGHT)
    {
        set_choice(NULL);
        opt->var[0]++;
        if (!opt->choicetbl[*opt->var])
            *opt->var = 0;
        set_choice(opt);
    }
    else if (jpad & P1P2_LEFT)
    {
        set_choice(NULL);
        if (opt->var[0] == 0)
        {
            while (opt->choicetbl[*opt->var])
                opt->var[0]++;
        }
        opt->var[0]--;
        set_choice(opt);
    }
    else
        return;

    if (current_proc->a10 == 0)
    {
        current_proc->a10 = IN_UI_DEBOUNCE;
    }
}

/******************************************************************************
 Function: void opt_proc(uint32 mask, const OPTLIST *opt_table, const char *title, uint32 player)

 By: David Schwartz

 Date: April 1995

 Parameters:
				current_proc->pdata.p_store7 - joystick mask
								(OPT_P1MASK - player 1 joystick only)
								(OPT_P2MASK - player 2 joystick only)
 				current_proc->a11 = which option screen table to use
					0 = game configure
					1 = music configure
					2 = p1 control configure
					3 = p2 control configure
					4 = cheat screen

 Returns: None

 Description:	game selection options
******************************************************************************/
void opt_proc(uint32 mask, const OPTLIST *opt_table, const char *title, uint32 player)
{
    const OPTLIST *opt;
    uint32 jpad;

    opt = opt_table;

    /* setup all parameters, display and stuff for options */
    current_proc->a10 = 0;                  // debounce
    current_proc->pdata.p_store1 = 0;       // current entry pos
    current_proc->pdata.p_store5 = OID_OPT + player * MAX_OPT;
    current_proc->pdata.p_store6 = 1;
    opt_done = 1;

    current_proc->a11 = init_option_table(title, opt_table); // max # of entries

    set_pal(opt, OPT_HILITE_COLOR);

    while (current_proc->pdata.p_store6 && opt_done != 0)
    {
        process_sleep(1);

        if (current_proc->a10 != 0)
        {
            current_proc->a10--;
        }

        /* check for cursor movement */
        jpad = pad_hit_state & mask;

        if (jpad)
        {
            current_proc->a10 = IN_UI_DELAY;
        }

        if (current_proc->a10 == 0)
        {
            jpad = swcurr.padvalue & mask;
        }

        if (jpad & (P1P2_UP|P1P2_DOWN))
        {
            if (jpad & P1P2_UP)
            {
                set_pal(opt, OPT_NORMAL_COLOR);
                if (current_proc->pdata.p_store1 == 0) // index wrapping
                {
                    current_proc->pdata.p_store1 = current_proc->a11 - 1;
                }
                else
                {
                    current_proc->pdata.p_store1--;
                }
                opt = opt_table + current_proc->pdata.p_store1;
                set_pal(opt, OPT_HILITE_COLOR);

                tsound(0x0c);
            }
            else if (jpad & P1P2_DOWN)
            {
                set_pal(opt, OPT_NORMAL_COLOR);
                current_proc->pdata.p_store1++;
                if (current_proc->pdata.p_store1 == current_proc->a11) // index wrapping
                {
                    current_proc->pdata.p_store1 = 0;
                }
                opt = opt_table + current_proc->pdata.p_store1;
                set_pal(opt, OPT_HILITE_COLOR);

                tsound(0x0c);
            }

            if (current_proc->a10 == 0)
            {
                current_proc->a10 = IN_UI_DEBOUNCE;
            }
        }

        if (opt->var)
        {
            option_toggle(jpad, opt);
        }
        else
        {
            option_exit(jpad);
        }
    }
    opt_done = 0;

	return;
}
