
#include <stddef.h>
#include "emulator.h"
#include <malloc.h>

int AllocOverlay(void **ppMem, int size)
{
	 if((*ppMem = malloc(size)) == NULL)
	 	return(-1);
     return(0);
}
void FreeOverlay(void **ppMem)
{
	if(ppMem != NULL && (ppMem = (void **)(*ppMem)) != NULL)
 	{	
 		free(ppMem);
		*ppMem = NULL;
	}
}
