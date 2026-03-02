/******************************************************************************
 File: mkscore.c

 Date: Dec 1994

 (C) Williams Entertainment

 Mortal Kombat III vs Routines
******************************************************************************/

/* INCLUDES */
#include "system.h"
#include "mkbkgd.h"
#include "mkos.h"
#include "mkutil.h"
#include "mkani.h"
#include "mkmain.h"
#include "mkguys.h"
#include "mkgame.h"
#include "mkfile.h"
#include "mkscore.h"
#include "mkdiag.h"
#include "mkobj.h"

short name_wp[][2]=
{
    {26,0},     // p kano
    {30,26},    // p sonya
    {19,56},    // p jax
    {53,75},    // p nightwolf
    {44,128},   // p subzero
    {41,172},   // p stryker
    {31,213},   // p sindel
    {36,244},   // p sektor
    {32,280},   // p cyrax
    {48,312},   // p kunglao
    {30,360},   // p kabal
    {34,390},   // p sheeva
    {66,424},   // p shang tsung
    {43,490},   // p liu kang
    {32,533},   // p smoke
    {39,565},   // p motaro
    {54,604},   // p shao kahn
    {62,658}    // p noob
};

uint8 score_nums_width[] =
{
    9, // 0
    6, // 1
    9, // 2
    8, // 3
    8, // 4
    8, // 5
    8, // 6
    9, // 7
    8, // 8
    8  // 9
};

uint8 score_nums_off[] =
{
    0,  // 0 - 9px
    9,  // 1 - 6px
    15, // 2 - 9px
    24, // 3 - 8px
    32, // 4 - 8px
    40, // 5 - 8px
    48, // 6 - 8px
    56, // 7 - 9px
    65, // 8 - 8px
    73  // 9 - 8px
};

uint8 clock_nums_off[] =
{
    0,
    9,
    16,
    25,
    34,
    43,
    52,
    61,
    70,
    79
};

uint8 clock_nums_width[] =
{
    9,
    7,
    9,
    9,
    9,
    9,
    9,
    9,
    9,
    9
};

