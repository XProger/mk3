/******************************************************************************
 File: bkgdgrav.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Grave Yard Routines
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

#define MOONA28 GET_ITEM_REL(grave_perm_list, 13)

/* Prototypes */
void grave_calla(void);
void moon_proc(void);

/************************************************************
 * 			G R A V E  S T U F F 							*
 ************************************************************/

short tomb_spots[]=
{
	-SCX(0x100),
	SCX(0x00),
	SCX(0x100),
	SCX(0x200),
	SCX(0x300)
};

/******************************************************************************
 Function: void grave_calla(void)

 By: David Schwartz

 Date: Feb 1995

 Parameters: None

 Returns: None

 Description:	setup the graveyard background
******************************************************************************/
void grave_calla(void)
{
	OBJECT *obj;
	PROCESS *ptemp;
	sint32 frame_off;
    sint32 frame;

	alloc_vram_perm_bg_list((ADDRESS *)&grave_perm_list,&grave_anims);

	/* set moon process */
	gso_dmawnz_ns(obj,(ADDRESS)MOONA28,&grave_anims,0);
	set_xy_coordinates(obj,0x60,0x20-6);
	alloc_cache(MOONA28,&grave_anims,obj);

	ptemp=CREATE(PID_BANI,moon_proc);
	ptemp->pa8=obj;
	insert_object(obj,&baklst8);

	current_proc->a11=4;
	frame_off = (randu(6) - 1) * 4; 	// add our names
	//tombtbl=tomb_table[0];

	/* tomb3 */
	do
	{
        frame = (ADDRESS)GET_ITEM_REL(tomb_table, frame_off + current_proc->a11 - 1);
		gso_dmawnz(obj,frame,&grave_anims,0);
		obj->oxpos.u.intpos=worldtlx[1].u.intpos+tomb_spots[current_proc->a11-1];
		obj->oypos.u.intpos=ground_y-SCY(0x58)-1;
		alloc_cache(frame,&grave_anims,obj);

		insert_object(obj,&baklst9);
	}
	while(--current_proc->a11>0);

	return;
}

/******************************************************************************
 Function: void moon_proc(void)

 By: David Schwartz

 Date: Feb 1995

 Parameters: None

 Returns: None

 Description:	moon procedure
******************************************************************************/
void moon_proc(void)
{
	while (1)
	{
		process_sleep(randu_minimum(0x40,0x40));

		current_proc->pa9=(ADDRESS*)&a_moon;
		framew(8);
	}
}

