/******************************************************************************
 File: mktext.c

 Date: Jan 1995

 (C) Williams Entertainment

 Mortal Kombat III Text Routines
******************************************************************************/

/* INCLUDES */
#include "system.h"
#include "mkbkgd.h"
#include "mkobj.h"
#include "mkos.h"
#include "mkutil.h"
#include "mkani.h"
#include "mkguys.h"
#include "mkmain.h"
#include "mkgame.h"
#include "mkfile.h"
#include "mktext.h"

static uint16 stringid = 0;

/*number of argument bytes for control character (1-1f) */
const uint8 control_tab[] =
{
	2,2,2,4,
    4,4,4,4,
    0,0,0,0,
    0,0,0,0,
    0,0,0,0,
    0,0,0,0,
    0,0,0,0,
    0,0,0,0
};

const FNTTPAGE font7_panel_info[] =
{
    {66,57,6,10},   //  !, 0x21
    {44,98,7,5},    //  "
    {0,0,0,0},      //  #, invalid
    {0,0,0,0},      //  $, invalid
    {72,57,10,9},   //  %
    {0,0,0,0},      //  &, invalid
    {51,98,6,5},    //  '
    {14,91,9,12},   //  (
    {23,91,9,12},   //  )
    {0,0,0,0},      //  *, invalid
    {0,0,0,0},      //  +, invalid
    {64,86,4,11},   //  ,
    {118,88,5,6},   //  -
    {11,93,3,10},   //  .
    {65,74,9,11},   //  /
    {90,0,8,9},     //  0
    {76,94,6,9},    //  1
    {82,94,9,9},    //  2
    {91,94,9,9},    //  3
    {80,32,8,9},    //  4
    {87,20,7,9},    //  5
    {74,66,8,10},   //  6
    {92,9,8,9},     //  7
    {71,24,9,10},   //  8
    {77,12,8,10},   //  9
    {98,0,4,9},     //  :
    {0,0,0,0},      //  ;, invalid
    {0,0,0,0},      //  <, invalid
    {120,94,5,6},   //  =, map to dash
    {0,0,0,0},      //  >, invalid
    {84,0,6,10},    //  ?
    {0,0,0,0},      //  @, invalid
    {71,34,9,10},   //  A, 0x61
    {86,41,9,9},    //  B
    {88,29,6,9},    //  C
    {91,50,9,9},    //  D
    {92,59,8,9},    //  E
    {94,18,9,9},    //  F
    {100,9,9,9},    //  G
    {77,44,9,10},   //  H
    {102,0,6,9},    //  I
    {68,85,8,11},   //  J
    {74,76,10,9},   //  K
    {108,0,7,9},    //  L
    {0,93,11,9},    //  M
    {76,85,10,9},   //  N
    {94,27,8,9},    //  O
    {95,36,9,9},    //  P
    {82,54,9,10},   //  Q
    {82,64,10,10},  //  R
    {102,27,8,9},   //  S
    {103,18,8,9},   //  T
    {109,9,8,9},    //  U
    {115,0,8,9},    //  V
    {66,48,11,9},   //  W
    {84,74,10,10},  //  X
    {86,84,8,10},   //  Y
    {94,68,9,9},    //  Z
    {80,22,7,10},   //  [
    {0,0,0,0},      //  \, invalid
    {85,10,7,10},   //  ]
};

const FNTTPAGE font7N_panel_info[] =
{
    {73,96,2,7},    //  !, 0x21
    {77,54,5,3},    //  "
    {0,0,0,0},      //  #, invalid
    {0,0,0,0},      //  $, invalid
    {66,67,8,7},    //  %
    {0,0,0,0},      //  &, invalid
    {115,48,2,3},   //  '
    {123,0,4,9},    //  (
    {94,77,4,9},    //  )
    {0,0,0,0},      //  *, invalid
    {0,0,0,0},      //  +, invalid
    {94,86,2,8},    //  ,
    {86,50,4,4},    //  -
    {96,86,2,7},    //  .
    {98,77,4,9},    //  /
    {110,27,5,7},   //  0
    {111,18,3,7},   //  1
    {114,18,5,7},   //  2
    {117,9,5,7},    //  3
    {100,61,5,7},   //  4
    {103,68,5,7},   //  5
    {105,61,5,7},   //  6
    {108,53,5,7},   //  7
    {110,44,5,7},   //  8
    {111,34,5,7},   //  9
    {98,86,2,7},    //  :
    {0,0,0,0},      //  ;, invalid
    {0,0,0,0},      //  <, invalid
    {27,87,4,4},    //  =, map to dash
    {0,0,0,0},      //  >, invalid
    {100,86,5,9},   //  ?
    {0,0,0,0},      //  @, invalid
    {115,25,5,7},   //  A, 0x61
    {119,16,5,7},   //  B
    {122,9,5,7},    //  C
    {108,68,5,7},   //  D
    {110,60,5,7},   //  E
    {113,51,5,7},   //  F
    {115,41,5,7},   //  G
    {116,32,5,7},   //  H
    {120,23,2,7},   //  I
    {108,75,5,7},   //  J
    {108,82,5,7},   //  K
    {109,89,4,7},   //  L
    {100,54,8,7},   //  M
    {109,96,6,7},   //  N
    {113,67,6,7},   //  O
    {115,58,5,7},   //  P
    {102,77,6,9},   //  Q
    {118,48,5,7},   //  R
    {120,39,5,7},   //  S
    {121,30,6,7},   //  T
    {122,23,5,7},   //  U
    {113,74,6,7},   //  V
    {100,95,9,7},   //  W
    {113,81,6,7},   //  X
    {113,88,5,7},   //  Y
    {115,95,5,7},   //  Z
    {105,86,3,9},   //  [
    {0,0,0,0},      //  \, invalid
    {100,45,3,9},   //  ]
};

