/******************************************************************************
 File: mksony.h

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III SONY SPECIFIC STUFF
******************************************************************************/

#ifndef __mk_sony_h__
#define __mk_sony_h__

typedef unsigned char BYTE;
typedef unsigned short WORD;
typedef unsigned int LONG;
typedef unsigned long ADDRESS;

#include <stdlib.h>
#include <string.h>
#include <assert.h>
#include "stdstuff.h"
#include "system.h"

typedef signed char sint8;
typedef signed short sint16;
typedef signed int sint32;

typedef unsigned char uint8;
typedef unsigned short uint16;
typedef unsigned int uint32;

typedef uint8 u_byte;
typedef uint16 u_short;
//typedef uint32 u_long;
typedef uint32 u_int;

typedef uint8 uchar;
typedef uint16 ushort;

#ifdef _DEBUG
    #define DBG_BREAK __debugbreak()

    #define Log(...) { printf(__VA_ARGS__); printf("\n"); }
    #define ASSERT(expr) if (!(expr)) { Log("ASSERT:\n  %s:%d\n  %s => %s", __FILE__, __LINE__, __FUNCTION__, #expr); DBG_BREAK; }
#else
    #define Log(...)
    #define ASSERT(x)
#endif

#define PSX_RGB(r, g, b) (((b >> 3) << 10) | ((g >> 3) << 5) | (r >> 3))

/*
 * Rectangle:
 */
typedef struct {
	short x, y;		/* offset point on VRAM */
	short w, h;		/* width and height */
} RECT_PSX;

/*
 * Environment 
 */
typedef struct {
	uint32	tag;
	uint32	code[15];
} DR_ENV;				/* Packed Drawing Environment */
	       
typedef struct {
	RECT_PSX	clip;		/* clip area */
	short	ofs[2];		/* drawing offset */
	RECT_PSX	tw;		/* texture window */
	uint16 tpage;		/* texture page */	
	uint8	dtd;		/* dither flag (0:off, 1:on) */
	uint8	dfe;		/* flag to draw on display area (0:off 1:on) */
	uint8	isbg;		/* enable to auto-clear */
	uint8	r0, g0, b0;	/* initital background color */
	DR_ENV	dr_env;		/* reserved */
} DRAWENV;
	       
typedef struct {
	RECT_PSX	disp;		/* display area */
	RECT_PSX	screen;		/* display start point */
	uint8	isinter;	/* interlace 0: off 1: on */
	uint8	isrgb24;	/* RGB24 bit mode */
	uint8	pad0, pad1;	/* reserved */
} DISPENV;

/*
 * Polygon Primitive Definitions
 */
typedef struct _P_TAG {
	struct _P_TAG *addr;
	uint32 len;
	uint8 r0, g0, b0, code;
} P_TAG;

typedef struct {
	struct P_TAG *addr;
	uint32 len;
	uint8	r0, g0, b0, code;
	short	x0, 	y0;
	short	x1,	y1;
	short	x2,	y2;
	short	x3,	y3;
} POLY_F4;				/* Flat Quadrangle */

typedef struct {
	struct P_TAG *addr;
	uint32 len;
	uint8	r0, g0, b0, code;
	short	x0, 	y0;
	uint8	u0, v0;	uint16	clut;
	short	x1,	y1;
	uint8	u1, v1;	uint16	tpage;
	short	x2,	y2;
	uint8	u2, v2;	uint16	pad1;
	short	x3,	y3;
	uint8	u3, v3;	uint16	pad2;
} POLY_FT4;				/* Flat Textured Quadrangle */

/*
 * Sprite Primitive Definitions
 */
typedef struct {
	struct P_TAG *addr;
	uint32 len;
	uint8	r0, g0, b0, code;
	short	x0, 	y0;
	uint8	u0, v0;	uint16	clut;
	short	w,	h;
} SPRT;					/* free size Sprite */

/*
 *  Special Primitive Definitions
 */
typedef struct {
	uint32	tag;
	uint32	code[2];
} DR_MODE;				/* Drawing Mode */

typedef struct {
	uint32	tag;
	uint32	code[2];
} DR_TWIN;				/* Texture Window */
	       
typedef struct {
	uint32	tag;
	uint32	code[2];
} DR_AREA;				/* Drawing Area */
	       
