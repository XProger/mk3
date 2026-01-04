/******************************************************************************
 File: system.h

 Date: August 1994

 (C) Williams Entertainment

 Mortal Kombat III Common System Defines
*******************************************************************************/

#ifndef __system_h__
#define __system_h__

#ifndef __3DO__
#include <stddef.h>
#include <stdio.h>
#endif

typedef signed char sint8;
typedef signed short sint16;
typedef signed int sint32;

typedef unsigned char uint8;
typedef unsigned short uint16;
typedef unsigned int uint32;

#define ArrayCount(a) (sizeof(a)/sizeof(a[0]))
#define OPTR(base,offset) ((void*)((uint8*)((void *)base)+(offset))) 

/*
 *      Target System
 */
#define SONY_PSX 1

/*
 *      System State Defines
 */

/* clear these on final build */
#define POLL_TYPE 0                                             /* debuggin polling for sony box */
#define DEBUG 0
#define MK_EJBBUG 0                                                     /* quick debugging stuff, ARCADE STUFF */
#define PAL_VERSION 0                                   /* set for EUROPE */
#define FINAL_BRIEF 1                                   /* SET ON FINAL VERSION/BETA */
/* also change psxcd.h & makefile for full opts & link file  */
/* clear these on final build */
#define CD_DEBUG        0                       /* if set let cd dbug happen */
#define VS_OFF  0                               /* CLEAR IF WANT LOAD MESSAGE ON TOP OF VS SCREEN & LADDER */
#define PROFILE 0                               /* enable the poormans profiler */
#define DEBUG_GRID      0                       /* debug grid for display lineup */
#define CLOCK_ON        1                       /* enable clock */
#define SHADOW_MODE 0                           /* if set then have shadows */
#define COLLISION_BOX 0                         /* if set show collisin boxes over fighters */
#define SCREEN_SHOTS    0                       /* set if want select to pause for screen shots */
#define SEL_BKGD        1                       /* allow player to choose background cheat */
#define MULTI_OFF 1                             /* if set, then mutli part objs are singles and alloc is different */
#define SMOKE_PAGE      1                       /* set if want ultimate kombat code */
#define ONE_FLOOR_BUFFER        1               /* set for only one floor buffer */
#define BACKGROUND_COMPRESS 0                   /* if set then TPG files have been compressed */

/*
 *      Miscellaneous Defines
 */
#define SYSTEM_INIT_MARKER      0x01a2b3c4d                     /* system init mark */

#define SYSTEM_CARRY_SET        0x8000                          /* carry set bit on */
#define SYSTEM_CARRY_CLR        0x4000                          /* carry set bit off */
#define SYSTEM_CARRY_MASK       (SYSTEM_CARRY_SET+SYSTEM_CARRY_CLR)     /* create mask for carry bits */

#define SYSTEM_ZERO_SET 0x0002                          /* zero set bit on */
#define SYSTEM_ZERO_CLR 0x0001                          /* zero set bit off */
#define SYSTEM_ZERO_MASK        (SYSTEM_ZERO_SET+SYSTEM_ZERO_CLR)       /* create mask for zero bits */

// TODO use 256 words stack size
#ifdef _DEBUG
#define STKSIZE (4096)                                                   /* process stack size */
#else
#define STKSIZE (256)                                                   /* process stack size */
#endif

/*
 * Debugging Macros
 */
#ifdef _DEBUG
#define CPRT(s) printf("%s\n", s)
#else
#define CPRT(s)
#endif /* DEBUG */

#if POLL_TYPE
#define POLLING pollhost()
#else
#define POLLING
#endif /* MK_EJBBUG */

/*
 *      Make it easy to declare/initialize global variables
 *      example usage: __EXTERN__ sint32 foo __INIT__(1);
 *      this becomes:
 *              extern sint32 foo;                        for declaring access to variable(done may times)
 *      or:
 *              sint32 foo=1;                                     for defining storage for the variable (done once)
 */
#ifdef DECLARE_GLOBALS                          /* declare variables as globals */
#define __EXTERN__                                      /* define storage for the variable */
#define __INIT__(initVal) = initVal     /* set compile time initial value */
#else                                                           /* declare variables as externs */
#define __EXTERN__ extern                       /* declare an extern reference to the variable */
#define __INIT__(initVal)                       /* ignore initial value */
#endif /* DECLARE GLOBALS */

/*
 *      Declare some useful types
 */

typedef void (*FUNC)(void);                     /* void function(void) */
typedef FUNC JUMPTBL;                           /* jump table definition */

typedef uint16 (*FUNCW)();                      /* void function with a word return */