const FNTTPAGE font15_panel_info[] =
{
    {27,63,8,12},   //  !, 0x21
    {64,97,9,5},    //  "
    {0,0,0,0},      //  #, invalid
    {0,0,0,0},      //  $, invalid
    {29,26,13,12},  //  %
    {0,0,0,0},      //  &, invalid
    {57,98,6,5},    //  '
    {0,39,11,14},   //  (
    {0,53,11,14},   //  )
    {0,0,0,0},      //  *, invalid
    {0,0,0,0},      //  +, invalid
    {11,12,6,14},   //  ,
    {103,45,7,8},   //  -
    {27,75,4,12},   //  .
    {31,75,10,12},  //  /
    {32,87,12,12},  //  0
    {35,50,8,12},   //  1
    {37,38,12,12},  //  2
    {42,26,11,12},  //  3
    {44,12,11,12},  //  4
    {45,0,12,12},   //  5
    {35,62,10,12},  //  6
    {43,50,11,12},  //  7
    {31,14,13,12},  //  8
    {49,38,11,12},  //  9
    {53,24,6,12},   //  :
    {0,0,0,0},      //  ;, invalid
    {0,0,0,0},      //  <, invalid
    {104,36,7,8},   //  =, map to dash
    {0,0,0,0},      //  >, invalid
    {55,12,10,12},  //  ?
    {0,0,0,0},      //  @, invalid
    {0,67,14,14},   //  A, 0x61
    {32,0,13,12},   //  B
    {57,0,10,12},   //  C
    {0,81,14,12},   //  D
    {59,24,12,12},  //  E
    {11,39,12,14},  //  F
    {65,12,12,12},  //  G
    {17,0,15,14},   //  H
    {67,0,8,12},    //  I
    {0,12,11,15},   //  J
    {15,26,14,12},  //  K
    {75,0,9,12},    //  L
    {0,27,15,12},   //  M
    {17,14,14,12},  //  N
    {41,74,12,12},  //  O
    {45,62,12,12},  //  P
    {54,50,12,12},  //  Q
    {11,53,13,14},  //  R
    {60,36,11,12},  //  S
    {44,86,11,12},  //  T
    {14,67,13,12},  //  U
    {53,74,12,12},  //  V
    {0,0,17,12},    //  W
    {23,38,14,12},  //  X
    {24,50,11,13},  //  Y
    {14,79,13,12},  //  Z
    {57,62,9,12},   //  [
    {0,0,0,0},      //  \, invalid
    {55,86,9,12},   //  ]
};

const FNTLOOKUP font_lists[] =
{
	{font15_panel_info, 0, 0},				// 15 pt
	{font7_panel_info, 0, 0},				// 7 pt
	{font7N_panel_info, 0, 0}				// 7 pt
};

