/******************************************************************************
 File: mksony.c

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III SONY SPECIFIC ROUTINES
******************************************************************************/

/* INCLUDES */
#include "system.h"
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
#if PAL_VERSION==1
/*these are the offsets of the active screen area from the top left of the  */
/*screen  pal(320*256)= 21      ntsc(320*240) = 28 */
/*this is to center the letter box effect */

	db[1].disp.screen.x = db[0].disp.screen.x = 1;		//SCREEN_X;
	db[1].disp.screen.y = db[0].disp.screen.y = 21;		//SCREEN_Y;
/*this line sets the hardware to pal mode */
	SetVideoMode(MODE_PAL);
#endif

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
extern short or1;

void mk_vblank_int(void)
{
	JOYPAD swprev1,swprev2;
	JOYPAD sw0,swstate;

    tick++;

	/* switch scan routines */
	swcurr.padvalue=input_get_state();		/* read current joystick (P2:P1) */
	or1+=(swcurr.u.p1pad+swcurr.u.p2pad);       // TODO use proper randomize?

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

    draw_clear();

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

#ifdef _DEBUG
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

    ASSERT(0);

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

    // TODO only by BKGDMARK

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
typedef struct
{
    sint32 offset;
    sint16 x, y, w, h;
} TPAGE_INFO;

void load_perm_art(void)
{
    ADDRESS *ptr = (ADDRESS*)p2_heap;
    TPAGE_INFO *info;
    sint32 i, num_pages;

    CallOnBigStack((void*)app_fread, "GAME.OVL", SYNC_LOAD, common_heap);
    CallOnBigStack((void*)app_fread, "TITLE.OVL", SYNC_LOAD, p2_heap);

    num_pages = GET_LONG(ptr)++;
    info = (TPAGE_INFO*)ptr;

    ASSERT(num_pages == ArrayCount(tpages));

    for (i = 0; i < num_pages; i++, info++)
    {
        tpages[i] = LoadTPage((uint32*)(p2_heap + info->offset), TEXTURE_MODE, 0, info->x, info->y, info->w, info->h);
    }

    font_lists[0].f_tpage = font_lists[1].f_tpage = font_lists[2].f_tpage = font_tpage;
}

uint32 pad_state;
uint32 pad_hit_state;

uint16 GetClut(int x, int y)
{
    return ((y << 6) | ((x >> 4) & 0x3f));
}

uint16 GetTPage(int tp, int abr, int x, int y)
{
    return (((tp & 0x3) << 7) | ((abr & 0x3) << 5) | ((y & 0x100) >> 4) | ((x & 0x3ff) >> 6));
}

uint16 LoadTPage(uint32 *pix, int tp, int abr, int x, int y, int w, int h)
{
    RECT_PSX rect;

    switch (tp)
    {
        case 0: // 4-bit
            ASSERT(0);
            w >>= 2;
            break;
        case 1: // 8-bit
            w >>= 1;
            break;
        default: // 16-bit
            ASSERT(0);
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

int CheckForDefautNoKeys(int buttonix)
{
    // WTF?
    return 0;
}

void ClearKeyBuffer(void)
{
    // WTF?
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

char* MapStartKeyToString(int player)
{
    return "";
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
