/******************************************************************************
 File: bkgdpotr.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Portal Routines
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

/* Prototypes */

/************************************************************
 * 			P O R T A L  S T U F F 					*
 ************************************************************/

/********************
 ********************/
void portal_zap(void);
void mk3_calla(void);

/******************************************************************************
 Function: void mk3_calla(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the citys background
******************************************************************************/
void mk3_calla(void)
{
	alloc_vram_perm_bg_list((ADDRESS *)&portal_perm_list,&portal_anims);
	CREATE(PID_BANI,portal_zap);
	return;
}

void portal_zap(void)
{
	OBJECT *obj;

	gso_dmawnz(obj,(ADDRESS)PORTAL01,&portal_anims,0);
	set_xy_coordinates(obj,SCX(0xb0)+0x6,SCY(0x5c)-4);
	alloc_cache(PORTAL01,&portal_anims,obj);
	insert_object(obj,&baklst1);

	/* pzap3 */
	do
	{
		current_proc->pa9=(ADDRESS*)&a_portal_zap;
		framew(3);
		current_proc->a11=obj->oypos.pos;
		obj->oypos.u.intpos=SCY(0x4000);
		process_sleep(0x30);
		obj->oypos.pos=(sint32)current_proc->a11;
	}
	while(1);
}
