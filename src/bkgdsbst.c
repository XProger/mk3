/******************************************************************************
 File: bkgdsbst.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Background Street & Subway Routines
******************************************************************************/

/* INCLUDES */
#include "system.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkutil.h"
#include "mkfx.h"
#include "mkani.h"
#include "mkinit.h"
#include "mkpal.h"
#include "mksound.h"
#include "valloc.h"
#include "mkreact.h"
#include "mkguys.h"

#include "mkjoy.h"
#include "mkfatal.h"

/* local prototypes */
/* subway stuff */
#define TRAINX (-SCX(0x50))

typedef struct sub_lite {
	void *simg;
	void *spal;
	short sypos;
	short sxpos;
	uint32 sflip;
} SLITE;

void calla_street(void);
void storm_proc(void);
void calla_subway(void);
void make_a_gleam(OBJECT **olist,short x,short y);
void light_proc(void);
void fast_sleep(ADDRESS olist,OBJECT *glist);
OBJECT *get_lit_list(SLITE *table);
void train_proc(void);

/************************************************************
 * 			S U B W A Y  S T U F F 							*
 ************************************************************/
uint16 train_table[] =
{
	1,(uint16)TRAINX,1,
	2,SCX(0x51)-1,1,
	3,SCX(0x64)-1,1,
	3,SCX(0x64)-1,0,
	2,SCX(0x51)-1,0,
	1,SCX(0x5c)-1,0,

	1,SCX(0x5c)-1,1,
	2,SCX(0x51)-1,1,
	3,SCX(0x64)-1,1,
	3,SCX(0x64)-1,0,
	2,SCX(0x51)-1,0,
	1,SCX(0x5c)-1,0,
	0
};

/******************************************************************************
 Function: void calla_subway(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the subway background, animations, processes etc.
******************************************************************************/
void calla_subway(void)
{
	short loop;
	short x,y;
	OBJECT *obj;
	PROCESS *ptemp;
	//OIMGTBL *frame;

	alloc_vram_perm_bg_list((ADDRESS *)&subway_perm_list,&bkgd_subway_anims);

	/* set backrail */
	//gso_dmawnz(obj,(ADDRESS)BKRAIL,bkgd_subway_anims,0);
	obj=gbo_dmawnz((OIMGTBL *)BKRAIL,&bkgd_subway_anims,0);
	set_xy_coordinates(obj,480,16+22-8+SCY(0x00ac));
	alloc_cache(BKRAIL,&bkgd_subway_anims,obj);
	insert_object(obj,&baklst3);

	//gso_dmawnz(obj,(ADDRESS)BKRAIL,bkgd_subway_anims,0);
	obj=gbo_dmawnz((OIMGTBL *)BKRAIL,&bkgd_subway_anims,0);
	set_xy_coordinates(obj,480+161,16+22-8+SCY(0x00ac));
	alloc_cache(BKRAIL,&bkgd_subway_anims,obj);
	insert_object(obj,&baklst3);

	/* set frontrail */
	//gso_dmawnz(obj,(ADDRESS)FRTRAIL,bkgd_subway_anims,0);
	obj=gbo_dmawnz((OIMGTBL *)FRTRAIL,&bkgd_subway_anims,0);
	set_xy_coordinates(obj,480,16+23-8+SCY(0x00c1));
	alloc_cache(FRTRAIL,&bkgd_subway_anims,obj);
	insert_object(obj,&baklst3);

	//gso_dmawnz(obj,(ADDRESS)FRTRAIL,bkgd_subway_anims,0);
	obj=gbo_dmawnz((OIMGTBL *)FRTRAIL,&bkgd_subway_anims,0);
	set_xy_coordinates(obj,480+161,16+23-8+SCY(0x00c1));
	alloc_cache(FRTRAIL,&bkgd_subway_anims,obj);
	insert_object(obj,&baklst3);

	/* gleams2 ,insert gleams */
	x=8+SCX(0x0180);
	y=16+21-7+SCY(0x00ac);
	loop=3;
	do
	{
		make_a_gleam(&baklst1,x,y);
		make_a_gleam(&baklst1,x,(sint16)(y+SCY(0x15)+2));	// down to the lower rai
		x+=(SCX(0xe0)*2);						// move under the next lamp
	}
	while(--loop>0);

	/* gleams3 ,insert gleams */
	x=8+SCX(0x0260);
	y=16+21-7+SCY(0x00ac);
	loop=2;
	do
	{
		make_a_gleam(&baklst2,x,y);
		make_a_gleam(&baklst2,x,(sint16)(y+SCY(0x15)+2));	// down to the lower rai
		x+=(SCX(0xe0)*2);						// move under the next lamp
	}
	while(--loop>0);

	/* lights on / lights off */
	obj=get_lit_list((SLITE*)&lit_object_table);
	baklst4=obj;	// turn lights on, enable list
    current_proc->a10=(ADDRESS)obj;

	obj=get_lit_list((SLITE*)&unlit_object_table);
	current_proc->a11=(ADDRESS)obj;			// turn lights off,

	ptemp=CREATE(PID_BANI,light_proc);

	//ptemp=CREATE(PID_BANI,train_proc);

	return;
}