/******************************************************************************
 Function: void p15_centered(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Dec 1994

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	setup a 15 point font print and print
******************************************************************************/
hString p15_centered(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_15point);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void p15_centered_soff(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Dec 1994

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	setup a 15 point font print and print no shadow
******************************************************************************/
hString p15_centered_soff(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_15point_soff);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void p7_centered(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Dec 1994

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	setup a 15 point font print and print
******************************************************************************/

hString p7_centered(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_7point);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}
hString p7_centered_soff(const char *pa8,short pa9x,short pa9y,uint16 *pal)
{
	lm_setup_pal(pf_7point_soff,pal);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void pds_centered(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Mar 1995

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	dave small font centered
******************************************************************************/
hString pds_centered(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_dave_smallc);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void pds_centered_soff(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Mar 1995

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	dave small font centered, no shadow
******************************************************************************/
hString pds_centered_soff(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_dave_smallc_soff);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}


/******************************************************************************
 Function: void pds_left(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Mar 1995

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	dave small font left
******************************************************************************/
hString pds_left(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_dave_smalll);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void pds_right(char *pa8,short pa9x,short pa9y)

 By: David Schwartz

 Date: Mar 1995

 Parameters: pa8 - ptr to char string
			 pa9x - x pos
			 pa9y - y pos

 Returns: None

 Description:	dave small font right justify
******************************************************************************/
hString pds_right(const char *pa8,short pa9x,short pa9y)
{
	lm_setup(pf_dave_smallr);
	fnt_state.fnt_posx=pa9x;
	fnt_state.fnt_posy=pa9y;
	return(mk_printf(pa8));
}

/******************************************************************************
 Function: void lm_printf(FNTSETUP *fnt_info)

 By: David Schwartz

 Date: Jan 1995

 Parameters: fnt_info - data to init fnt_state, print string follows

 Returns: None

 Description:	setup the fnt state and print out the string
******************************************************************************/
void lm_printf(const FNTSETUP *fnt_info)
{
	lm_setup(fnt_info);
	fnt_info++;					// move to string

	/* convert info */
	mk_printf((const char *)fnt_info);

	return;
}

/******************************************************************************
 Function: void lm_printf_p1(FNTSETUP *fnt_info,uint16 parm1)

 By: David Schwartz

 Date: Jan 1995

 Parameters: fnt_info - data to init fnt_state, print string follows
			 p1 - parameter 1

 Returns: None

 Description:	setup the fnt state and print out the string has 1 parameter to stick into the string
******************************************************************************/
void lm_printf_p1(const FNTSETUP *fnt_info,uint16 parm1)
{
	lm_setup(fnt_info);
	fnt_info++;					// move to string

	/* convert info */
	sprintf(fnt_buffer,(char *)fnt_info,parm1);

	stringer();

	return;
}

/******************************************************************************
 Function: void printf_p1(char *msg,uint16 parm1)

 By: David Schwartz

 Date: Jan 1995

 Parameters: msg - message text
			 p1 - parameter 1

 Returns: None

 Description:	print out the string has 1 parameter to stick into the string
******************************************************************************/
void printf_p1(char *msg,uint16 parm1)
{
	/* convert info */
	sprintf(fnt_buffer,msg,parm1);
	stringer();

	return;
}

/******************************************************************************
 Function: void printf_s1(char *msg,char *parm1)

 By: David Schwartz

 Date: Jan 1995

 Parameters: msg - message text
			 p1 - parameter 1 (string)

 Returns: None

 Description:	print out the string has 1 parameter to stick into the string
******************************************************************************/
void printf_s1(char *msg,char *parm1)
{
	/* convert info */
	sprintf(fnt_buffer,msg,parm1);
	stringer();

	return;
}


/******************************************************************************
 Function: void mk_printf(char *cptr)

 By: David Schwartz

 Date: Jan 1995

 Parameters: cptr - text to print

 Returns: None

 Description:	print out the string
******************************************************************************/
hString mk_printf(const char *cptr)
{
	memcpy(fnt_buffer,cptr,strlen(cptr)+1);
	current_proc->pa8 = (OBJECT*)fnt_buffer;
    return(stringer());
}

/******************************************************************************
 Function: void stringer(void)

 By: David Schwartz

 Date: Jan 1995

 Parameters: fnt_state - init state information
			 fnt_buffer - set to text to print
			 current_proc->pa8 - ptr to fnt_buffer

			str_flags - insert:justify
			bit 17 = set the "no_scroll" bit in oflags2
			bit 16 = 1 insert on obj list
			bit 15 = 1 shadow the characters that get kicked out

			justify =  0 left justify
					   1 center justify
					   2 right justify

 Returns: None

 Description:	read fnt_buffer and create an object lists of text to display
******************************************************************************/

hString stringer(void)
{
	uint32 str_flags = 0;
	sint16 b2 = 0;				// emul b2 register
	XYTYPE initpos;		// a3
	char cur_char;
	const FNTTPAGE *fptr;
	OBJECT *obj,*tobj;			// current object
    char *str;
    uint32 oid = OID_TEXT;

    if (fnt_state.fnt_sleep < 0)
    {
        oid = -fnt_state.fnt_sleep;
    }

	if(++stringid == 0) // generate pseudo handle for string of letter objects
		stringid = 1;

	/* setup correct flag state */

	switch (fnt_state.fnt_routine)
	{
		case STRCNRMOS:
			str_flags=0x18001;
			break;
		case STRCNRMOS_SCR:
			str_flags=0x18001|STR_SCROLL;
			break;
		case STRLNRMOS_SCR:
			str_flags=0x18000|STR_SCROLL;
			break;
		case STRRNRMOS_SCR:
			str_flags=0x18002|STR_SCROLL;
			break;
		case STRCNRMO_SCR:
			str_flags=0x10001|STR_SCROLL;
			break;
		case STRLNRMO_SCR:
			str_flags=0x10002|STR_SCROLL;
			break;
		case STRRNRMO_SCR:
			str_flags=0x10000|STR_SCROLL;
			break;
	}

	string_underline=0;			// clear shadowing and underling flag
	str = fnt_buffer;			// set to start of string to display

	string_shadow=(str_flags & STR_SHADOW) ? 1:0;

	/* stringer_noshad */
	spacing();

	initpos.u.xpos=fnt_state.fnt_posx;
	initpos.u.ypos=fnt_state.fnt_posy;

	justify(str, str_flags & STR_JUSTIFY);

	/* stringr2 */
	while (*str)
	{
		cur_char=*str;
		str++;					// next char
		b0=0;					// not a space, yet

		if (cur_char<' ')
		{
			/* control character */
			switch ((sint16)cur_char)
			{
				case NEW_XY:
					fnt_state.fnt_posx=(sint16)(*str);
					str++;					// next char
					fnt_state.fnt_posy=(sint16)(*str);
					str++;					// next char
					break;
				case NEW_SPACING:
					fnt_state.fnt_spacing=(uint16)(*str);
					str++;					// next char
					break;
				case ASCII_CR:
					fnt_state.fnt_posx=initpos.u.xpos;			// get back to where we started
					fnt_state.fnt_posy=initpos.u.ypos+fnt_spacing.u.ypos;	// move down 1 line
					initpos.u.xpos=fnt_state.fnt_posx;		// store position
					initpos.u.ypos=fnt_state.fnt_posy;
					justify(str, str_flags & STR_JUSTIFY);
					break;
				case ADD_DYDX:
					fnt_state.fnt_posx+=((sint16)(*str));		// add delta x
					str++;					// next char
					fnt_state.fnt_posy+=((sint16)(*str));			// add delta y
					str++;					// next char
					break;
			}
		}
		else
		{
			if (cur_char==' ')
			{
				/* spacing info setup */
				b2=fnt_state.fnt_posx;
				fnt_state.fnt_posx+=(fnt_spacing.u.xpos+fnt_state.fnt_spacing);

				if (string_underline==0)
					goto SKIP_DRAW;

				b0=b2;
				b2=fnt_state.fnt_posx;		// swap locations
				fnt_state.fnt_posx=b0;

				b0=1;
				cur_char='a';

				goto SKIP_DRAW;
			}

			/* strnchar, legal character draw time */
			fptr=(font_lists[fnt_state.fnt_num].f_ptr)+((uint16)cur_char-0x21);		// get ptr to correct character

			if ((obj=get_object())!=NULL)
			{
				obj->oflags2=0;
				obj->stringid = stringid;

				if (str_flags & STR_SCROLL)
					obj->oflags2|=M_NOSCROLL;		// set no scroll bit

				obj->oxvel.pos=0;			// clear out position & vel info
				obj->oyvel.pos=0;
				obj->oxpos.pos=0;
				obj->oypos.pos=0;

				obj->oid=oid;				// stuff findable ID
                obj->opal = fnt_state.fnt_pal;
				obj->ozval=1;

				obj->oxpos.u.intpos=fnt_state.fnt_posx;		// eliminated anim point stuff
				obj->oypos.u.intpos=fnt_state.fnt_posy;

				/* setup header stuff */
				obj->image = img_font;
				obj->header.t_xoffset=(fptr->u0);
				obj->header.t_yoffset=fptr->v0;
				obj->header.t_width=fptr->w;
				obj->header.t_height=fptr->h;

				if (b0==0)
					insert_object(obj,&objlst2);

				/* check for underlining */

				/* check for shadowing */
				if (string_shadow!=0)
				{
					tobj=obj;
					if ((obj=get_object())!=NULL)
					{
						copy_obj(tobj,obj);

						obj->oxpos.u.intpos+=1;
						obj->oypos.u.intpos+=1;

						obj->ozval=0;				// normal letters in front of shadows

                        obj->opal = pal_bpal_black;	// shadow is done in black TODO make a proper 3DO plut

						insert_object(obj,&objlst2);
					}
				}
			}

			/* strngdun */
			if (b0==0)
			{
				/* if characters is one need special spacing routine */
				if (cur_char=='1')
					fptr++;

				fnt_state.fnt_posx+=(fnt_state.fnt_spacing+fptr->w);	// pass character size and font spacing
			}
			else
			{
				fnt_state.fnt_posx=b2;
			}

			/* strng_bypass_1 */
			if (fnt_state.fnt_sleep > 0)
				process_sleep(fnt_state.fnt_sleep);
		}

SKIP_DRAW:
;	
	}

	/* stringrx */
	return(stringid);
}
/******************************************************************************
 Function: void spacing(void)

 By: David Schwartz

 Date: Jan 1995

 Parameters: None

 Returns: fnt_spacing - sets variables with correct spacing

 Description:	set the spacing for the current font
******************************************************************************/
void spacing(void)
{
	const FNTTPAGE *fptr;

	if (fnt_state.fnt_num==FONT_15)
	{
		fnt_spacing.u.xpos=SCX(0x0a);
		fnt_spacing.u.ypos=SCY(0x13);
	}
	else
	{
		fptr=font_lists[fnt_state.fnt_num].f_ptr;			// get pointer to font info

		fptr+='H'-0x21;				// USE 'H' for space and newline stuff

		/* x sizing = (x size of 'H')/2 */
		fnt_spacing.u.xpos=(fptr->w)>>1;

		/* x sizing = 3*(y size of 'H')/2 */
		fnt_spacing.u.ypos=(fptr->h)+((fptr->h)>>1);
	}

	return;
}

/******************************************************************************
 Function: void justify(const char *str, uint16 jindex)

 By: David Schwartz

 Date: Jan 1995

 Parameters: jindex - which justify setting to use
			0 - left
			1 - center
			2 - right

			fnt_buffer - string to justify
			fnt_state.fnt_posx - x pos of string
			fnt_state.fnt_posy - y pos of string

 Returns: fnt_state.fnt_posx - justified x pos
		  fnt_state.fnt_posy - justified y pos

 Description:	justify the string position
******************************************************************************/
void justify(const char *str, uint16 jindex)
{
	switch (jindex)
	{
		case 1:	// center justify
			fnt_state.fnt_posx=fnt_state.fnt_posx-strnglen(str)/2;
			break;
		case 2: // right justify
			fnt_state.fnt_posx=fnt_state.fnt_posx-strnglen(str);
			break;
	}

	return;
}

/******************************************************************************
 Function: sint16 strnglen(const char *fptr)

 By: David Schwartz

 Date: Jan 1995

 Parameters: fnt_buffer - string to display


 Returns: pixel length of string

 Description:	return length of string (pixels)
******************************************************************************/
sint16 strnglen(const char *fptr)
{
	short fontsize=0;
	short xsize;
	const FNTTPAGE *fntptr;

	/* x sizing = (x size of 'H')/2 */
	fntptr=font_lists[fnt_state.fnt_num].f_ptr;			// get pointer to font info
	xsize=((fntptr+'H'-0x21)->w)>>1;

	//fptr=((char *)current_proc->pa8); // TODO pa8 wasn't set in stringer() so I pass fptr in args

	while (*fptr!=0 && *fptr!=ASCII_CR)
	{
		if (*fptr<' ')
		{
			fptr+=control_tab[(uint16)*fptr];		// skip past control command args
		}
		else
		{
			/* process character */
			if (*fptr==' ')
				fontsize+=fnt_spacing.u.xpos;
			else
			{
				if (*fptr=='1')
					fontsize+=(fntptr+'2'-0x21)->w;
				else fontsize+=(fntptr+(uint16)(*fptr)-0x21)->w;
			}

			fontsize+=fnt_state.fnt_spacing;		// add in space between chars
		}
		fptr++;					// next char
	}
	return(fontsize);
}

/******************************************************************************
 Function: void copy_obj(OBJECT *src,OBJECT *dest)

 By: David Schwartz

 Date: Jan 1995

 Parameters: src - object to copy
			 dest - object to store info


 Returns: None

 Description:	copy's the src obj into the dest obj, without copying the links
******************************************************************************/
void copy_obj(OBJECT *src,OBJECT *dest)
{
	memcpy(&(dest->ograv),&(src->ograv),sizeof(OBJECT)-sizeof(OBJECT *)-sizeof(PROCESS *));
	dest->oplink=0;
}
