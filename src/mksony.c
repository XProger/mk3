/******************************************************************************
 File: mksony.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III SONY SPECIFIC ROUTINES
******************************************************************************/

/* INCLUDES */
#include "system.h"
#include "loadaddr.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkgame.h"
#include "mkpal.h"
#include "mkmain.h"
#include "mkinit.h"
#include "mkguys.h"
#include "mkfile.h"

#include "mktext.h"

/*
 * MODULE RAM
 */

/*
 * MODULE PROTOTYPES
 */
void stack_switch_bits(uint32,uint16);

/******************************************************************************
 Function: void init_sony_system(void)

 By: David Schwartz

 Date: Aug 9, 1994

 Parameters: None

 Returns: None

 Description:	VBLANK ROUTINE
******************************************************************************/
void init_sony_system(void)
{
	int loop;
	//RECT_PSX clear;
	BLK_FILL clr;

	//PadInit(0);											/* reset pad */
	//ResetGraph(0);										/* reset graphics subsystem(0:cold,1:warm) */
	//SetGraphDebug(0);									/* graph debug mode */

	SetBlockFill(&clr);
	setRGB0(&clr,0,0,0);
	setXY0(&clr,0,0);
	setWH(&clr,1024,512);
	DrawPrim((P_TAG *)&clr);

	/* initialize environment for double buffer */
	SetDefDrawEnv(&db[0].draw,BUF0_X_COORD,BUF0_Y_COORD,BUFFER_WIDTH,BUFFER_HEIGHT);		/* buffer 0 */
	SetDefDispEnv(&db[1].disp,BUF0_X_COORD,BUF0_Y_COORD,BUFFER_WIDTH,BUFFER_HEIGHT);

	SetDefDrawEnv(&db[1].draw,BUF1_X_COORD,BUF1_Y_COORD,BUFFER_WIDTH,BUFFER_HEIGHT);		/* buffer 1 */
	SetDefDispEnv(&db[0].disp,BUF1_X_COORD,BUF1_Y_COORD,BUFFER_WIDTH,BUFFER_HEIGHT);

#if PAL_VERSION==1
/*these are the offsets of the active screen area from the top left of the  */
/*screen  pal(320*256)= 21      ntsc(320*240) = 28 */
/*this is to center the letter box effect */

	db[1].disp.screen.x = db[0].disp.screen.x = 1;		//SCREEN_X;
	db[1].disp.screen.y = db[0].disp.screen.y = 21;		//SCREEN_Y;
/*this line sets the hardware to pal mode */
	SetVideoMode(MODE_PAL);
#endif

	/* clear ordering tables */
 	ClearOTag(db[0].ot, OTSIZE);
 	ClearOTag(db[1].ot, OTSIZE);

	/* setup buffer systems */
	cdb  = (cdb==db)? db+1: db;					/* set double buffer ID */
	cdb->curr_prim=cdb->obj_prim;				/* set first poly prim */
	cdb->ot_ptr=cdb->ot+1;						/* set ot ptr */

	/* set auto clear false for draw buffer */
	db[0].draw.isbg=0;
	db[1].draw.isbg=0;

	/* setup clear primitives */
	SetBlockFill(&db[0].clear);					/* setup & and CLEAR primitive, buf 0*/
	db[0].clear.x0=BUF0_X_COORD;
	db[0].clear.y0=BUF0_Y_COORD;
	db[0].clear.w=BUFFER_WIDTH;
	db[0].clear.h=BUFFER_HEIGHT;
	setRGB0(&db[0].clear,0,0,0);
	cdb->primcnt++;
	AddPrim(db[0].ot, (P_TAG*)&db[0].clear);

	SetBlockFill(&db[1].clear);					/* setup & and CLEAR primitive, buf 1*/
	db[1].clear.x0=BUF1_X_COORD;
	db[1].clear.y0=BUF1_Y_COORD;
	db[1].clear.w=BUFFER_WIDTH;
	db[1].clear.h=BUFFER_HEIGHT;
	setRGB0(&db[1].clear,0,0,0);
	cdb->primcnt++;
	AddPrim(db[1].ot, (P_TAG*)&db[1].clear);

	/* initialize primitives */
	for (loop=0;loop<OBJPRIM_SIZE;loop++)
	{
		SetPolyFT4(&db[0].obj_prim[loop]);
		setRGB0(&db[0].obj_prim[loop],128,128,128);

		SetPolyFT4(&db[1].obj_prim[loop]);
		setRGB0(&db[1].obj_prim[loop],128,128,128);
	}

	/* init control panel sprites primitives */
	for (loop=0;loop<SCORE_RAM_CNT;loop++ )
	{
		SetSprt(&db[0].cp[loop]);
		setRGB0(&db[0].cp[loop],128,128,128);

		SetSprt(&db[1].cp[loop]);
		setRGB0(&db[1].cp[loop],128,128,128);
	}

	/* init floor sprites */
	SetSprt(&db[0].floor[0]);
	setRGB0(&db[0].floor[0],128,128,128);

	SetSprt(&db[1].floor[0]);
	setRGB0(&db[1].floor[0],128,128,128);

	SetSprt(&db[0].floor[1]);
	setRGB0(&db[0].floor[1],128,128,128);

	SetSprt(&db[1].floor[1]);
	setRGB0(&db[1].floor[1],128,128,128);

	/* init box primitives */
	for (loop=0;loop<BOXPRIM_SIZE;loop++)
	{
		SetPolyF4(&db[0].box_prim[loop]);					// buffer 0 bar 0
		setRGB0(&db[0].box_prim[loop],128,128,128);

		SetPolyF4(&db[1].box_prim[loop]);					// buffer 0 bar 0
		setRGB0(&db[1].box_prim[loop],128,128,128);
	}

	/* init joy remap stuff */
	game_map_tbl[0]=pad1_map_tbl[0]=pad2_map_tbl[0]=0x0004;			//r1,block
	game_map_tbl[1]=pad1_map_tbl[1]=pad2_map_tbl[1]=0x0004;			//l1,block
	game_map_tbl[2]=pad1_map_tbl[2]=pad2_map_tbl[2]=0x0008;			//r2,run
	game_map_tbl[3]=pad1_map_tbl[3]=pad2_map_tbl[3]=0x0008;			//l2,run

	game_map_tbl[4]=pad1_map_tbl[4]=pad2_map_tbl[4]=0x0020;			//triangle, hk
	game_map_tbl[5]=pad1_map_tbl[5]=pad2_map_tbl[5]=0x0040;			//circle, lk
	game_map_tbl[6]=pad1_map_tbl[6]=pad2_map_tbl[6]=0x0080;			//x, lp
	game_map_tbl[7]=pad1_map_tbl[7]=pad2_map_tbl[7]=0x0010;			//square, hp

	game_map_tbl[8]=pad1_map_tbl[8]=pad2_map_tbl[8]=0x0100;			//coll box, (SELECT BUTTON)
	game_map_tbl[9]=pad1_map_tbl[9]=pad2_map_tbl[9]=0x0200;			//run, needed for sony box controllers
	game_map_tbl[10]=pad1_map_tbl[10]=pad2_map_tbl[10]=0x0400;		//block, needed for sony box controllers
	game_map_tbl[11]=pad1_map_tbl[11]=pad2_map_tbl[11]=0x0800;		//start

	game_map_tbl[12]=pad1_map_tbl[12]=pad2_map_tbl[12]=0x1000;		//up
	game_map_tbl[13]=pad1_map_tbl[13]=pad2_map_tbl[13]=0x2000;		//right
	game_map_tbl[14]=pad1_map_tbl[14]=pad2_map_tbl[14]=0x4000;		//down
	game_map_tbl[15]=pad1_map_tbl[15]=pad2_map_tbl[15]=0x8000;		//left

/*********************************************************
 ** 			CRITICAL SECTION CODE 					**
 *********************************************************/
	EnterCriticalSection_PSX();

	/* Setup Vblank Interrupt Triggering */
#if 0
	vbEvent=OpenEvent(RCntCNT3,EvSpINT,EvMdINTR,mk_vblank_int);
	DisableEvent(vbEvent);
	SetRCnt(RCntCNT3);
#endif
	VSyncCallback(mk_vblank_int);

	/* hblank counter, used for rnd #s */
#ifdef TODO_HBLANK // rseed?
	SetRCnt(RCntCNT1,32767,RCntMdNOINTR);
	StartRCnt(RCntCNT1);
#endif

	ExitCriticalSection_PSX();
/*********************************************************
 ** 			CRITICAL SECTION CODE 					**
 *********************************************************/

	return;
}