/******************************************************************************
 Function: void make_a_gleam(OBJECT **olist,short x,short y)

 By: David Schwartz

 Date: Dec 1994

 Parameters: olist - obj list to add to
			 x - xpos
			 y - ypos

 Returns: None

 Description:	add a gleam to the background list specified
******************************************************************************/
void make_a_gleam(OBJECT **olist,short x,short y)
{
	OBJECT *obj;

	//gso_dmawnz(obj,(ADDRESS)RAILGLEAM,bkgd_subway_anims,0);
	obj=gbo_dmawnz((OIMGTBL *)RAILGLEAM,&bkgd_subway_anims,0);
	set_xy_coordinates(obj,x,y);

	alloc_cache(RAILGLEAM,&bkgd_subway_anims,obj);

	insert_object(obj,olist);

	return;
}

/******************************************************************************
 Function: void light_proc(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: current_proc->a10 - lit list
			 current_proc->a11 - unlit list

 Returns: None

 Description:  turns lights on and off
******************************************************************************/
void light_proc(void)
{
	OBJECT *gleam_list;
	short loop;

	process_sleep(0x40);				// let the fade happen

	gleam_list=baklst1;				// oa9 -> gleam object list

	/* lproc2 */
	while (1)
	{
		loop=5;

		/* lproc3 */
		do
		{
			fast_sleep(current_proc->a10,gleam_list);

			fast_sleep(current_proc->a11,gleam_list);
		}
		while(--loop>0);

		/* lights on */
		baklst1=gleam_list;								// gleam list on
		baklst4=(OBJECT *)current_proc->a10;		// background list = on

		process_sleep(randu(0x20)+0x20);
	}
}

/******************************************************************************
 Function: void fast_sleep(ADDRESS olist,OBJECT *glist)

 By: David Schwartz

 Date: Dec 1994

 Parameters: olist - obj list to sleep on
			 glist - gleam list, needed when lights go on

 Returns: None

 Description:	routine to sleep for lights
******************************************************************************/
void fast_sleep(ADDRESS olist,OBJECT *glist)
{
	baklst1=(olist==current_proc->a10)? glist:NULL;		// assume gleams "off"
	baklst4=(OBJECT *)olist;							// set list

	process_sleep(randu(5)+2);

	return;
}

