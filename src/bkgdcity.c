/******************************************************************************
 File: bkgdcity.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III City Routines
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
void calla_city(void);
void city_storm_proc(void);

/************************************************************
 * 			C I T Y/R O O F  S T U F F 						*
 ************************************************************/

DTBL_INITA burn_table [] =
{
	{5,SCX(0x0043)+32-4,SCY(0x0096)+49-16,&a_burn,&baklst4},
	{0}
};

/******************************************************************************
 Function: void calla_city(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the citys background
******************************************************************************/
void calla_city(void)
{
	alloc_vram_perm_bg_list((ADDRESS *)&city_perm_list,&city_anims);
	CREATE(PID_BANI,city_storm_proc);
	create_dumb_animators(burn_table,&city_anims);

	return;
}

/******************************************************************************
 Function: void city_storm_proc(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	storm process
******************************************************************************/
void city_storm_proc(void)
{
	OBJECT *obj;

	gso_dmawnz(obj,(ADDRESS)CSTORM01,&city_anims,0);
	set_xy_coordinates(obj,SCX(0xa8)+34,SCY(0x30)+20);
	alloc_cache(CSTORM01,&city_anims,obj);
	insert_object(obj,&baklst7);

	current_proc->pa9=(ADDRESS*)&a_storm_city;
	framew(7);
}

/************************************************************
 * 			B A N K
 ************************************************************/

/******************************************************************************
 Function: void calla_bank(void)

 By: David Schwartz

 Date: Dec 1994

 Parameters: None

 Returns: None

 Description:	setup the banks background
******************************************************************************/
void calla_bank(void)
{
	alloc_vram_perm_bg_list((ADDRESS *)&bank_perm_list,&bank_anims);
	return;
}