typedef struct {
	uint32	tag;
	uint32	code[2];
} DR_OFFSET;				/* Drawing Offset */
	       
typedef struct {			/* MoveImage */
	uint32	tag;
	uint32	code[5];
} DR_MOVE;

typedef struct {			/* LoadImage */
	uint32	tag;
	uint32	code[3];
	uint32	p[13];
} DR_LOAD;

typedef	struct {
	uint32	tag;
	uint32	code[1];
} DR_TPAGE;				/* Drawing TPage */

typedef struct {
        uint32  tag;
        uint32  code[2];
} DR_STP;                               /* Drawing STP */

/*
 * Block Fill Primitive Definitions
 */
typedef struct {
	struct P_TAG *addr;
	uint32 len;
	uint8 r0, g0, b0, code;
	uint16 x0, y0;
	uint16 w, h;
} BLK_FILL;				/* Clear Frame Buffer */
typedef BLK_FILL CLEAR;			/* for old version */

/* fixed point 16.16 union */
typedef union u_pos {
	long	pos;			/* 16.16 position */
	struct {
		short	fracpos;	/* fractional position */
		short	intpos;		/* integer part */
	} u;
} POS;

/* joy pad info */
typedef union joypad {
	LONG padvalue;			/* pad p2:p1 */
	struct {
		WORD p1pad;
		WORD p2pad;
	} u;
} JOYPAD;

/* y:x pos (integer info) */
typedef union u_xytype {
	long yx;					/* y:x position */
	struct {
		short	xpos;			/* x position */
		short	ypos;			/* y position */
	} u;
} XYTYPE;

/* rgb color info */
typedef struct o_color {
	BYTE red;
	BYTE green;
	BYTE blue;
	WORD rgb;
} COLOR;

/*
 *	DEFINITIONS
 */

#define SONY_PAD_ID 1					/* type of joystick hooked up */

#define MAP_TBL_ENTRIES 16				/* 16 bits for each pad */

#define SCORE_RAM_CNT	22				/* # of sprites needed for the control panel */

#if DEBUG
#define SONY_GRAPH_DEBUG 0 //2				/* set graphics debug mode */
#define SONY_HBLANK 0 //1					/* allow hblank interrupts */
#else
#define SONY_GRAPH_DEBUG 0
#define SONY_HBLANK 0
#endif /* DEBUG */

#define OTSIZE	250								/* size of ording table */

#define OBJPRIM_SIZE 220						/* # of drawing primitives per buffer */

#define BOXPRIM_SIZE 10							/* number of box prim to draw */

#define TEXTURE_MODE 1							/* 0=4 bit, 1=8bit, 2=15 bit */

#define TRANS_RATE 0							/* semi transperency rate */

#define SHADE_TEX 0								/* shading */

/* VRAM Memory Allocation */
#define BUFFER_WIDTH 320						/* width of display buffer */
#define BUFFER_HEIGHT 240						/* height of display buffer */

#define BUF0_X_COORD 0							/* draw buffer 0 x coordinate */
#define BUF0_Y_COORD 0							/* draw buffer 0 y coordinate */

#define BUF1_X_COORD BUFFER_WIDTH				/* draw buffer 1 x coordinate */
#define BUF1_Y_COORD 0							/* draw buffer 1 y coordinate */

#define BACK_TEXTURE_BASE_X 384					/* base x coord of backgrounds */
#define BACK_TEXTURE_BASE_Y 256					/* base y coord of backgrounds */

#define CP_TEXT_X	640							/* control panel texture page start x */
#define CP_TEXT_Y	0							/* control panel texture page start y */

#define OPT_TEXT_X	896							/* option texture page x coord */
#define OPT_TEXT_Y	256							/* option texture page y coord */

#define CLUT_BASE_PAL_X	0						/* base vram CLUT X addr */
#define CLUT_BASE_PAL_Y 240						/* base vram CLUT Y addr */

#define FLOOR_Y 84							/* # of pixels per floor in height */

/* floor goes below control panel stuff, cp art cannot exceed 68 lines */
/* floors cannont go below line 239 */
#define FLR_L_BASE_X	CP_TEXT_X		//640+128
#define FLR_L_BASE_Y	68			//(255-FLOOR_Y)