/******************************************************************************
 Function: void mk_vblank_int(void)

 By: David Schwartz

 Date: Aug 9, 1994

 Parameters: None

 Returns: None

 Description:	VBLANK ROUTINE
				1) vblank bookeeping
				2) stack various switch processes based on joy input
				3) screen drawing and switching stuff
				4) coin handling processing (MIGHT BE ARCADE SPECIFIC ONLY)
******************************************************************************/
static uint16 irq_tick;
extern short or1;

void mk_vblank_int(void)
{
	JOYPAD swprev1,swprev2;
	JOYPAD sw0,swstate;

	/* vblank book keeping */
	irq_timer++;
	if ( f_pause<PAUSE_OFF )
		irq_tick++;
	tick=(irq_tick*55)/60;

	/* switch scan routines */
	swcurr.padvalue=PadRead(SONY_PAD_ID);		/* read current joystick (P2:P1) */
	or1+=(swcurr.u.p1pad+swcurr.u.p2pad);

	/* remap input to correct values */
	if ( gstate==GS_FIGHTING || gstate==GS_ROUND_INTRO)
	{
		swcurr.u.p1pad=joy_remap(swcurr.u.p1pad,pad1_map_tbl);
		swcurr.u.p2pad=joy_remap(swcurr.u.p2pad,pad2_map_tbl);
	}
	else
	{
		swcurr.u.p1pad=joy_remap(swcurr.u.p1pad,game_map_tbl);
		swcurr.u.p2pad=joy_remap(swcurr.u.p2pad,game_map_tbl);
	}

	/* save switch values */
	swprev1.padvalue=swtemp1.padvalue;					/* retrieve last joystick (P2:P1) */
	swprev2.padvalue=swtemp2.padvalue;					/* retrieve last last joystick (P2:P1) */

	swtemp2.padvalue=swtemp1.padvalue;					/* update last last joystick */
	swtemp1.padvalue=swcurr.padvalue;						/* update last joystick */

	if ((sw0.padvalue=swcurr.padvalue ^ swprev1.padvalue) != 0) 			/* bits that changed */
	{
		/* closed switch tests */
		if ((swstate.padvalue=sw0.padvalue & swcurr.padvalue) != 0)		/* bits that changed and just closed */
		{
		 	swstate.padvalue &= ~(swprev1.padvalue | swprev2.padvalue);   	/* only pass if last 2 stats --> open, open */
		 	stack_switch_bits(swstate.padvalue,SW_STACK_CLOSE_OFFSET);
		}

		/* open switch tests */
		swstate.padvalue = ~swcurr.padvalue & swprev1.padvalue;		/* bits that changed and just opened */
		stack_switch_bits(swstate.padvalue,SW_STACK_OPEN_OFFSET);
	}

	//-NOTE- routines that besint32 here gravity & scroll are with mkos.c

	/* handle coin processing */

	return;
}

