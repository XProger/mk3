#ifndef _PSXSND_H
#define _PSXSND_H

#include "wessapi.h"
#include "lcdload.h"

#define WMD_SIZE (1024 * 128)
//WIN95: These sound positions are not used in win version 
//#define SRAM_START 4112
//#define SRAM_FIGHTER_1 221312
//#define SRAM_FIGHTER_2 370752

#define SND_FADE_TIME 250

void track_set_vol(sint32 vol);
void track_fade(sint32 msec, sint32 destvol);
sint32 track_fade_status(void);

#define SOUNDLOADDATA_SELECT     0
#define SOUNDLOADDATA_HIDGAME    1
#define SOUNDLOADDATA_RAND       2
#define SOUNDLOADDATA_SMOKECOD   3
#define SOUNDLOADDATA_LADDER     4
#define SOUNDLOADDATA_GAMEOVER   5
#define SOUNDLOADDATA_BUYIN      6
#define SOUNDLOADDATA_VS         7
#define SOUNDLOADDATA_SKSPCIAL   8
#define SOUNDLOADDATA_SKPIT      9
#define SOUNDLOADDATA_SKBELL     10
#define SOUNDLOADDATA_SKTRAIN    11
#define SOUNDLOADDATA_SKSTREET   12
#define SOUNDLOADDATA_SKBRIDGE   13
#define SOUNDLOADDATA_SKBANK     14
#define SOUNDLOADDATA_SKROOF     15
#define SOUNDLOADDATA_SKSOUL     16
#define SOUNDLOADDATA_SKCHURCH   17
#define SOUNDLOADDATA_SKGRAVE    18
#define SOUNDLOADDATA_SKHID      19
#define SOUNDLOADDATA_WIN95GLOB  20
#define SOUNDLOADDATA_LOGO       21

extern int sram_pos;

uint32 PsxSoundInit(char *ptrtowmd);
void PsxSoundExit(void);

void PsxSoundLoadClear(void);
void PsxSoundLoadData(int lcdnum);
void PsxSoundLoadFighter1(int lcdnum);
void PsxSoundLoadFighter2(int lcdnum);
void PsxSoundLoadFighter1Babality(int lcdnum);
void PsxSoundLoadFighter2Babality(int lcdnum);
void PsxSoundLoadFighter1Animality(int lcdnum);
void PsxSoundLoadFighter2Animality(int lcdnum);
void PsxSoundLoadFighter1Fatality(int lcdnum);
void PsxSoundLoadFighter2Fatality(int lcdnum);

//void PsxSoundLoadDataLoadPerm(int lcdnum);

#endif