/******************************************************************************
 Function: void setup_score_ram(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	init things so we can display the score area stuff
******************************************************************************/
void setup_score_ram(void)
{
	CPENTRY *sr_ptr;

	f_doscore=0;					// flag: dont do score area DMAS
	sr_ptr=score_ram;

	/* win knotches (4 entries, 1-2-3-4) */
	SET_SCORE_RAM(sr_ptr,P1_K1_X,P_KNOTCH_Y,MKMEDAL2,0);		// p1 notch #1 = NULL
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P1_K2_X,P_KNOTCH_Y,MKMEDAL2,0);		// p1 notch #2 = NULL
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P2_K1_X,P_KNOTCH_Y,MKMEDAL2,0);		// p2 notch #1 = NULL
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P2_K2_X,P_KNOTCH_Y,MKMEDAL2,0);		// p2 notch #2 = NULL
	sr_ptr++;

	/* coin message/ player score (2 entries) (5-6) */
	SET_SCORE_RAM(sr_ptr,0,0,BAR_NULL,0);		// p1 = null entry
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,0,0,BAR_NULL,0);		// p2 = null entry
	sr_ptr++;

	/* character names in front of powerbars (2 entries) (7-8) */
    SET_SCORE_RAM(sr_ptr, P1_BACKBAR_X + 3, BACKBAR_Y + 1, P1_NAME_SPEC, 1); // p1 name
	sr_ptr++;
    SET_SCORE_RAM(sr_ptr, P2_BACKBAR_X + BACKBAR_WIDTH - 3 - name_wp[p2_name_char][0], BACKBAR_Y + 1, P2_NAME_SPEC, 1);  // p2 name
	sr_ptr++;

	/* solid color powerbars (2 entries) (9-10) */
    SET_SCORE_RAM(sr_ptr, P1_BACKBAR_X + 1, BACKBAR_Y + 1, P1_BACKPWR_SPEC, get_safe_powerbar(&p1_bar));		// p1 backdrop for powerbar
	sr_ptr++;
    SET_SCORE_RAM(sr_ptr, P2_BACKBAR_X + BACKBAR_WIDTH - 1, BACKBAR_Y + 1, P2_BACKPWR_SPEC, get_safe_powerbar(&p2_bar));		// p2 backdrop for powerbar
	sr_ptr++;

	/* clock digits (2 entries) (11-12) */
	SET_SCORE_RAM(sr_ptr,CLOCK_TENS_X,CLOCK_TENS_Y,COUNTDOWN_9,1);		// clock tens init with 9
	sr_ptr++;

	SET_SCORE_RAM(sr_ptr,CLOCK_ONES_X,CLOCK_ONES_Y,COUNTDOWN_9,1);		// clock ones init with 9
	sr_ptr++;

	/* score digits for player "# of wins" (6 entries) (13-14-15-16-17-18) */
	SET_SCORE_RAM(sr_ptr,P1_MSG_X+0*DIGIT_SIZE,P1_MSG_Y,X_SHADNUM0,1);		// p1 digit #1 (hundreds)
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P1_MSG_X+1*DIGIT_SIZE,P1_MSG_Y,X_SHADNUM0,1);		// p1 digit #1 (tens)
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P1_MSG_X+2*DIGIT_SIZE,P1_MSG_Y,X_SHADNUM0,1);		// p1 digit #1 (ones)
	sr_ptr++;

	SET_SCORE_RAM(sr_ptr,P2_MSG_X+0*DIGIT_SIZE,P2_MSG_Y,X_SHADNUM0,1);		// P2 digit #1 (hundreds)
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P2_MSG_X+1*DIGIT_SIZE,P2_MSG_Y,X_SHADNUM0,1);		// P2 digit #1 (tens)
	sr_ptr++;
	SET_SCORE_RAM(sr_ptr,P2_MSG_X+2*DIGIT_SIZE,P2_MSG_Y,X_SHADNUM0,1);		// P2 digit #1 (ones)
	sr_ptr++;

	/* turbo bars (19-20) */
    SET_SCORE_RAM(sr_ptr, P1_TURBO_X + 1, P1_TURBO_Y + 1, P1_TURBO_SPEC, 1);
	sr_ptr++;
    SET_SCORE_RAM(sr_ptr, P2_TURBO_X + TURBOBAR_WIDTH - 1, P2_TURBO_Y + 1, P2_TURBO_SPEC, 1);
	sr_ptr++;

	/* backdrops for powerbars (2 entries) (21-22) */
	SET_SCORE_RAM(sr_ptr,P1_BACKBAR_X,BACKBAR_Y,PWRBAR_LA,1);		// p1 bar backdrop
	sr_ptr++;

	SET_SCORE_RAM(sr_ptr,P2_BACKBAR_X + BACKBAR_WIDTH - 1,BACKBAR_Y,PWRBAR_RA,1);		// p2 bar backdrop
	sr_ptr++;

	return;

}

/******************************************************************************
 Function: void update_win_counters(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	update p1 & p2 win counters
******************************************************************************/
sint32 uwc_width(sint32 wiar)
{
    sint32 digit;
    sint32 width = 0;

    digit = wiar / 100;
    if (digit)
    {
        wiar -= digit * 100;
        width += score_nums_width[digit];
    }

    digit = wiar / 10;
    width += score_nums_width[digit];

    digit = wiar - digit * 10;
    width += score_nums_width[digit];

    return width;
}

void update_win_counters(void)
{
    sint32 pos;

    /* update player 1 */
    if (p1_state == PS_ACTIVE)
    {
        pos = P1_MSG_X + WINS_WIDTH + 3;
        uwc_stuff(p1_wiar, entry_13, pos, P1_MSG_Y);

        // coordinate for player 1 "WINS:" image
        entry_6->x0 = P1_MSG_X;
        entry_6->y0 = P1_MSG_Y;
    }

    /* update player 2 */
    if (p2_state == PS_ACTIVE)
    {
        pos = P2_MSG_X - uwc_width(p2_wiar);
        uwc_stuff(p2_wiar, entry_16, pos, P2_MSG_Y);

        // coordinate for player 1 "WINS:" image
        entry_5->y0 = P2_MSG_Y;
        entry_5->x0 = pos - WINS_WIDTH - 3;
    }
}

