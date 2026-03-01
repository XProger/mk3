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
#include "mksound.h"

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
    OBJECT* obj;
    PROCESS* ptemp;
    sint32 *tomb_tbl;
    sint32 frame;

    /* set moon process */
    gso_dmawnz_ns(obj, (ADDRESS)MOONA28, NULL, pal_moon);
    set_xy_coordinates(obj, 0x60, 0x20 - 6);
    alloc_cache(MOONA28, NULL, obj);

    ptemp = CREATE(PID_BANI, moon_proc);
    ptemp->pa8 = obj;
    insert_object(obj, &baklst7); // was baklst8 in og, but moved to mountains because of restoring front branches

    current_proc->a11 = 4;
    tomb_tbl = (sint32*)&tomb_table + (randu(7) - 1) * 4; // add our names
    //tomb_tbl = (sint32*)&tomb_table + (7 - 1) * 4;

    /* tomb3 */
    do
    {
        frame = (ADDRESS)ABS_ADDR(tomb_tbl + current_proc->a11 - 1);
        gso_dmawnz(obj, frame, NULL, pal_tomb);
        obj->oxpos.u.intpos = worldtlx[1].u.intpos + tomb_spots[current_proc->a11 - 1];
        obj->oypos.u.intpos = ground_y - SCY(0x58) - 1;
        alloc_cache(frame, NULL, obj);

        insert_object(obj, &baklst9);
    } while (--current_proc->a11 > 0);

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