/******************************************************************************
 Function: void stack_switch_bits(uint32 swstate,uint16 swoffset)

 By: David Schwartz

 Date: Aug 9, 1994

 Parameters: swstate = bits to add to switch state
			 swoffset = base offset into table

 Returns: None

 Description:	This routine will add an entry to the switch stack for each
				bit set in the swstate.  These switches are then retrieved in the
				exec(main) loop and joystick processes are setup.
******************************************************************************/
void stack_switch_bits(uint32 swstate,uint16 swoffset)
{
	uint32 sw0;
	uint16 i=0;

	while (swstate)
	{
		if ((sw0=swstate & 1) != 0)			/* is lowest bit set, if so add to switch stack */
		{
			if (swstack>=&swstmn[SWSTCK_SIZE])	/* check if we have gone past end of stack */
				return;

			*swstack=i+swoffset;		/* push switch number onto stack (0-31)+OFFSET */
			swstack++;
		}

		i++;							/* next bit position */

		swstate=(0xfffffffe & swstate)>>1;	/* remove bit and shift next bit down */
	}

	return;
}

/******************************************************************************
 Function: void ermac(uint16 error)

 By: David Schwartz

 Date: Aug 9, 1994

 Parameters: error #

 Returns: None

 Description:	Report to terminal an error an lock

 System Errors:
  1 = 1 player state has 2 players active (THIS IS NOT GOOD)
  2 = winner_status bad (JOY)
  3 = exobj_er (MKUTIL)
  4 = exprc_er (MKUTIL)
  5 = object_setup could not get an object (mkutil)
  6 = decomp buffer outage
  7 =
  8 = swpal ran out of pals
  9 = rgbstuff could not find a pal
 10 = rgbstuff could not find a pal
 11 = color cycler could not find a pal
 12 = scroll error
 13 = reached code that was not expected to execute (mkutil, frame_a9)
 14 = delobj, cant find object to delete (mkobj)
 15 = alloc_vram_perm, cant alloc cache entry for perm image (mkutil.c)
 16 = no more process left to allocate, (mkos.c)
******************************************************************************/
void ermac(uint16 error)
{
	int wait=0;

#if 0
	switch (error)
	{
		case 1:
			CPRT("1 player state has 2 players active (THIS IS NOT GOOD)");
			break;
		case 2:
			CPRT("winner_status bad (MKJOY)");
			break;
		case 3:
			CPRT("exobj_er (MKUTIL)");
			break;
		case 4:
			CPRT("exprc_er (MKUTIL)");
			break;
		case 5:
			CPRT("object_setup could not get an object (mkutil)");
			break;
		case 6:
			CPRT("ran out of image decomp buffer, (mksony.c)");
			break;
		case 7:
			break;
		case 8:
			CPRT("swpal ran out of pals");
			break;
		case 9:
			CPRT(" rgbstuff could not find a pal");
			break;
		case 10:
			CPRT("rgbstuff could not find a pal");
			break;
		case 11:
			CPRT("color cycler could not find a pal");
			break;
		case 12:
			CPRT("scroll error");
			break;
		case 13:
			CPRT("frame_a9 code wasn't to be executed (mkutil)");
			break;
		case 14:
			CPRT("delobj, object could not be found (mkobj)");
			break;
		case 15:
			CPRT("alloc_vram_perm, can't alloca vram cache entry (mkutil.c)");
			break;
		case 16:
			CPRT("process_create, no more process left to allocate (mkos.c)");
			break;
		default:
			CPRT("UNKNOWN ERROR");
	}
#endif

	while(wait==0)
		POLLING;
	return;
}

/******************************************************************************
 Function: uint16 joy_remap(uint16 input,uint16 *tbl)

 By: David Schwartz

 Date: Jan 1995

 Parameters: input - input bit pattern from joystick
			 tbl - convert table lookup maps input to output

 Returns: remapped joystick buttons

 Description:	This routine will remap the joystick values, based on the user selctions
******************************************************************************/
uint16 joy_remap(uint16 input,uint16 *tbl)
{
	short i;
	uint16 output=0;

	for (i=0;i<MAP_TBL_ENTRIES;i++)
	{
		if (input & 1)
		{
			/* bit set, remap */
			output|=*(tbl+i);		// map table entry contains correct bit to set in output
		}

		input>>=1;					// shift down next bit
	}

	return(output);
}