/******************************************************************************
 Function: OBJECT *get_lit_list(SLITE *table)

 By: David Schwartz

 Date: Dec 1994

 Parameters: table - list of light objects to add

 Returns: ptr to start of created list

 Description:	add a bunch of lights to a background list
******************************************************************************/
OBJECT *get_lit_list(SLITE *table)
{
	OBJECT *oa9,*obj;
	OIMGTBL *img;
	sint32 x,y;
    ADDRESS base = (ADDRESS)table;

	current_proc->a0=(ADDRESS)obj_free;
	oa9=NULL;
	while (1)
	{
		if (table->simg == NULL)
			break;

        img = (OIMGTBL*)(base + (ADDRESS)table->simg);		// get img
        current_proc->a5=(ADDRESS)img;

        current_proc->a6 = base + (ADDRESS)table->spal;		// get pal
		x=table->sxpos;					// get x coord
		y=table->sypos;					// get y coord
		//gso_dmawnz(obj,current_proc->a5,bkgd_subway_anims,(void *)current_proc->a6,0);
		obj=gbo_dmawnz((OIMGTBL *)current_proc->a5,&bkgd_subway_anims,(void *)current_proc->a6);
		set_xy_coordinates(obj,x,y);

		alloc_cache(img,&bkgd_subway_anims,obj);

		if (table->sflip==1)				// flip ?
		{
		 	flip_single(obj);
		}

		/* lit5 */
		if (oa9!=NULL)
			oa9->olink=obj;						// tack on the end

		oa9=obj;

		table++;							// next structure element
	}

	/* lit 4 */
	oa9->olink=NULL;							// terminate list

	return((OBJECT *)current_proc->a0);
}

/******************************************************************************
 Function: void train_proc(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	train routine
******************************************************************************/
void train_proc(void)
{
	uint16 *tableptr;
	uint16 x;
	OBJECT *prev_train,*obj;
	OIMGTBL *train_frame;

	//process_suicide();

//TRAIN_PROC:
	//process_sleep(randu(0x40*2)+0x40*2);

	prev_train=NULL;

	tableptr=train_table;
TRAIN3:
	current_proc->a5=GET_WORD(tableptr)++;		// grab image offset
    tableptr++;
	if ((uint16)current_proc->a5==0)
	{
		tableptr=NULL;
		goto TRAIN5;
	}

//TRAIN2:
	//gso_dmawnz_ns(obj,(ADDRESS)train_frame=(ADDRESS)train_pieces[(uint16)current_proc->a5-1],&bkgd_subway_anims,0);
	obj=gbo_dmawnz(train_frame=(OIMGTBL *)GET_ITEM(train_pieces, train_pieces, (uint16)current_proc->a5-1),&bkgd_subway_anims,0);
	set_noscroll(obj);
	obj->oid=OID_FX;						// mark train as an effect so that we can kill it later
	obj->oflags2|=M_YLOCK;

	/* get vram info */
	alloc_cache(train_frame,&bkgd_subway_anims,obj);

	x=GET_WORD(tableptr)++;								// grab x coord

	if ((GET_WORD(tableptr)++)==1)
		flip_single(obj);								// flip object

//TRAIN4:
	if (prev_train!=NULL)
		x=prev_train->oxpos.u.intpos-x;		// yes, use as an offset

//TRAIN6:
	obj->oxpos.u.intpos=x;

	obj->oypos.u.intpos=SCY(0x3a)+18;			// same y for all pieces

	obj->oxvel.pos=SCX(0x60000);						// train speed

	insert_object(obj,&baklst6);

	/* delete loop */
TRAIN5:
	process_sleep(1);

	if ((obj=baklst6)==NULL)
		process_suicide();
		//goto TRAIN_PROC;					// empty list we are done

//TRAIN7:
	while (obj->olink!=NULL)				// peek ahead, last piece exit
	{
		current_proc->a1=(ADDRESS)obj;		// walk the list
		obj=obj->olink;
	}

//TRAIN8:
	if (obj->oxpos.u.intpos>=SCRRGT && obj->oid==OID_FX)			// make sure only kill trains
		delobj_lista4(obj,&baklst6);

//TRAINA:
	if (obj->oxpos.u.intpos<-0x10)			// time for a new piece
		goto TRAIN5;

	prev_train=obj;

	if (tableptr==NULL)
		goto TRAIN5;
	else goto TRAIN3;
}