#define FLR_R_BASE_X	CP_TEXT_X				//(640+128+128)
#define FLR_R_BASE_Y	FLR_L_BASE_Y+FLOOR_Y	//(255-FLOOR_Y)

#define PLYR_1_BASE_X	640+128+1
#define PLYR_1_BASE_Y	0

#define PLYR_2_BASE_X	(640+128+128)+1
#define PLYR_2_BASE_Y	0

#define FONT_15_BASE_X	(640+128)		/* 15 point font vram start x local */
#define FONT_15_BASE_Y	(170)					/* 15 point font vram start y local */

#define LOADING_BASE_X	(640+128+128)		/* loading vram start x local */
#define LOADING_BASE_Y	(170)						/* loading vram start y local */

/* screen sizing information */
#define SCRTOP 0
#define SCRBOT (BUFFER_HEIGHT-1)
#define SCRLFT 0
#define SCRRGT (BUFFER_WIDTH-1)

#define SCRNSTX SCRLFT
#define SCRNSTY SCRTOP
#define SCRNENDX SCRRGT
#define SCRNENDY SCRBOT

/* draw buffer primitive */
typedef struct {
	DRAWENV	draw;					/* draw environment */
	DISPENV disp;					/* display environment */
	P_TAG ot[OTSIZE];				/* ordering table */
	P_TAG *ot_ptr;					/* ordering table ptr */
	POLY_FT4 obj_prim[OBJPRIM_SIZE];	/* drawing primitives */
	POLY_FT4 *curr_prim;
	BLK_FILL clear;
	LONG primcnt;

	DR_MODE	dm_score;						/* needed to change tpage during draw */
	SPRT cp[SCORE_RAM_CNT];

	DR_MODE dm_floor;						/* change tpage for floor */
	SPRT floor[2];							/* floor left/right buffers */

	POLY_F4	box_prim[BOXPRIM_SIZE];	/* used to draw box primitives */
	POLY_F4 *box_ptr;

#if DEBUG_GRID
	LINE_F2 lines[22];
#endif
} DB;


// context switch register storage 

typedef struct c_reg {
	ADDRESS c_wakeup;
	ADDRESS c_stackptr;
	ADDRESS c_frameptr;
	ADDRESS _ebx;
	ADDRESS _ecx;
	ADDRESS _esi;
	ADDRESS _edi;
	ADDRESS unused[5];				// pad left over from psx version 
} CONTEXT_PSX;


/* Player Heap Area */
#define PLAYER_HEAP_SIZE	(494500*2)

/*
 *	RAM
 */
__EXTERN__ DB db[2];						/* double buffer environment */
__EXTERN__ DB *cdb;							/* current draw buffer */
__EXTERN__ WORD	bkgd_base_tpage;			/* base texture page for backgrounds */
__EXTERN__ WORD control_floor_tpage;		/* tpage info for control panel texture page & floors */
__EXTERN__ WORD load_tpage;				/* loading message tpage */

__EXTERN__ long vbEvent;					/* event # for vblank routine */

__EXTERN__ WORD pad1_map_tbl[MAP_TBL_ENTRIES];			// remap table for joystick 1
__EXTERN__ WORD pad2_map_tbl[MAP_TBL_ENTRIES];			// remap table for joystick 2
__EXTERN__ WORD game_map_tbl[MAP_TBL_ENTRIES];			// table for non fight modes

/* image decomp buffer area */
//WIN95: FIX_REMOVED_EXECESS_HEAPS 
//#define DECOMP_BUFFER_SIZE	(1024*50)			/* # of bytes in image decomp buffer */
#define DECOMP_BUFFER_SIZE	(1024*80)			/* # of bytes in image decomp buffer */
__EXTERN__ LONG image_dcomp_buffer[DECOMP_BUFFER_SIZE/4];  // holds both image decomp buffers
__EXTERN__ LONG *idcomp_ptr;							   // decomp buffer ptr to next free area
__EXTERN__ LONG *idcomp_base;

extern BYTE player_heap[PLAYER_HEAP_SIZE]; // __attribute__ ((aligned(4)));
#define p1_heap (&player_heap[0])
#define p2_heap (&player_heap[PLAYER_HEAP_SIZE/2])