/******************************************************************************
 Function: uint8 *uncompress_image(uint8 *src)

 By: David Schwartz

 Date: Jan 1995

 Parameters: src - src address compressed image

			 Each image has a 32 bit header:
				bits [31..24] = compression type (0=None, 1=64 RLE, 2=256 RLE)
				bits [23..0] = # of bytes in src compress data + 4 bytes for header

 Returns: dest - dest decompression buffer area

 Description:	This routine will uncompress data via the correct routine.  The results
				will be dumped to the current decompress buffer
******************************************************************************/
uint8 *back_uncompress_image(uint8 *src)
{
uint8 *dest;
uint8 *start;

    start = NULL;

//	switch ((*(char *)src) & 0x03f)  // little endian PK 
	switch (((*( (uint32 *)src)) >>24)&0x3f)
	{
		case 0:		// no compression
			start=src+sizeof(uint32);
			break;
		case 1:		// 64 color comp
			start=dest=(uint8 *)idcomp_ptr;
			unsonyRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
   			break;
		case 2:		// 256 color comp
			start=dest=(uint8 *)idcomp_ptr;
			expand_simpleRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
			break;
		case 3:
			start=dest=(uint8 *)idcomp_ptr;
			back_unbetterSimpleRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
			break;
	}

#if DEBUG
	if ( (idcomp_ptr-idcomp_base)>50*1024 && gstate==GS_FIGHTING )
	{
		LOCKUP;
	}
#endif

    ASSERT(start);

	return(start);
}

uint8 *uncompress_image(uint8 *src)
{
uint8 *dest;
uint8 *start;

    start = NULL;

	switch (((*( (uint32 *)src)) >>24)&0x3f)
	{
		case 0:		// no compression
			start=src+sizeof(uint32);
			break;
		case 1:		// 64 color comp
			start=dest=(uint8 *)idcomp_ptr;
			unsonyRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
   			break;
		case 2:		// 256 color comp
			start=dest=(uint8 *)idcomp_ptr;
			expand_simpleRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
			break;
		case 3:
			start=dest=(uint8 *)idcomp_ptr;
			unbetterSimpleRLE(src,&dest);
			idcomp_ptr=(uint32 *)(((uint32)(dest+3)) & (~3));
			break;
	}

#if DEBUG
	if ( (idcomp_ptr-idcomp_base)>50*1024 && gstate==GS_FIGHTING )
	{
		LOCKUP;
	}
#endif

    ASSERT(start);

	return(start);
}

/******************************************************************************
 Function: void unsonyRLE(uint8 *src, uint8 **dst)

 By: David Schwartz

 Date: Jan 1995

 Parameters: src - src address compressed image
			 dest - ptr to dest decompression buffer area

 Returns: None

 Description:	This routine will uncompression a src image into a decomp buffer (256 color)
******************************************************************************/
void expand_simpleRLE(uint8 *src, uint8 **dst)
{
	int i;
	sint8 *s, *d, ch;
	sint32 srcBytes;

	s = (sint8 *)src + sizeof(sint32);
	d = (sint8 *)(*dst);
	srcBytes = (*(sint32 *)src & 0x00FFFFFF) - sizeof(sint32);
	while (srcBytes > 0)
		if ((i = *s++) < 0)
		{               					/* if < 0 then zero based count */
			ch = *s++;                      /* byte to be repeated */
			for (srcBytes -= 2; i <= 0; i++)
				*d++ = ch;
		}
		else
			for (srcBytes -= i + 2; i >= 0; i--)
				*d++ = *s++;                /* zero based bytes of data */

	*dst = (uint8*)d;
}  /* expand_simpleRLE */

/******************************************************************************
 Function: void unsonyRLE(uint8 *src, uint8 **dst)

 By: David Schwartz

 Date: Jan 1995

 Parameters: src - src address compressed image
			 dest - ptr to dest decompression buffer area

 Returns: None

 Description:	This routine will uncompression a src image into a decomp buffer (64 color)
******************************************************************************/
void unsonyRLE(uint8 *src, uint8 **dst)
{
	uint16 someshort;
	sint32 Lrunlen;
	int complete, partial;
	uint8 *packdata, *packlen;
	uint16 *buffer;

    ASSERT(0); // TODO unused?

/*	static void *table[32] = {&&case2, &&case4, &&case6, &&case8, &&case10, &&case12,
							  &&case14, &&case16, &&case18, &&case20, &&case22, &&case24,
							  &&case26, &&case28, &&case30, &&case32, &&case34, &&case36,
							  &&case38, &&case40, &&case42, &&case44, &&case46, &&case48,
							  &&case50, &&case52, &&case54, &&case56, &&case58, &&case60,
							  &&case62, &&case64}; */

	packdata = src;
	packlen = packdata + (*((sint32*)packdata) & 0x00FFFFFF);
	buffer = (uint16 *)(*dst);

	for (packdata += 4; packdata < packlen; ) {
		someshort = *((uint16*)packdata);
        packdata += sizeof(uint16);

		if (someshort & 0x8000)
        {
			Lrunlen = someshort & 0x01FF;
			someshort &= 0x7E00;
			someshort = (someshort >> 1) | (someshort >> 9);
			complete = Lrunlen >> 6;
			partial = Lrunlen & 63;

			if (!partial) {
				partial = 64;
				complete--;
			}

			switch((partial >> 1) - 1) {
				case 0:
					goto case2;
				case 1:
					goto case4;
				case 2:
					goto case6;
				case 3:
					goto case8;
				case 4:
					goto case10;
				case 5:
					goto case12;
				case 6:
					goto case14;
				case 7:
					goto case16;
				case 8:
					goto case18;
				case 9:
					goto case20;
				case 10:
					goto case22;
				case 11:
					goto case24;
				case 12:
					goto case26;
				case 13:
					goto case28;
				case 14:
					goto case30;
				case 15:
					goto case32;
				case 16:
					goto case34;
				case 17:
					goto case36;
				case 18:
					goto case38;
				case 19:
					goto case40;
				case 20:
					goto case42;
				case 21:
					goto case44;
				case 22:
					goto case46;
				case 23:
					goto case48;
				case 24:
					goto case50;
				case 25:
					goto case52;
				case 26:
					goto case54;
				case 27:
					goto case56;
				case 28:
					goto case58;
				case 29:
					goto case60;
				case 30:
					goto case62;
				case 31:
					goto case64;
			}
				 

			//goto *table[(partial >> 1) - 1];

			case64:	buffer[0] = someshort; buffer++;
			case62:	buffer[0] = someshort; buffer++;
			case60:	buffer[0] = someshort; buffer++;
			case58:	buffer[0] = someshort; buffer++;
			case56:	buffer[0] = someshort; buffer++;
			case54:	buffer[0] = someshort; buffer++;
			case52:	buffer[0] = someshort; buffer++;
			case50:	buffer[0] = someshort; buffer++;
			case48:	buffer[0] = someshort; buffer++;
			case46:	buffer[0] = someshort; buffer++;
			case44:	buffer[0] = someshort; buffer++;
			case42:	buffer[0] = someshort; buffer++;
			case40:	buffer[0] = someshort; buffer++;
			case38:	buffer[0] = someshort; buffer++;
			case36:	buffer[0] = someshort; buffer++;
			case34:	buffer[0] = someshort; buffer++;
			case32:	buffer[0] = someshort; buffer++;
			case30:	buffer[0] = someshort; buffer++;
			case28:	buffer[0] = someshort; buffer++;
			case26:	buffer[0] = someshort; buffer++;
			case24:	buffer[0] = someshort; buffer++;
			case22:	buffer[0] = someshort; buffer++;
			case20:	buffer[0] = someshort; buffer++;
			case18:	buffer[0] = someshort; buffer++;
			case16:	buffer[0] = someshort; buffer++;
			case14:	buffer[0] = someshort; buffer++;
			case12:	buffer[0] = someshort; buffer++;
			case10:	buffer[0] = someshort; buffer++;
			case8:	buffer[0] = someshort; buffer++;
			case6:	buffer[0] = someshort; buffer++;
			case4:	buffer[0] = someshort; buffer++;
			case2:	buffer[0] = someshort; buffer++;

			if (complete--)
				goto case64;

		}
		else
        {
            buffer[0] = someshort;
            buffer++;
        }
	}

	*dst=(uint8 *)buffer;
}  /* unsonyRLE */

