/******************************************************************************
 File: bkgdsoul.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Soul Routines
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
void calla_soul(void);
void soul_na_do(void);

/************************************************************
 * 			S O U L  S T U F F 							*
 ************************************************************/

/******************************************************************************
 Function: void calla_soul(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the souls background
******************************************************************************/
void calla_soul(void)
{
	OBJECT *obj;
	PROCESS *ptemp;

	alloc_vram_perm_bg_list((ADDRESS *)&soul_perm_list,&soul_anims);

	/* set soul tornado */
	gso_dmawnz(obj,(ADDRESS)SONADO1,&soul_anims,0);
	set_xy_coordinates(obj,0x24b,0x4e);
	alloc_cache(SONADO1,&soul_anims,obj);
	insert_object(obj,&baklst3);

	ptemp=CREATE(PID_BANI,soul_na_do);
	ptemp->pa8=obj;

	return;
}

/******************************************************************************
 Function: void soul_na_do(void)

 By: David Schwartz

 Date:  Jan 1995

 Parameters: None

 Returns: None

 Description:	animate the tornado
******************************************************************************/
void soul_na_do(void)
{
	while (1)
	{
		current_proc->pa9=(ADDRESS*)&a_soul_na_do;
		framew(4);
	}
}

/* Prototypes */
void calla_tower(void);

/************************************************************
 * 			B A L C O N Y & T O W E R  S T U F F 			*
 ************************************************************/


DTBL_INITA tower_table [] =
{
	{5,0xc9,0x51,&a_torch,&baklst8},
	{5,0x299,0x53,&a_torch,&baklst8},
	{0}
};

/******************************************************************************
7 Function: void calla_tower(void)

 By: David Schwartz

 Date:  Jan 1995

 Parameters: None

 Returns: None

 Description:	init balcony/tower stuff
******************************************************************************/
void calla_tower(void)
{
//	OBJECT *obj;
//	PROCESS *ptemp;

	alloc_vram_perm_bg_list((ADDRESS *)&tower_perm_list,&tower_anims);

	create_dumb_animators(tower_table,&tower_anims);

	return;
}