/*
 *	PROTOTYPES
 */
void init_sony_system(void);
void mk_vblank_int(void);
void ermac(WORD);
BYTE *uncompress_image(BYTE *src);
WORD joy_remap(WORD,WORD *);
void load_perm_art(void);

/*
 *	MACROS
 */
/* yes & no answers */
#define q_yes return(SYSTEM_CARRY_SET)
#define q_no return(SYSTEM_CARRY_CLR)

// use SCORE_P as base palette to calc the actual hw offset
// TODO x64 fix hardcoded PSX palette address
#define FIX_ADDR_PSX(addr) if ((sint32)addr < 0) { addr = (void*)((intptr_t)SCORE_P + (intptr_t)addr - 0x80010000LL); }

#define SET_BLUE(rgb)  ((rgb) & (0x1f<<10))
#define SET_GREEN(rgb)  ((rgb) & (0x1f<<5))
#define SET_RED(rgb)  ((rgb) & 0x1f)

#define GET_BLUE(rgb)  (((rgb) & 0x7c00)>>10)
#define GET_GREEN(rgb)  (((rgb) & 0x3e0)>>5)
#define GET_RED(rgb)  ((rgb) & 0x1f)

#define SET_RGB(r,g,b) (32*32*(b)+32*(g)+(r))

#define DISPLAY_OFF	displayon=0,SetDispMask(0)
#define DISPLAY_ON displayon=1,SetDispMask(1)

#define GET_BYTE(b) *((BYTE*)b)
#define GET_WORD(w) *((WORD*)w)
#define GET_LONG(l) *((LONG*)l)

#define COMPUTE_ADDR(_base,_offset) ((BYTE *)(_base)+(LONG)(_offset))

#define LOADTPAGE(_pix, _tp, _abr, _x, _y, _w, _h) \
	LoadTPage(_pix, _tp, _abr, _x, _y, _w, _h);

#define LOADIMAGE(_rect,_p) \
	LoadImage(_rect,_p)

extern DISPENV *GetDispEnv(DISPENV *env);
extern DISPENV *PutDispEnv(DISPENV *env);
extern DISPENV *SetDefDispEnv(DISPENV *env, int x, int y, int w, int h);
extern DRAWENV *GetDrawEnv(DRAWENV *env);
extern DRAWENV *PutDrawEnv(DRAWENV *env);
extern DRAWENV *SetDefDrawEnv(DRAWENV *env, int x, int y, int w, int h);
extern void SetBlockFill(BLK_FILL *p);
extern int CheckPrim(char *s, uint32 *p);
extern int ClearImage(RECT_PSX *rect, uint8 r, uint8 g, uint8 b);
extern int ClearImage2(RECT_PSX *rect, uint8 r, uint8 g, uint8 b);
extern int DrawSync(int mode);
extern int FntOpen(int x, int y, int w, int h, int isbg, int n);
extern int GetGraphDebug(void) ;
extern int GetTimSize(uint8 *sjis);
extern int IsEndPrim(void *p) ;
extern int KanjiFntOpen(int x, int y, int w, int h, int dx, int dy, int cx, int cy, int isbg, int n);
extern void KanjiFntClose(void);
extern int Krom2Tim(uint8 *sjis, uint32 *taddr, int dx, int dy, int cdx, int cdy, uint32 fg, uint32 bg);
extern int LoadImage(RECT_PSX *rect, uint32 *p);
extern int MargePrim(void *p0, void *p1);
extern int MoveImage(RECT_PSX *rect, int x, int y);
extern int OpenTIM(uint32 *addr);
extern int OpenTMD(uint32 *tmd, int obj_no);
extern int ResetGraph(int mode);
extern int SetGraphDebug(int level);
extern int StoreImage(RECT_PSX *rect, uint32 *p);
extern P_TAG *ClearOTag(P_TAG *ot, int n);
extern P_TAG *ClearOTagR(P_TAG *ot, int n);
extern uint32 *FntFlush(int id);
extern uint32 *KanjiFntFlush(int id);
extern void* DrawSyncCallback(void (*func)(void));
extern uint16 GetClut(int x, int y) ;
extern uint16 GetTPage(int tp, int abr, int x, int y) ;
extern uint16 LoadClut(uint32 *clut, int x, int y);
extern uint16 LoadClut2(uint32 *clut, int x, int y);
extern uint16 LoadTPage(uint32 *pix, int tp, int abr, int x, int y, int w, int h);
extern void AddPrim(P_TAG *ot, P_TAG *p);
extern void DrawOTag(P_TAG *p);
extern void DrawPrim(P_TAG *prim);
extern void SetDispMask(int mask);
extern void SetDrawMode(DR_MODE *p, int dfe, int dtd, int tpage, RECT_PSX *tw);
extern void SetPolyF4(POLY_F4 *p) ;
extern void SetPolyFT4(POLY_FT4 *p) ;
extern void SetSemiTrans(void *p, int abe) ;
extern void SetSprt(SPRT *p) ;
extern void TermPrim(void *p) ;
extern uint32 *BreakDraw(void);
extern void ContinueDraw(uint32 *insaddr, uint32 *contaddr);
extern int IsIdleGPU(int max_count);
extern int GetODE(void);
extern int LoadImage2(RECT_PSX *rect, uint32 *p);
extern int StoreImage2(RECT_PSX *rect, uint32 *p);
extern int MoveImage2(RECT_PSX *rect, int x, int y);
extern int DrawOTag2(uint32 *p);
extern void GetDrawMode(DR_MODE *p);
extern void GetTexWindow(DR_TWIN *p);
extern void GetDrawArea(DR_AREA *p);
extern void GetDrawOffset(DR_OFFSET *p);
extern void GetDrawEnv2(DR_ENV *p);

