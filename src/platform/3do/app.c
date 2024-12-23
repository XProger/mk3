#include "system.h"

// dummy functions for now

uint32 SCREEN[BUFFER_WIDTH * BUFFER_HEIGHT];

int context_jump(CONTEXT_PSX *to)
{
	return 0;
}

uint32 PadRead(uint32 pad)
{
	return 0;
}

void app_init(void)
{
	//
}

void app_fread(char *name, sint32 sync, void *buf)
{
	//
}

void app_blit(void)
{
	//
}

void app_sync(void)
{
	//
}

sint32 timer_get_time(void)
{
	//
}

int context_switch(CONTEXT_PSX *to, CONTEXT_PSX *from)
{
	return 0;
}

int context_kill_switch(CONTEXT_PSX *restore_context)
{
	return 0;
}

int context_init_main(CONTEXT_PSX *main_context)
{
	return 0;
}

int CallOnBigStack(void *func, ...)
{
	return 0;
}

void sample_play(void *data, sint32 pitch, sint32 volume, sint32 pan)
{
	//
}

void sample_stopall(void)
{
	//
}

void draw_clear(void)
{
	//
}

void draw_box(sint32 minX, sint32 minY, sint32 maxX, sint32 maxY, uint32 color)
{
	//
}

void draw_sprite(sint32 x0, sint32 y0, sint32 x1, sint32 y1, sint32 u0, sint32 v0, sint32 u1, sint32 v1, uint32 color, uint32 tpage, uint32 clut)
{
	//
}

int LoadImagePSX(RECT_PSX *rect, uint32 *p)
{
	return 0;
}