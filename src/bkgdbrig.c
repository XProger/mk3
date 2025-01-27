/******************************************************************************
 File: bkgdbrig.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Bridge Routines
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
void bridge_calla(void);

/************************************************************
 * 			B R I D G E S T U F F 							*
 ************************************************************/

DTBL_INIT paper_table [] = 
{
	{3,-SCX(0x0050)+8,SCY(0x00b0)+16,&a_paper1,&baklst4},
	{4,SCX(0x0050)+8,SCY(0x00b0)+16,&a_paper1,&baklst4},
	{3,SCX(0x0100)+8,SCY(0x00b4)+16,&a_paper1,&baklst4},
	{5,SCX(0x01d0)+8,SCY(0x00ad)+16,&a_paper1,&baklst4},
	{4,SCX(0x02a0)+8,SCY(0x00b0)+16,&a_paper1,&baklst4},
	{0}
};

/******************************************************************************
 Function: void bridge_calla(void)

 By: David Schwartz

 Date: Feb 1995

 Parameters: None

 Returns: None

 Description:	setup the bridge background
******************************************************************************/
void bridge_calla(void)
{
	short loop=2;
	PROCESS *ptemp;

	alloc_vram_perm_bg_list((ADDRESS *)&bridge_perm_list,&bridge_anims);

	CREATE(PID_BANI,wind_sound);

	do
	{
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_big_paper;
		ptemp->a10=(ADDRESS)&bridge_anims;

		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_lil_paper;
		ptemp->a10=(ADDRESS)&bridge_anims;

		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf;
		ptemp->a10=(ADDRESS)&bridge_anims;
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf;
		ptemp->a10=(ADDRESS)&bridge_anims;
		ptemp=CREATE(PID_BANI,garbage_straight);
		ptemp->pa9=(ADDRESS*)&a_leaf;
		ptemp->a10=(ADDRESS)&bridge_anims;

		ptemp=CREATE(PID_BANI,garbage_loop);
		ptemp->pa9=(ADDRESS*)&a_big_paper;
		ptemp->a10=(ADDRESS)&bridge_anims;

		ptemp=CREATE(PID_BANI,garbage_loop);
		ptemp->pa9=(ADDRESS*)&a_lil_paper;
		ptemp->a10=(ADDRESS)&bridge_anims;
	}
	while(--loop>0);

	create_dumb_animators_w(paper_table,&bridge_anims);

	return;
}