/******************************************************************************
 Function: void uwc_stuff(uint16 pwiar,CPENTRY *sr_ptr,uint16 xpos,uint16 ypos)

 By: David Schwartz

 Date: Dec 1994

 Parameters: pwiar - # of wins in a row
			 sr_ptr - ptr to start of score ram to fill
		  	 xpos - x position for message
			 ypos - y position for message

 Returns: None

 Description:	setup ram entry for wins counter stuff
******************************************************************************/
void uwc_stuff(uint16 pwiar, CPENTRY *sr_ptr, uint16 xpos, uint16 ypos)
{
    uint16 digit;

    /* clear ones, tens, hundreds digit display */
    (sr_ptr + 0)->disp_flag = 0;
    (sr_ptr + 1)->disp_flag = 0;
    (sr_ptr + 2)->disp_flag = 0;

    /* make each digit prove it should be displayed */
    if ((digit = (pwiar / 100)) != 0)
    {
        pwiar -= digit * 100;                       // take off 100's
        /* update_score_digit (100's) */
        SET_SCORE_RAM(sr_ptr, xpos, ypos, X_SHADNUM0 + digit, 1);
        xpos += score_nums_width[digit];
    }

    /* update_score_digit (10's) */
    sr_ptr++;                               // next entry
    digit = pwiar / 10;
    pwiar -= digit * 10;                    // take off 10's
    SET_SCORE_RAM(sr_ptr, xpos, ypos, X_SHADNUM0 + digit, 1);
    xpos += score_nums_width[digit];

    /* update_score_digit (1's) */
    sr_ptr++;                               // next entry
    digit = pwiar;
    SET_SCORE_RAM(sr_ptr, xpos, ypos, X_SHADNUM0 + digit, 1);
}

/******************************************************************************
 Function: void update_clock_digit(CPENTRY *sr_ptr,uint16 xpos,uint16 ypos,uint16 digit)

 By: David Schwartz

 Date: Dec 1994

 Parameters: sr_ptr - score ram entry
			 xpos - xpos of digit
			 ypos - ypos of digit
			 digit - digit to display

 Returns: None

 Description:	update a clock digit
******************************************************************************/
void update_clock_digit(CPENTRY *sr_ptr,uint16 xpos,uint16 ypos,uint16 digit)
{
    SET_SCORE_RAM(sr_ptr, xpos + (CLOCK_NUMS_WIDTH - clock_nums_width[digit]), ypos, COUNTDOWN_0 + digit, 1);
}

/******************************************************************************
 Function: void update_knotches(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	updates the ram so the correct "knotches" state
                is represented in the score area.
******************************************************************************/
void update_knotches(void)
{
	switch (p1_matchw)
	{
		case 0:
			p1_knotch1->disp_flag=0;
			p1_knotch2->disp_flag=0;
			break;
		case 1:
			p1_knotch1->disp_flag=1;
			p1_knotch2->disp_flag=0;
			break;
		case 2:
			p1_knotch1->disp_flag=1;
			p1_knotch2->disp_flag=1;
			break;
	}

	switch (p2_matchw)
	{
		case 0:
			p2_knotch1->disp_flag=0;
			p2_knotch2->disp_flag=0;
			break;
		case 1:
			p2_knotch1->disp_flag=1;
			p2_knotch2->disp_flag=0;
			break;
		case 2:
			p2_knotch1->disp_flag=1;
			p2_knotch2->disp_flag=1;
			break;
	}
}

/******************************************************************************
 Function: void qwerty(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	update the powerbar dither every vblank
******************************************************************************/
void qwerty(void)
{

#if 0			// routine not needed since, we are using hardware to do what that do here
	if (entry_21->cpentry==PWRBAR_LA)
	{
		entry_21->cpentry=PWRBAR_LA;	//b
		entry_22->cpentry=PWRBAR_RA;
	}
	else
	{
		entry_21->cpentry=PWRBAR_LA;
		entry_22->cpentry=PWRBAR_RA;
	}
#endif

	return;
}