/******************************************************************************
 Function: void unbetterSimpleRLE(uint8 *src, uint8 **dst)

 By: David Schwartz

 Date: Jan 1995

 Parameters: src - src address compressed image
			 dest - ptr to dest decompression buffer area

 Returns: None

 Description:	This routine will uncompression a src image into a decomp buffer (64 color)
******************************************************************************/

#define NEXTBYTE(var)   \
switch (state++) {      \
	case 0:                                     \
		c1 = *src++;                            \
		c2 = *src++;                            \
		c3 = *src++;                            \
		var = c1 >> 2;                          \
		break;                                  \
	case 1:                                     \
		var = (c2 >> 4) | ((c1 << 4) & 0x30);   \
		break;                                  \
	case 2:                                     \
		var = ((c2 << 2) & 0x3C) | (c3 >> 6);   \
		break;                                  \
	case 3:                                     \
		var = c3 & 0x3F;                        \
		state = 0;                              \
		break;                                  \
}

void unbetterSimpleRLE(uint8 *src, uint8 **dst)
{
	sint32 i = 0, state;
	uint8 ch = 0, c1 = 0, c2 = 0, c3 = 0;
	sint32 srcBytes;
	uint8 *buffer;

	srcBytes = (*(sint32 *)src & 0x00FFFFFF) - (sizeof(sint32));
	srcBytes = srcBytes + (srcBytes / 3) - (src[3] >> 6);
	src += sizeof(sint32);
	buffer = *dst;
	state = 0;
	while (srcBytes > 0)
	{
		NEXTBYTE(i);
		if (i < 32)
		{                       			/* if < 32 then zero based count */
			NEXTBYTE(ch);                   /* byte to be repeated */
			for (srcBytes -= 2; i >= 0; i--)
				*buffer++ = ch;
		}
		else
		{
			i -= 32;
			for (srcBytes -= i + 2; i >= 0; i--)
				NEXTBYTE(*buffer++);           /* zero based bytes of data */
		}
	}

	*dst=buffer;
}  /* unbetterSimpleRLE */

void back_unbetterSimpleRLE(uint8 *src, uint8 **dst)
{
	sint32 i = 0, state;
	uint8 ch = 0, c1 = 0, c2 = 0, c3 = 0;
	sint32 srcBytes;
	uint8 *buffer;

	srcBytes = (*(sint32 *)src & 0x00FFFFFF) - (sizeof(sint32));
	srcBytes = srcBytes + (srcBytes / 3) - (src[3] >> 6);
	src += sizeof(sint32);
	buffer = *dst;
	state = 0;
	while (srcBytes > 0)
	{
		NEXTBYTE(i);
		if (i < 32)
		{                       			/* if < 32 then zero based count */
			NEXTBYTE(ch);                   /* byte to be repeated */
			for (srcBytes -= 2; i >= 0; i--)
				*buffer++ = ch;
		}
		else
		{
			i -= 32;
			for (srcBytes -= i + 2; i >= 0; i--)
				NEXTBYTE(*buffer++);           /* zero based bytes of data */
		}
	}

	*dst=buffer;
}  /* unbetterSimpleRLE */



