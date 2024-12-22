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