/******************************************************************************
 Function: void update_pmsg(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	Update player messages
******************************************************************************/
void update_pmsg(void)
{
    PROCESS *ptemp;

    /* player 1 message */
    if (p1_state == PS_ACTIVE)
    {
        SET_SCORE_RAM(entry_6, P1_MSG_X, P1_MSG_Y, X_SHADWINS, 1);
    }
    else
    {
        entry_13->disp_flag = 0;
        entry_14->disp_flag = 0;
        entry_15->disp_flag = 0;
        SET_SCORE_RAM(entry_6, P1_SIC_X, P1_SIC_Y, PUSHSTART, 1);
    }

    /* player 2 message */
    if (p2_state == PS_ACTIVE)
    {
        SET_SCORE_RAM(entry_5, P2_MSG_X, P2_MSG_Y, X_SHADWINS, 1);
    }
    else
    {
        entry_16->disp_flag = 0;
        entry_17->disp_flag = 0;
        entry_18->disp_flag = 0;
        SET_SCORE_RAM(entry_5, P2_SIC_X, P2_SIC_Y, PUSHSTART, 1);
    }

    if ((ptemp = process_exist(PID_FLASHER, 0xFFFF)) != NULL)
        fastxfer(ptemp, flash_pmsg2);
}

/******************************************************************************
 Function: void recharge_bars(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	give both players full power and cancel any bar drop values
******************************************************************************/
void recharge_bars(void)
{
	p1_bar=p1_bar_view=FULL_STRENGTH;
	p2_bar=p2_bar_view=FULL_STRENGTH;

	p1_turbo=p1_turbo_view=FULL_TURBO;
	p2_turbo=p2_turbo_view=FULL_TURBO;
}

/******************************************************************************
 Function: void update_control_panel

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	This routine updates the control panel.  The panel consists of:
			1)	p1 & p2 win knotches
			2)	p1 & p2 coin messages (start pause etc)
			3)	p1 & p2 character names
			4)	p1 & p2 power bars
			5)	clock digits (10's 1's)
			6)	p1 wins (100's 10's 1's)
			7)	p2 wins (100's 10's 1's)
******************************************************************************/
#define SCALE_POWER(x) ((BACKBAR_WIDTH - 2) * x / FULL_STRENGTH)
#define SCALE_TURBO(x) ((TURBOBAR_WIDTH - 2) * x / FULL_TURBO)