#if DEBUG==1
uint16 DLoadTPage(u_sint32 *pix, int tp, int abr, int x, int y, int w, int h)
{
	volatile uint16 wait;

	if ((ADDRESS)pix<0x80000000 || (ADDRESS)pix>0x807d0000)
	{
		wait=0;
		while (wait==0)
		{
			POLLING;
		}

		return(0);

	}
	else
	{
		return(LoadTPage(pix,tp,abr,x,y,w,h));
	}
}

int DLoadImage(RECT *rect, u_sint32 *p)
{
	volatile uint16 wait;

	if ((ADDRESS)p<0x80000000 || (ADDRESS)p>0x807d0000)
	{
		wait=0;
		while (wait==0)
		{
			POLLING;
		}

		return(0);
	}
	else
	{
		return(LoadImagePSX(rect,p));
	}
}
#endif

/******************************************************************************
 Function: void load_perm_art(void)

 By: David Schwartz

 Date: April 1995

 Parameters: None

 Returns: None

 Description:	load in text fonts and control panel art (perm) only need to do once
******************************************************************************/
void load_perm_art(void)
{

	/* load control panel graphics */
	texture_level_load(LVL_CONTROL,SYNC_LOAD);
	control_floor_tpage=LoadTPage((uint32*)p2_heap,TEXTURE_MODE,0,CP_TEXT_X,CP_TEXT_Y,256,256);		// 0 trans for score bar
	DrawSync(0);

	/* load loading message graphics */
	texture_level_load(LVL_LOADING,SYNC_LOAD);
	load_tpage=LoadTPage((uint32*)p2_heap,TEXTURE_MODE,0,LOADING_BASE_X,LOADING_BASE_Y,256,70);		// 0 trans for score bar
	DrawSync(0);

	/* load text graphics */
	setup_text_fonts();

	return;
}


// wrapper implementation
int f_block_flip;
int iWinDisableESC;
int Loop_Time;

extern uint32 SCREEN[BUFFER_WIDTH * BUFFER_HEIGHT];

uint16 EMU_VRAM[1024 * 512];

sint32 draw_tpage;

#define x_min(a,b) ((a)<(b)?(a):(b))
#define x_max(a,b) ((a)>(b)?(a):(b))

uint32 pad_state;

void PadInit(uint32 pad)
{
    pad_state = 0;
}

void SetDispMask(int mask)
{

}

DISPENV *PutDispEnv(DISPENV *env)
{
    return NULL;
}

DISPENV *SetDefDispEnv(DISPENV *env, int x, int y, int w, int h)
{
    return NULL;
}

DRAWENV *PutDrawEnv(DRAWENV *env)
{
    return NULL;
}

DRAWENV *SetDefDrawEnv(DRAWENV *env, int x, int y, int w, int h)
{
    return NULL;
}

void SetDrawMode(DR_MODE *p, int dfe, int dtd, int tpage, RECT_PSX *tw)
{
    draw_tpage = tpage;
}

void SetBlockFill(BLK_FILL *p)
{
    p->code = 0x02;
}

P_TAG *ClearOTag(P_TAG *ot, int n)
{
    // clear object table in forwards direction
    P_TAG *i, *j;
    int count;

    for (i = (ot), j = (ot + 1), count = 1; count < n; i++, j++, count++)
    {
        i->addr = j;
        i->code = 0;
    }
    i->addr = NULL;

    return(i);
}


void DrawOTag(P_TAG *p)
{
    memset(SCREEN, 0, sizeof(SCREEN));
    while (p)
    {
        if (p->code != 0)
        {
            DrawPrim(p);
        }
        p = p->addr;
    }
}

void DrawBox(sint32 minX, sint32 minY, sint32 maxX, sint32 maxY, uint32 color)
{
    sint32 i;

    minX += cdb->draw.ofs[0];
    maxX += cdb->draw.ofs[0];
    minY += cdb->draw.ofs[1];
    maxY += cdb->draw.ofs[1];

    if (minX > maxX)
    {
        i = maxX;
        maxX = minX;
        minX = i;
    }

    if (minY > maxY)
    {
        i = maxY;
        maxY = minY;
        minY = i;
    }

    if (minX < 0)
    {
        minX = 0;
    }

    if (minY < 0)
    {
        minY = 0;
    }

    if (maxX > BUFFER_WIDTH)
    {
        maxX = BUFFER_WIDTH;
    }

    if (maxY > BUFFER_HEIGHT)
    {
        maxY = BUFFER_HEIGHT;
    }

    if (maxX <= minX || maxY <= minY)
        return;

    for (i = minX; i < maxX; i++)
    {
        SCREEN[i + minY * BUFFER_WIDTH] =
        SCREEN[i + (maxY - 1) * BUFFER_WIDTH] = color;
    }

    for (i = minY; i < maxY; i++)
    {
        SCREEN[minX + i * BUFFER_WIDTH] =
        SCREEN[(maxX - 1) + i * BUFFER_WIDTH] = color;
    }
}

#define swap(a,b) { sint32 _t = a; a = b; b = _t; }