/************************************************************
 * 			S T R E E T  S T U F F 							*
 ************************************************************/

DTBL_INIT paper_table_strt [] =
{
	{3,-SCX(0x0050)+24,SCY(0x00b0)+24,&a_paper1_strt,&baklst4},
	{4,SCX(0x0050)+24,SCY(0x00b0)+24,&a_paper1_strt,&baklst4},
	{3,SCX(0x0100)+24,SCY(0x00b4)+24,&a_paper1_strt,&baklst4},
	{5,SCX(0x01d0)+24,SCY(0x00ad)+24,&a_paper1_strt,&baklst4},
	{4,SCX(0x02a0)+24,SCY(0x00b0)+24,&a_paper1_strt,&baklst4},
	{0}
};

/******************************************************************************
 Function: void calla_street(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the street background
******************************************************************************/
void calla_street(void)
{
	short loop=2;
	PROCESS *ptemp;

	alloc_vram_perm_bg_list((ADDRESS *)&street_perm_list,&street_anims);

	CREATE(PID_BANI,storm_proc);

	CREATE(PID_BANI,wind_sound);

	do
	{
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_big_paper_strt;
		ptemp->a10=(ADDRESS)&street_anims;

		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_lil_paper_strt;
		ptemp->a10=(ADDRESS)&street_anims;

		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf_strt;
        ptemp->a10=(ADDRESS)&street_anims;
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf_strt;
		ptemp->a10=(ADDRESS)&street_anims;
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf_strt;
		ptemp->a10=(ADDRESS)&street_anims;

		ptemp=CREATE(PID_BANI,garbage_loop);
		ptemp->pa9=(ADDRESS*)&a_big_paper_strt;
		ptemp->a10=(ADDRESS)&street_anims;

		ptemp=CREATE(PID_BANI,garbage_loop);
		ptemp->pa9=(ADDRESS*)&a_lil_paper_strt;
		ptemp->a10=(ADDRESS)&street_anims;
	}
	while(--loop>0);

	create_dumb_animators_w(paper_table_strt,&street_anims);
}

/******************************************************************************
 Function: void storm_proc(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	storm process
******************************************************************************/
void storm_proc(void)
{
	OBJECT *obj;

	gso_dmawnz(obj,(ADDRESS)STORM01,&street_anims,0);
	set_xy_coordinates(obj,0x140+SCX(0x70)-8,-SCY(11)+40-0x10 );
	alloc_cache(STORM01,&street_anims,obj);
	insert_object(obj,&baklst6);

	current_proc->pa9=(ADDRESS*)&a_storm;
	framew(6);
}