void unsonyRLE(BYTE *src, BYTE **dst);
void expand_simpleRLE(BYTE *src, BYTE **dst);
void unbetterSimpleRLE(BYTE *src, BYTE **dst);
void back_unbetterSimpleRLE(BYTE *src, BYTE **dst);

typedef struct {
    // TODO
    uint16 psxclut[32];
    sint32 x, y;
} KludgePic;

void Win95_InitDirectSound();
void Win95_DeinitDirectSound();

extern uint32 pad_state;

void PadInit(LONG pad);
LONG PadRead(LONG pad);

void CdFlush(void);
void FlushCache(void);
int CheckForDefautNoKeys(int buttonix);
void EnterCriticalSection_PSX(void);
void ExitCriticalSection_PSX(void);

int VSync(int mode);
void* VSyncCallback(void (*f)(void));

char* MapStartKeyToString(int player);

#define setRGB0(p,_r0,_g0,_b0)\
    (p)->r0 = _r0,\
    (p)->g0 = _g0,\
    (p)->b0 = _b0

#define setRECT(r,_x,_y,_w,_h)\
    (r)->x = _x,\
    (r)->y = _y,\
    (r)->w = _w,\
    (r)->h = _h

#define setXY0(p,_x0,_y0)\
    (p)->x0 = (_x0),\
    (p)->y0 = (_y0)

#define setXY4(p,_x0,_y0,_x1,_y1,_x2,_y2,_x3,_y3)\
    (p)->x0 = (_x0), (p)->y0 = (_y0),\
    (p)->x1 = (_x1), (p)->y1 = (_y1),\
    (p)->x2 = (_x2), (p)->y2 = (_y2),\
    (p)->x3 = (_x3), (p)->y3 = (_y3)

#define setWH(p,_w,_h)\
    (p)->w = _w,\
    (p)->h = _h

#define setXYWH(p,_x0,_y0,_w,_h)\
    (p)->x0 = (_x0),      (p)->y0 = (_y0),\
    (p)->x1 = (_x0)+(_w), (p)->y1 = (_y0),\
    (p)->x2 = (_x0),      (p)->y2 = (_y0)+(_h),\
    (p)->x3 = (_x0)+(_w), (p)->y3 = (_y0)+(_h)

#define setUVWH(p,_u0,_v0,_w,_h)\
    (p)->u0 = (_u0),      (p)->v0 = (_v0),\
    (p)->u1 = (_u0)+(_w), (p)->v1 = (_v0),\
    (p)->u2 = (_u0),      (p)->v2 = (_v0)+(_h),\
    (p)->u3 = (_u0)+(_w), (p)->v3 = (_v0)+(_h)

#endif 	/* __mk_sony_h__ */

