    /*------------------------------------------------------------------*/
    /*
                     Sony CD Architecture Specific Routines
                            by Scott Patterson
                                7/6/95
    */
    /*------------------------------------------------------------------*/

#ifndef _PSXCD_H
#define _PSXCD_H

    /*
        The following functions will pause for a short CD volume fade if
        the CD volume is not zero (and _CD_SPU_LINK_ == 1):

        psxcd_async_read()
        psxcd_read()
        psxcd_stop()
        psxcd_pause()

        To asyncronously fade the CD volume beforehand so these functions
        will not have any delays see comments in "psxspu.h"
    */

#include "system.h"

//WIN95: Set all of these to zero 
#define _CD_VERSION_  0
#define _CD_SPU_LINK_ 0
#define _CD_ABS_OPEN_ 0

#define PSXCD_SEEK_SET    0
#define PSXCD_SEEK_CUR    1
#define PSXCD_SEEK_END    2

#define CdlMAXTOC	100
struct CdlPos {
	uint8 minute;
	uint8 second;
	uint8 sector;
	uint8 track;
};
typedef struct CdlPos CdlLOC;

/*
 *	File System
 */
typedef struct {
	CdlLOC	pos;
	sint32	size;
	char	name[/*12*/16];
} CdlFILE;

typedef struct PsxCd_File {
    CdlFILE       file;
    CdlLOC        new_io_loc;
    uint32 io_block_offset;
    uint8 io_result[8];
}PsxCd_File;

#if _CD_ABS_OPEN_ == 1

typedef struct PsxCd_MapTbl {
    int           abs;
    u_sint32        size;
}PsxCd_MapTbl;

extern PsxCd_MapTbl cdmaptbl[];

#endif

// CD-data read stuff
#define CD_ROM_SECTOR_SIZE 2048
#define SECTORS_PER_SECOND 75
#define SECONDS_PER_MINUTE 60

/*
    Asyncronous read function: psxcd_async_on()

    is non-zero during asyncronous reading

    to code an asyncronous read:

    psxcd_async_read(destptr,readbytes,fileptr);

    // do your other shit here
    // (don't mess with the RAM you are reading to!)

    // to check for completion
    if(!psxcd_async_on())
    {
        // psxcd_async_read is complete
    }

    // to wait for completion:
    while(psxcd_async_on()); // wait for completion of psxcd_async_read
*/

extern int           psxcd_async_on(void);

/*
    CD-DA play seek variable: seeking_for_play

    after psxcd_seek_for_play(track) call is made

    this variable is non-zero until seeking is done
*/

extern int           psxcd_seeking_for_play(void);

/*
    CD-DA play stop/pause variable: waiting_for_pause

    after psxcd_stop/psxcd_pause call is made

    this variable is non-zero until pause operation is done
*/

extern int           psxcd_waiting_for_pause(void);

extern int           cdl_insetmode;
extern int           cdl_intr;
extern uint8 cdl_stat;
extern uint8 cdl_com;

extern int           cdl_errcount;
extern int           cdl_errintr;
extern uint8 cdl_errstat;
extern uint8 cdl_errcom;
extern int readcount;
extern int playcount;

// PSX CD-MODE1 DATA commands

extern void          psxcd_init(void);

extern void          psxcd_exit(void);

extern void          psxcd_disable_callbacks(void);

extern void          psxcd_enable_callbacks(void);

extern void          psxcd_set_data_mode(void);

extern PsxCd_File   *psxcd_open(char *filename);

extern void          psxcd_async_read_cancel(void);

extern int           psxcd_async_read(void *destptr,int readbytes,PsxCd_File *fileptr);

extern int           psxcd_read(void *destptr,int readbytes,PsxCd_File *fileptr);

extern int           psxcd_seek(PsxCd_File *fileptr,int seekpos,int seekmode);

extern uint32 psxcd_tell(PsxCd_File *fileptr);

extern void          psxcd_close(PsxCd_File *fileptr);

// PSX CD-AUDIO commands

extern void psxcd_set_stereo(int stereo_true);

extern void psxcd_set_audio_mode(void);

extern void psxcd_seek_for_play(int track);

extern void psxcd_seek_for_play_at(int track,
                                   int sectoroffset);

extern void psxcd_play(int track, int vol);

extern void psxcd_play_at(int track,
                          int vol,
                          int sectoroffset);

extern void psxcd_set_loop_volume(int volforloop);

extern void psxcd_play_at_andloop(int track,
                                  int vol,
                                  int sectoroffset,
                                  int fadeuptime,
                                  int tracktoloop,
                                  int volforloop,
                                  int loopstartsectoroffset,
                                  int loopstartfadeuptime);

extern void psxcd_stop(void);

extern void psxcd_pause(void);

extern void psxcd_restart(int vol);

int psxcd_play_status(void);

int psxcd_elapsed_sectors(void);

// PSX low level CD extras

extern char sectorbuf[CD_ROM_SECTOR_SIZE];

extern void psxcd_init_pos(void);

#endif