/******************************************************************************
 Function: void fall_on_trax(void)

 By: David Schwartz

 Date: Mar 1995

 Parameters: None

 Returns: None

 Description:	die by train
******************************************************************************/
#if 0
extern void *mini_anims[];
extern void *ochar_mini_falls[];
extern void *ochar_mini_stunned[];
#endif
extern void train_proc(void);
void fall_on_trax(void)
{
	OBJECT *obj=current_proc->pa8;
	//void *ta5;

	current_proc->pdata.p_store6=obj->oxpos.u.intpos;
	group_sound(9);						// death scream

	dallprc(PID_SCROLL);
	dallprc(PID_REPELL);
	dallprc(PID_SMOKER);

	obj->oyvel.pos=-SCY(0x100000);			// zoom off screen
	get_char_ani(ANIM_TABLE1,ANIM_KDOWN);
	init_anirate(6);

	/* trax3 */
	do
	{
		process_sleep(1);
		next_anirate();
	}
	while(distance_off_ground(current_proc,obj)<SCY(0x100));

	stop_me(obj);
	clear_shadow_bit(obj);

	create_fx(FX_SUBWAY_ROX);
	process_sleep(0x50);

	current_proc->a10=(ADDRESS)current_proc->pa8;
#if 0
	ta5=ochar_mini_falls[obj->ochar];
	current_proc->pdata.p_store7=(ADDRESS)ta5;
	gso_dmawnz(obj,(ADDRESS)ta5,mini_anims,0);
	alloc_cache(ta5,&mini_anims,obj);
#endif
	pose_a9(2,ANIM_KDOWN);
	obj->oscale.yx=0x01c001c0;
	clear_shadow_bit(obj);
	obj->ochar=((OBJECT*)current_proc->a10)->ochar;
	obj->oid=((OBJECT*)current_proc->a10)->oid;

	if (current_proc->procid==PID_P1)
	{
		delobj(p1_obj);				// pull off objlst
		obj_free=obj_free->olink;			// remove from free list so it can be active again
		p1_obj=obj;
	}
	else
	{
		delobj(p2_obj);				// pull off objlst
		obj_free=obj_free->olink;			// remove from free list so it can be active again
		p2_obj=obj;					// stuff new obj
	}

	player_froze_pal();
	player_normpal();

	insert_object(obj,&baklst6);
	obj->oxpos.u.intpos=(sint16)current_proc->pdata.p_store6;
	obj->oypos.u.intpos=0;

	obj->oxpos.u.intpos=SCRRGT/2+worldtlx[6].u.intpos;

	group_sound(2);

	obj->oyvel.pos=SCY(0x30000);			// fall down
	obj->ograv.pos=SCY(0x6000);

	CREATE(PID_BANI,train_sound_proc);

	/* trax8 */
	do
	{
		process_sleep(1);
	}
	while(obj->oypos.u.intpos<SCY(0x90));			// fall until hit ground

	shake_n_sound();
	stop_me(obj);
	process_sleep(0x18);

#if 0
	ta5=ochar_mini_stunned[obj->ochar];
	animate(SINGLE_ANI,ta5,obj->oflags);
#endif
	obj->oypos.u.intpos=SCY(0xe8)-obj->osize.u.ypos;
	pose_a9(0,ANIM_DIZZY);

	obj->oyvel.pos=-SCY(0x30000);
	do
	{
		process_sleep(1);
	} while ( obj->oypos.u.intpos>87);
	stop_a8(obj);

	get_char_ani(ANIM_TABLE1,ANIM_DIZZY);			// act a bit dizzy (arcade mod)
	init_anirate(5);
	current_proc->a10=0x15;
	do
	{
		next_anirate();
		process_sleep(1);
	} while (--current_proc->a10>0 );


	CREATE(PID_BANI,train_proc);

	current_proc->a10=0x1c;
	do
	{
		next_anirate();
		process_sleep(1);
	} while (--current_proc->a10>0 );

	group_sound(9);
	tsound(0x83);
#if 0
	(ADDRESS)ta5=current_proc->pdata.p_store7;
	animate(SINGLE_ANI,ta5,obj->oflags);
#endif
	pose_a9(2,ANIM_KDOWN);

	obj->oypos.u.intpos-=SCY(0x20);

#if 0
	if ( p1_obj==obj )
		p1_xvel.pos=obj->oxvel.pos=SCX(0x80000);
	else p2_xvel.pos=obj->oxvel.pos=SCX(0x80000);
#endif

	obj->oxvel.pos=SCX(0x80000);
	obj->oyvel.pos=-SCY(0x30000);
	obj->ograv.pos=SCY(0x6000);
	shake_a11(5,5);

	process_sleep(0x30);
	death_blow_complete();
	process_sleep(0x20);
	f_no_bonus=0;								// allow bonus routine to do its thing

	wait_forever();
}

void train_sound_proc(void)
{
	tsound(0x84);
	process_sleep(0x10);

	tsound(0x85);
	process_sleep(0x38);
	tsound(0x85);
	process_sleep(0x38);
	tsound(0x85);
	process_sleep(0x38);
	tsound(0x85);
	process_sleep(0x38);

	tsound(0x86);

	process_suicide();
}