void DrawSpriteSlow(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    sint32 x, y;
    uint8 index;
    uint16 clut_color;
    uint8 r, g, b;
    sint32 u, v;
    uint16 *clut_ptr = EMU_VRAM + (((clut & 0x3F) << 4) + (clut >> 6) * 1024);

    for (y = y0; y < y1; y++)
    {
        for (x = x0; x < x1; x++)
        {
            if (x >= 0 && y >= 0 && x < BUFFER_WIDTH && y < BUFFER_HEIGHT)
            {
                u = u0 + (u1 - u0) * (x - x0) / (x1 - x0);
                v = v0 + (v1 - v0) * (y - y0) / (y1 - y0);

                u += (tpage & 15) << (6 + 1);
                v += (tpage & 16) << 4;

                index = ((uint8*)EMU_VRAM)[u + v * (1024 * 2)];

                if (index == 0)
                    continue;

                clut_color = clut_ptr[index];

                r = (0x1F & clut_color) << 3;
                g = (0x1F & (clut_color >> 5)) << 3;
                b = (0x1F & (clut_color >> 10)) << 3;

                //SCREEN[x + y * BUFFER_WIDTH] = index | (index << 8) | (index << 16) | 0xFF000000;// 0xFFFFFFFF;
                SCREEN[x + y * BUFFER_WIDTH] = b | (g << 8) | (r << 16) | 0xFF000000;// 0xFFFFFFFF;
            }
        }
    }
}