void update_control_panel(void)
{
    sint32 i;
    uint32 size;
    CPENTRY *sr_ptr;
    PRIM prim;

    for (i = SCORE_RAM_CNT - 1; i >= 0; i--)
    {
        sr_ptr = score_ram + i;

        if (sr_ptr->disp_flag != 0)
        {
            switch (sr_ptr->cpentry)
            {
                case P1_BACKPWR_SPEC:
                    size = SCALE_POWER(p1_bar_view);
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0;
                    prim.sy = 0;
                    prim.flags = PRIM_FLAG_BAR | size | (POWERBAR_HEIGHT << 8);
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_fill;
                    DrawGlyph(&prim);
                    break;

                case P2_BACKPWR_SPEC:
                    size = SCALE_POWER(p2_bar_view);
                    prim.x = sr_ptr->x0 - size;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0;
                    prim.sy = 0;
                    prim.flags = PRIM_FLAG_BAR | size | (POWERBAR_HEIGHT << 8);
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_fill;
                    DrawGlyph(&prim);
                    break;

                case P1_TURBO_SPEC:
                    size = SCALE_TURBO(p1_turbo_view);
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0;
                    prim.sy = 7;
                    prim.flags = PRIM_FLAG_BAR | size | (TURBOBAR_HEIGHT << 8);
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_fill;
                    DrawGlyph(&prim);
                    break;

                case P2_TURBO_SPEC:
                    size = SCALE_TURBO(p2_turbo_view);
                    prim.x = sr_ptr->x0 - size;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0;
                    prim.sy = 7;
                    prim.flags = PRIM_FLAG_BAR | size | (TURBOBAR_HEIGHT << 8);
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_fill;
                    DrawGlyph(&prim);
                    break;

                case X_SHADNUM0:
                case X_SHADNUM1:
                case X_SHADNUM2:
                case X_SHADNUM3:
                case X_SHADNUM4:
                case X_SHADNUM5:
                case X_SHADNUM6:
                case X_SHADNUM7:
                case X_SHADNUM8:
                case X_SHADNUM9:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = score_nums_off[sr_ptr->cpentry - X_SHADNUM0];
                    prim.sy = 0;
                    prim.flags = score_nums_width[sr_ptr->cpentry - X_SHADNUM0] | (SCORE_NUMS_HEIGHT << 8); // width | (height << 16)
                    prim.clut = pal_white;
                    prim.image = img_bar_info;
                    DrawGlyph(&prim);
                    break;

                case X_SHADWINS:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 155; // x offset
                    prim.sy = 0;   // y offset
                    prim.flags = WINS_WIDTH | (WINS_HEIGHT << 8); // width | (height << 16)
                    prim.clut = pal_white;
                    prim.image = img_bar_info;
                    DrawGlyph(&prim);
                    break;

                case COUNTDOWN_0:
                case COUNTDOWN_1:
                case COUNTDOWN_2:
                case COUNTDOWN_3:
                case COUNTDOWN_4:
                case COUNTDOWN_5:
                case COUNTDOWN_6:
                case COUNTDOWN_7:
                case COUNTDOWN_8:
                case COUNTDOWN_9:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = clock_nums_off[sr_ptr->cpentry - COUNTDOWN_0];
                    prim.sy = 0;
                    prim.flags = clock_nums_width[sr_ptr->cpentry - COUNTDOWN_0] | (CLOCK_NUMS_HEIGHT << 8);
                    prim.clut = pal_bar_count;
                    prim.image = img_bar_count;
                    DrawGlyph(&prim);
                    break;

                case MKMEDAL2:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0x100;
                    prim.sy = 0x100;
                    prim.flags = 0;
                    prim.clut = pal_bar_medal;
                    prim.image = img_bar_medal;
                    DrawPrim(&prim);
                    break;

                case P1_NAME_SPEC:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = name_wp[p1_name_char][1];
                    prim.sy = 0;
                    prim.flags = name_wp[p1_name_char][0] | (7 << 8);
                    prim.clut = pal_bar_names;
                    prim.image = img_bar_names;
                    DrawGlyph(&prim);
                    break;

                case P2_NAME_SPEC:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = name_wp[p2_name_char][1];
                    prim.sy = 0;
                    prim.flags = name_wp[p2_name_char][0] | (7 << 8);
                    prim.clut = pal_bar_names;
                    prim.image = img_bar_names;
                    DrawGlyph(&prim);
                    break;

                case BAR_NULL:
                    break;

                case PWRBAR_LA:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0x100;
                    prim.sy = 0x100;
                    prim.flags = 0;
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_power;
                    DrawPrim(&prim);
                    break;

                case PWRBAR_RA:
                    prim.x = sr_ptr->x0;
                    prim.y = sr_ptr->y0;
                    prim.sx = 0x100;
                    prim.sy = 0x100;
                    prim.flags = PRIM_FLAG_FLIPH;
                    prim.clut = pal_bar_power;
                    prim.image = img_bar_power;
                    DrawPrim(&prim);
                    break;

				default:
//					cp=control_panel_info+sr_ptr->cpentry;
//
//					prim.clut = SCORE_P;
//					prim.u=cp->u0;
//					prim.v=cp->v0;
//					prim.w=prim.du=cp->w;
//					prim.h=prim.dv=cp->h;
//					prim.x=sr_ptr->x0;
//					prim.y=sr_ptr->y0;
//                    prim.tpage = control_floor_tpage;
//
//                    // TODO score bars transparency
//					if (sr_ptr==entry_21 || sr_ptr==entry_22) 			// set semi trans for score bar
//						prim.trans=1;
//					else prim.trans=0;
//
//					DrawPrim(&prim);							// add to order table
					break;
			}
		}
	}
}

/******************************************************************************
 Function: void refresh_score(void)

 By: David Schwartz

 Date: May 1995

 Parameters: None

 Returns: None

 Description:	reinit the score panel stuff
******************************************************************************/
void refresh_score(void)
{
	setup_score_ram();
	SHOW_SCORES;
	update_knotches();
	update_pmsg();
	update_win_counters();
	//if ( current_proc->pa8==p1_obj )
	//	load_p1_name();
	//else load_p2_name();
	return;
}