#define LOCKUP ASSERT(0)

/* scale macros */
//#define NO_SCALE_DIV

#ifdef NO_SCALE_DIV // not enough precission for bg scroll
    #define SCF_X (((sint32)80 << 10) / 100)               /* scale factor percent x */
    #define SCF_Y (((sint32)85 << 10) / 100)               /* scale factor percent y */

    #define SCX(_x) ((SCF_X * (_x)) >> 10)
    #define SCY(_y) ((SCF_Y * (_y)) >> 10)
#else
    #define SCF_X 80                                                        /* scale factor percent x */
    #define SCF_Y 85                                                        /* scale factor percent y */

    #define SCALE_FACTOR_X ((float)SCF_X/100)                       /* scale factor between sony and arcade X */
    #define SCALE_FACTOR_Y ((float)SCF_Y/100)                       /* scale factor between sony and arcade Y */


    #define SCX(_x) ((sint32)(SCALE_FACTOR_X*(sint32)(_x)))
    #define SCY(_y) ((sint32)(SCALE_FACTOR_Y*(sint32)(_y)))
#endif

#define SCX_V(_x,_v) ((sint32)((_v)*(sint32)(_x)))
#define SCY_V(_y,_v) ((sint32)((_v)*(sint32)(_y)))

#include <stdlib.h>
#include <string.h>
#include <assert.h>

#ifdef __3DO__
    typedef int intptr_t;
#endif

typedef intptr_t ADDRESS;

#ifdef _DEBUG
    #define DBG_BREAK __debugbreak()

    #define Log(...) { printf(__VA_ARGS__); printf("\n"); }
    #define ASSERT(expr) if (!(expr)) { Log("ASSERT:\n  %s:%d\n  %s => %s", __FILE__, __LINE__, __FUNCTION__, #expr); DBG_BREAK; }
#else
    #define Log printf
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

typedef struct {
    sint32 x, y;
    sint32 w, h;
    uint32 u, v;
    uint32 du, dv;
    uint32 clut;
    uint32 tpage;
    uint32 trans;
} PRIM;

/* fixed point 16.16 union */
typedef union u_pos {
	sint32	pos;			/* 16.16 position */
	struct {
		sint16	fracpos;	/* fractional position */
		sint16	intpos;		/* integer part */
	} u;
} POS;

/* joy pad info */
typedef union joypad {
	uint32 padvalue;			/* pad p2:p1 */
	struct {
		uint16 p1pad;
		uint16 p2pad;
	} u;
} JOYPAD;

/* y:x pos (integer info) */
typedef union u_xytype {
	sint32 yx;					/* y:x position */
	struct {
		sint16	xpos;			/* x position */
		sint16	ypos;			/* y position */
	} u;
} XYTYPE;

/* rgb color info */
typedef struct o_color {
	uint8 red;
	uint8 green;
	uint8 blue;
	uint16 rgb;
} COLOR;

/*
 *	DEFINITIONS
 */

#define MAP_TBL_ENTRIES 16				/* 16 bits for each pad */

#define SCORE_RAM_CNT	22				/* # of sprites needed for the control panel */

#if DEBUG
#define SONY_GRAPH_DEBUG 0 //2				/* set graphics debug mode */
#define SONY_HBLANK 0 //1					/* allow hblank interrupts */
#else
#define SONY_GRAPH_DEBUG 0
#define SONY_HBLANK 0
#endif /* DEBUG */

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
#ifdef __3DO__
#define PLAYER_HEAP_SIZE	(2) // TODO remove
#else
#define PLAYER_HEAP_SIZE	((494500*2)*2) // TODO restore
#endif

/*
 *	RAM
 */
__EXTERN__ uint16 tpages[3];
__EXTERN__ uint16 bkgd_base_tpage;			/* base texture page for backgrounds */
#define control_floor_tpage tpages[0]		/* tpage info for control panel texture page & floors */
#define font_tpage          tpages[1]		/* tpage font */
#define load_tpage          tpages[2]		/* loading message tpage */

__EXTERN__ sint32 vbEvent;					/* event # for vblank routine */

__EXTERN__ uint16 pad1_map_tbl[MAP_TBL_ENTRIES];			// remap table for joystick 1
__EXTERN__ uint16 pad2_map_tbl[MAP_TBL_ENTRIES];			// remap table for joystick 2
__EXTERN__ uint16 game_map_tbl[MAP_TBL_ENTRIES];			// table for non fight modes

/* image decomp buffer area */
//WIN95: FIX_REMOVED_EXECESS_HEAPS 
//#define DECOMP_BUFFER_SIZE	(1024*50)			/* # of bytes in image decomp buffer */
// TODO use hw RLE compression
#ifdef __3DO__
    #define DECOMP_BUFFER_SIZE	4
