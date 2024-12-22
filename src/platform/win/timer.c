#include <windows.h>
#include "system.h"

// timer
LARGE_INTEGER timer_freq;
LARGE_INTEGER timer_start;

void timer_init(void)
{
    timeBeginPeriod(1);
    QueryPerformanceFrequency(&timer_freq);
    QueryPerformanceCounter(&timer_start);
}

sint32 timer_get_time(void)
{
	LARGE_INTEGER count;
	QueryPerformanceCounter(&count);
	return (sint32)((count.QuadPart - timer_start.QuadPart) * 1000L / timer_freq.QuadPart);
}

sint32 timer_get_frame(void)
{
	LARGE_INTEGER count;
	QueryPerformanceCounter(&count);
	return (sint32)((count.QuadPart - timer_start.QuadPart) * 60L / timer_freq.QuadPart);
}