/******************************************************************************
 File: bkgdtemp.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Temple Routines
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

#define SKTORCH1    GET_ITEM_REL(temple_perm_list, 0)
#define SKTORCH2    GET_ITEM_REL(temple_perm_list, 1)
#define SKTORCH3    GET_ITEM_REL(temple_perm_list, 2)
#define SKTORCH4    GET_ITEM_REL(temple_perm_list, 3)
#define SKTORCH5    GET_ITEM_REL(temple_perm_list, 4)
#define SKTORCH6    GET_ITEM_REL(temple_perm_list, 5)
#define wik1        GET_ITEM_REL(temple_perm_list, 6)
#define wik2        GET_ITEM_REL(temple_perm_list, 7)
#define wik3        GET_ITEM_REL(temple_perm_list, 8)
#define wik4        GET_ITEM_REL(temple_perm_list, 9)
#define KANDLE1     GET_ITEM_REL(temple_perm_list, 10)

/* local prototypes */
void temple_calla(void);
void candle_flame(void);

DTBL_INITA tony_candle_table[] =
{
	{4,0xd5+2,0x2c-3,&a_tflame,&baklst7},
	{4,0x14d+2,0x2c-3,&a_tflame,&baklst7},
	{4|0x8000,0x26d+2,0x2c-3,&a_tflame,&baklst7},
	{4|0x8000,0x2e4+2,0x2c-3,&a_tflame,&baklst7},
	{0}
};

/******************************************************************************
 Function: void temple_calla(void)

 By: David Schwartz

 Date: Feb 1995

 Parameters: None

 Returns: None

 Description:	setup the bridge background
******************************************************************************/
void temple_calla(void)
{
	OBJECT *obj;

	alloc_vram_perm_bg_list((ADDRESS*)&temple_perm_list,&temple_anims);

	current_proc->a10=10;
	current_proc->a11=-1;

	do
	{
		/* candd */
		gso_dmawnz(obj,(ADDRESS)KANDLE1,&temple_anims,0);
		obj->oxpos.u.intpos=(sint16)current_proc->a11+8+2;
		obj->oypos.u.intpos=0xb2+6;	//+36;
		alloc_cache(KANDLE1,&temple_anims,obj);
		insert_object(obj,&baklst6);

		/* flame */
		current_proc->pa9=(ADDRESS*)obj;
		gso_dmawnz(obj,(ADDRESS)wik1,&temple_anims,0);
		alloc_cache(wik1,&temple_anims,current_proc->pa8);
		insert_object(current_proc->pa8,&baklst6);

		obj->oxpos.u.intpos=((OBJECT *)current_proc->pa9)->oxpos.u.intpos+SCX(7);
		obj->oypos.u.intpos=((OBJECT *)current_proc->pa9)->oypos.u.intpos-SCY(12);

		CREATE(PID_BANI,candle_flame);
		current_proc->a11+=SCX(0x96);
	}
	while(--current_proc->a10>0);

	create_dumb_animators(tony_candle_table,&temple_anims);

	return;
}

/******************************************************************************
 Function: void candle_flame(void)

 By: David Schwartz

 Date: Feb 1995

 Parameters: None

 Returns: None

 Description:	animate the candles on the temple bkgd
******************************************************************************/
void candle_flame(void)
{
	process_sleep(randu(10));

	current_proc->pa9=(ADDRESS*)&a_candle_flame;
	framew(3+randu(2));

	wait_forever();
}