void DrawSpriteFast(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    // TODO optimize
    DrawSpriteSlow(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
}

void DrawSprite(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
    if (x1 - x0 == abs(u1 - u0) && y1 - y0 == abs(v1 - v0))
    {
        DrawSpriteFast(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
    }
    else
    {
        DrawSpriteSlow(x0, y0, x1, y1, u0, v0, u1, v1, color, tpage, clut);
    }

    //DrawBox(x0, y0, x1, y1, 0xFF00FF00);
}

void DrawFT4(POLY_FT4 *p)
{
    sint32 x0 = p->x0;
    sint32 x1 = p->x1;
    sint32 y0 = p->y0;
    sint32 y2 = p->y2;

    sint32 u0 = p->u0;
    sint32 u1 = p->u1;

    sint32 v0 = p->v0;
    sint32 v2 = p->v2;

    if (x0 > x1) // h flip
    {
        swap(x0, x1);
        swap(u0, u1);
    }

    if (y0 > y2) // v flip
    {
        swap(y0, y2);
        swap(v0, v2);
    }

    ASSERT(p->y0 == p->y1);
    ASSERT(p->x0 == p->x2);

    DrawSprite(x0, y0, x1, y2, u0, v0, u1, v2, 0x808080, p->tpage, p->clut);
}

void DrawPrim(P_TAG *prim)
{
    sint32 code = (prim->code) & 0xfc;

    switch (code)
    {
        case 0x02: // Fill
        {
            BLK_FILL *p = (BLK_FILL*)prim;
            DrawBox(p->x0, p->y0, p->x0 + p->w, p->y0 + p->h, p->b0 | (p->g0 << 8) | (p->r0 << 16) | 0xFF000000);
            break;
        }
        case 0x28: // F4
        {
            POLY_F4 *p = (POLY_F4*)prim;
            DrawBox(p->x0, p->y0, p->x3, p->y3, p->b0 | (p->g0 << 8) | (p->r0 << 16) | 0xFF000000);
            break;
        }
        case 0x2C: // FT4
        {
            POLY_FT4 *p = (POLY_FT4*)prim;
            DrawFT4(p);
            break;
        }
        case 0x64:
        {
            SPRT *p = (SPRT*)prim;
            DrawSprite(p->x0, p->y0, p->x0 + p->w, p->y0 + p->h, p->u0, p->v0, p->u0 + p->w, p->v0 + p->h, 0x808080, draw_tpage, p->clut);
            //DrawBox(p->x0, p->y0, p->x0 + p->w, p->y0 + p->h, p->b0 | (p->g0 << 8) | (p->r0 << 16) | 0xFF000000);
            break;
        }
    }
}

int DrawSync(int mode)
{
    // TODO
    return 0;
}

void AddPrim(P_TAG *ot, P_TAG *p)
{
    p->addr = ot->addr;
    ot->addr = p;
}

void SetPolyF4(POLY_F4 *p)
{
    p->code = 0x28;
}

void SetPolyFT4(POLY_FT4 *p)
{
    p->code = 0x2C;
}

void SetSemiTrans(void *p, int abe)
{
}

void SetSprt(SPRT *p)
{
    p->code = 0x64;
}

uint16 GetClut(int x, int y)
{
    return ((y << 6) | ((x >> 4) & 0x3f));
}

uint16 GetTPage(int tp, int abr, int x, int y)
{
    return (((tp & 0x3) << 7) | ((abr & 0x3) << 5) | ((y & 0x100) >> 4) | ((x & 0x3ff) >> 6));
}

int LoadImagePSX(RECT_PSX *rect, uint32 *p)
{
    uint16 *src = (uint16*)p;
    uint16 *dst = EMU_VRAM + 1024 * rect->y + rect->x;
    sint32 w = rect->w;
    sint32 h = rect->h;
    sint32 y;

    ASSERT(rect->x <= 1024 && rect->x + rect->w <= 1024);
    ASSERT(rect->y <= 512 && rect->y + rect->h <= 512);

    for (y = 0; y < h; y++)
    {
        memcpy(dst, src, w * sizeof(uint16));
        src += w;
        dst += 1024;
    }

#if 0
    {
        FILE *f = fopen("test.raw", "wb");
        fwrite(EMU_VRAM, 1, 1024 * 512 * 2, f);
        fclose(f);
    }
#endif

    return 1;
}

uint16 LoadTPage(uint32 *pix, int tp, int abr, int x, int y, int w, int h)
{
    RECT_PSX rect;

    switch (tp)
    {
        case 0: // 4-bit
            w >>= 2;
            break;
        case 1: // 8-bit
            w >>= 1;
            break;
        default: // 16-bit
            break;
    }

    rect.x = x;
    rect.y = y;
    rect.w = w;
    rect.h = h;

    LoadImagePSX(&rect, pix);
    return GetTPage(tp, abr, x, y);
}

void LoadMk3Palette(uint16 *srcpal,int nelem, int x,int y)
{
    RECT_PSX rect;
    rect.x = x;
    rect.y = y;
    rect.w = nelem;
    rect.h = 1;
    LoadImagePSX(&rect, (uint32*)srcpal);
}

void CdFlush(void)
{
    // empty
}

void FlushCache(void)
{
    // empty
}

int CheckForDefautNoKeys(int buttonix)
{
    // WTF?
    return 0;
}

void ClearKeyBuffer(void)
{
    // WTF?
}

void EnterCriticalSection_PSX(void)
{

}

void ExitCriticalSection_PSX(void)
{

}

char *GetKeyString(int keyval)
{
    return '\0';
}

int ShiftKeyState(void)
{
    return 0;
}

void SetDefaultKeymap(void)
{
}

int GetButtonMapkey(int buttonix)
{
    return 0;
}

int SetButtonMapkey(int buttonix, int mapchar)
{
    return 0;
}

void update_kpic_clut(KludgePic *pic)
{
    //
}

uint32 JoyGetNative(int which)
{
    return 0;
}

int SetBitButtons(int bitix,uint32 buttons)
{
    return 0;
}

uint32 GetBitButtons(int bitix)
{
    return 0;
}

void SetDefaultButtonmap(void)
{
}

uint32 GetKeyNowait(void)
{
    return 0;
}

int VSync(int mode)
{
    return 0;
}

void* VSyncCallback(void (*f)(void))
{
    return NULL;
}

char* MapStartKeyToString(int player)
{
    return "";
}

// PSX SPU
uint32 end_of_sram;

void psxspu_init(void)
{
}

void psxspu_init_reverb(sint32  rev_mode, short depthleft, short depthright, sint32  delay, sint32  feedback)
{
}

void psxspu_set_reverb_depth(short depthleft, short depthright)
{
}

void psxspu_fadeengine(void)
{
}

void psxspu_set_master_vol(int vol)
{
}

int psxspu_get_master_vol(void)
{
    return 0;
}

void psxspu_start_master_fade(int msec,int destvol)
{
}

void psxspu_stop_master_fade(void)
{
}

//returns zero when fade is done
int psxspu_get_master_fade_status(void)
{
    return 0;
}

void psxspu_set_cd_vol(int vol)
{
}

int psxspu_get_cd_vol(void)
{
    return 0;
}

void psxspu_start_cd_fade(int msec,int destvol)
{
}

void psxspu_stop_cd_fade(void)
{
}

int psxspu_get_cd_fade_status(void)
{
    return 0;
}

void psxspu_setcdmixon(void)
{
}

void psxspu_setcdmixoff(void)
{
}

// PSX CD
int psxcd_async_on(void)
{
    return 0;
}

int psxcd_seeking_for_play(void)
{
    return 0;
}

int psxcd_waiting_for_pause(void)
{
    return 0;
}

int           cdl_insetmode;
int           cdl_intr;
uint8 cdl_stat;
uint8 cdl_com;

int           cdl_errcount;
int           cdl_errintr;
uint8 cdl_errstat;
uint8 cdl_errcom;
int readcount;
int playcount;

void psxcd_init(void)
{
}

void psxcd_exit(void)
{
}

void psxcd_disable_callbacks(void)
{
}

void psxcd_enable_callbacks(void)
{
}

void psxcd_set_data_mode(void)
{
}

PsxCd_File* psxcd_open(char *filename)
{
    return NULL;
}

void psxcd_async_read_cancel(void)
{
}

int psxcd_async_read(void *destptr, int readbytes, PsxCd_File *fileptr)
{
    return 0;
}

int psxcd_read(void *destptr, int readbytes, PsxCd_File *fileptr)
{
    return 0;
}

int psxcd_seek(PsxCd_File *fileptr, int seekpos, int seekmode)
{
    return 0;
}

uint32 psxcd_tell(PsxCd_File *fileptr)
{
    return 0;
}

void psxcd_close(PsxCd_File *fileptr)
{
}

// PSX CD-AUDIO commands

void psxcd_set_stereo(int stereo_true)
{
}

void psxcd_set_audio_mode(void)
{
}

void psxcd_seek_for_play(int track)
{
}

void psxcd_seek_for_play_at(int track, int sectoroffset)
{
}

void psxcd_play(int track, int vol)
{
}

void psxcd_play_at(int track, int vol, int sectoroffset)
{
}

void psxcd_set_loop_volume(int volforloop)
{
}

void psxcd_play_at_andloop(int track, int vol, int sectoroffset, int fadeuptime, int tracktoloop, int volforloop, int loopstartsectoroffset, int loopstartfadeuptime)
{
}

void psxcd_stop(void)
{
}

void psxcd_pause(void)
{
}

void psxcd_restart(int vol)
{
}

int psxcd_play_status(void)
{
    return 0;
}

int psxcd_elapsed_sectors(void)
{
    return 0;
}

void psxcd_init_pos(void)
{

}

// wess
void wess_master_sfx_vol_set(char volume)
{
}

void wess_master_mus_vol_set(char volume)
{
}

void wess_pan_mode_set(char mode)
{
}