#else
    #define DECOMP_BUFFER_SIZE	(1024*80)			/* # of bytes in image decomp buffer */
#endif

__EXTERN__ uint32 image_dcomp_buffer[DECOMP_BUFFER_SIZE/4];  // holds both image decomp buffers // TODO remove decomp
__EXTERN__ uint32 *idcomp_ptr;							   // decomp buffer ptr to next free area
__EXTERN__ uint32 *idcomp_base;

__EXTERN__ uint8 player_heap[PLAYER_HEAP_SIZE]; // __attribute__ ((aligned(4)));
__EXTERN__ uint8 common_heap[3 * 16 * 1024];

__EXTERN__ uint8 *p1_heap;
__EXTERN__ uint8 *p2_heap;

typedef struct {
    sint32 img_off;
    sint32 pal_off;
    sint32 size;
} OVL_HEADER;

__EXTERN__ OVL_HEADER *ovl_last;
__EXTERN__ OVL_HEADER ovl;
__EXTERN__ uint8 *ovl_last_start;
__EXTERN__ uint8 *ovl_start;

int CallOnBigStack(void *func,...);  // up to 4 arguments handled

/*
 *	PROTOTYPES
 */
void init_sony_system(void);
void mk_vblank_int(void);
void ermac(uint16);
uint8 *uncompress_image(uint8 *src);
uint16 joy_remap(uint16,uint16 *);
void load_perm_art(void);

/*
 *	MACROS
 */
/* yes & no answers */
#define q_yes return(SYSTEM_CARRY_SET)
#define q_no return(SYSTEM_CARRY_CLR)

#define SET_BLUE(rgb)  ((rgb) & (0x1f<<10))
#define SET_GREEN(rgb)  ((rgb) & (0x1f<<5))
#define SET_RED(rgb)  ((rgb) & 0x1f)

#define GET_BLUE(rgb)  (((rgb) & 0x7c00)>>10)
#define GET_GREEN(rgb)  (((rgb) & 0x3e0)>>5)
#define GET_RED(rgb)  ((rgb) & 0x1f)

#define GET_BYTE(b) *(*(uint8**)&(b))
#define GET_WORD(w) *(*(uint16**)&(w))
#define GET_LONG(l) *(*(uint32**)&(l))

#define COMPUTE_ADDR(_base,_offset) ((uint8 *)(_base)+(sint32)(_offset))

#define x_min(a,b) ((a)<(b)?(a):(b))
#define x_max(a,b) ((a)>(b)?(a):(b))

extern int LoadImagePSX(RECT_PSX *rect, uint32 *p);
extern uint16 GetClut(int x, int y) ;
extern uint16 GetTPage(int tp, int abr, int x, int y) ;
extern uint16 LoadTPage(uint32 *pix, int tp, int abr, int x, int y, int w, int h);
extern void DrawPrim(PRIM *p);

void unsonyRLE(uint8 *src, uint8 **dst);
void expand_simpleRLE(uint8 *src, uint8 **dst);
void unbetterSimpleRLE(uint8 *src, uint8 **dst);
void back_unbetterSimpleRLE(uint8 *src, uint8 **dst);

typedef struct {
    // TODO
    uint16 psxclut[32];
    sint32 x, y;
} KludgePic;

extern uint32 pad_state;
extern uint32 pad_hit_state;

uint32 input_get_state(void);

int CheckForDefautNoKeys(int buttonix);

char* MapStartKeyToString(int player);

void app_blit(void);
void app_sync(void);
void app_fread(char *name, sint32 sync, void *buf);

void timer_init(void);
sint32 timer_get_time(void);
sint32 timer_get_frame(void);

void input_init(void);
void input_free(void);
void input_reset(void);

void sound_init(void);
void sound_fill(void);

void draw_clear(void);
void draw_box(sint32 minX, sint32 minY, sint32 maxX, sint32 maxY, uint32 color);

#define setRECT(r,_x,_y,_w,_h)\
    (r)->x = _x,\
    (r)->y = _y,\
    (r)->w = _w,\
    (r)->h = _h

#define setXYWH(p,_x,_y,_w,_h)\
    (p).x = (_x),      (p).y = (_y),\
    (p).w = (_w),      (p).h = (_h)

#define setUVWH(p,_u,_v,_du,_dv)\
    (p).u  = (_u),      (p).v  = (_v),\
    (p).du = (_du),     (p).dv = (_dv)

#endif /* __system_h__ */
