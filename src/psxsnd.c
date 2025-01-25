#include "psxcd.h"
#include "psxsnd.h"
#include "mk3snd.h"
#include "mkfile.h"
#include "wessapi.h"
#include "wessarc.h"
#include "bigstack.h"

#define CHUNKSIZE 2048

#ifndef NO_SOUND
static char wmd_buf[WMD_SIZE];
static uint8 lcd_data[512 * 1024]; // TODO cut the music track from select.lcd
uint8 *lcd_buf = lcd_data;
#else
uint8 *lcd_buf = NULL;
#endif
uint8 *lcd_buf_ptr;

#define WMD_NAME "SNDDATA\\MK3SND.WMD"

//extern EMSOUNDOBJ sndobj[];

//#define GENERALGRP  0x00000001
//#define FIGHTER1GRP 0x00000002
//#define FIGHTER2GRP 0x00000004
//#define LOGO        0x00000008

static const char* lcdfightlist_arr[] = {
    "KANO\\KANO.LCD"          ,
    "SONYA\\SONYA.LCD"        ,
    "JAX\\JAX.LCD"            ,
    "INDIAN\\INDIAN.LCD"      ,
    "SUBZERO\\SUBZERO.LCD"    ,
    "SWAT\\SWAT.LCD"          ,
    "LIA\\LIA.LCD"            ,
    "ROBO1\\ROBO1.LCD"        ,
    "ROBO2\\ROBO2.LCD"        ,
    "LAO\\KUNGLAO.LCD"        ,
    "TUSK\\TUSK.LCD"          ,
    "SHEEVA\\SHEEVA.LCD"      ,
    "SHANG\\SHANG.LCD"        ,
    "LKANG\\LIUKANG.LCD"      ,
    "ROBO3\\SMOKE.LCD"        ,
    "MOTARO\\MOTARO.LCD"      ,
    "SHAOKAHN\\SKFIGHT.LCD"   ,
    "KANO\\NOOB.LCD"          ,
    NULL
};

static const char* lcdbaballist_arr[] = {
    "KANO\\BKANO.LCD",
    "SONYA\\BSONYA.LCD",
    "JAX\\BJAX.LCD",
    "INDIAN\\BINDIAN.LCD",
    "SUBZERO\\BSUBZERO.LCD",
    "SWAT\\BSWAT.LCD",
    "LIA\\BLIA.LCD",
    "ROBO1\\BROBO1.LCD",
    "ROBO2\\BROBO2.LCD",
    "LAO\\BKUNGLAO.LCD",
    "TUSK\\BTUSK.LCD",
    "SHEEVA\\BSHEEVA.LCD",
    "SHANG\\BSHANG.LCD",
    "LKANG\\BLIUKANG.LCD",
    "ROBO3\\BSMOKE.LCD",
    NULL,
    NULL,
    NULL,
    NULL
};

static const char* lcdanimalist_arr[] = {
    "KANO\\AKANO.LCD",
    "SONYA\\ASONYA.LCD",
    "JAX\\AJAX.LCD",
    "INDIAN\\AINDIAN.LCD",
    "SUBZERO\\ASUBZERO.LCD",
    "SWAT\\ASWAT.LCD",
    "LIA\\ALIA.LCD",
    "ROBO1\\AROBO1.LCD",
    "ROBO2\\AROBO2.LCD",
    "LAO\\AKUNGLAO.LCD",
    "TUSK\\ATUSK.LCD",
    "SHEEVA\\ASHEEVA.LCD",
    "SHANG\\ASHANG.LCD",
    "LKANG\\ALIUKANG.LCD",
    "ROBO3\\ASMOKE.LCD",
    NULL,
    NULL,
    NULL,
    NULL
};

static const char* lcdfatallist_arr[] = {
    "KANO\\FKANO.LCD",
    "SONYA\\FSONYA.LCD",
    "JAX\\FJAX.LCD",
    "INDIAN\\FINDIAN.LCD",
    "SUBZERO\\FSUBZERO.LCD",
    "SWAT\\FSWAT.LCD",
    "LIA\\FLIA.LCD",
    "ROBO1\\FROBO1.LCD",
    "ROBO2\\FROBO2.LCD",
    "LAO\\FKUNGLAO.LCD",
    "TUSK\\FTUSK.LCD",
    "SHEEVA\\FSHEEVA.LCD",
    "SHANG\\FSHANG.LCD",
    "LKANG\\FLIUKANG.LCD",
    "ROBO3\\FSMOKE.LCD",
    NULL,
    NULL,
    NULL,
    NULL
};

static const char* lcddatalist_arr[] = {
    "SNDDATA\\SELECT.LCD",
    "SNDDATA\\HIDGAME.LCD",
    "SNDDATA\\RAND.LCD",
    "SNDDATA\\SMOKECOD.LCD",
    "SNDDATA\\LADDER.LCD",
    "SNDDATA\\GAMEOVER.LCD",
    "SNDDATA\\BUYIN.LCD",
    "SNDDATA\\VS.LCD",
    "SNDDATA\\SKSPCIAL.LCD",
    "SNDDATA\\SKPIT.LCD",
    "SNDDATA\\SKBELL.LCD",
    "SNDDATA\\SKTRAIN.LCD",
    "SNDDATA\\SKSTREET.LCD",
    "SNDDATA\\SKBRIDGE.LCD",
    "SNDDATA\\SKBANK.LCD",
    "SNDDATA\\SKROOF.LCD",
    "SNDDATA\\SKSOUL.LCD",
    "SNDDATA\\SKCHURCH.LCD",
    "SNDDATA\\SKGRAVE.LCD",
    "SNDDATA\\SKHID.LCD",
    "SNDDATA\\WIN95GLB.LCD",
    "SNDDATA\\LOGO.LCD",
    NULL
};

extern pmasterstat *pm_stat;
extern patchinfo_header *lcd_ppat_data_patchinfo;
extern patch_group_data *lcd_ppat_info;

void LoadWMD(const char *name)
{
#ifndef NO_SOUND
    wess_load_module((char*)name, wmd_buf, sizeof(wmd_buf), NULL);
    wess_dig_lcd_loader_init(pm_stat);
#endif
}

void LoadLCD(const char *name)
{
#ifndef NO_SOUND
    sint32 i, count;
    sint16 *ids;
    patchinfo_header *patchinfo;

    CallOnBigStack((void*)app_fread, name, 0, lcd_buf_ptr);

    count = ((sint16*)lcd_buf_ptr)[0];
    ids = &((sint16*)lcd_buf_ptr)[1];

    lcd_buf_ptr += CHUNKSIZE; // TODO move LCD header to the end

    for (i = 0; i < count; i++)
    {
        patchinfo = lcd_ppat_data_patchinfo + ids[i];
        patchinfo->sample_pos = lcd_buf_ptr - lcd_buf;
        lcd_buf_ptr += patchinfo->sample_size;
    }
#endif
}

void PsxSoundLoadClear(void)
{
    lcd_buf_ptr = lcd_buf;
}

void PsxSoundLoadData(int lcdnum)
{
	LoadLCD(lcddatalist_arr[lcdnum]);
}
							 		
void PsxSoundLoadFighter1(int lcdnum)
{
	LoadLCD(lcdfightlist_arr[lcdnum]);
}

void PsxSoundLoadFighter2(int lcdnum)
{
	LoadLCD(lcdfightlist_arr[lcdnum]);
}

void PsxSoundLoadFighter1Babality(int lcdnum)
{
	LoadLCD(lcdbaballist_arr[lcdnum]);
}

void PsxSoundLoadFighter2Babality(int lcdnum)
{
	LoadLCD(lcdbaballist_arr[lcdnum]);
}

void PsxSoundLoadFighter1Animality(int lcdnum)
{
	LoadLCD(lcdanimalist_arr[lcdnum]);
}

void PsxSoundLoadFighter2Animality(int lcdnum)
{
	LoadLCD(lcdanimalist_arr[lcdnum]);
}

void PsxSoundLoadFighter1Fatality(int lcdnum)
{
	LoadLCD(lcdfatallist_arr[lcdnum]);
}

void PsxSoundLoadFighter2Fatality(int lcdnum)
{
	LoadLCD(lcdfatallist_arr[lcdnum]);
}

uint32 PsxSoundInit(char *ptrtowmd)
{
    LoadWMD(WMD_NAME);
    return 0;
}

void PsxSoundExit(void)
{
    // nothing to do
}

// PSX SPU
void track_set_vol(sint32 vol)
{
    // TODO track volume
}

void track_fade(sint32 msec, sint32 destvol)
{
    // TODO track fade
}

sint32 track_fade_status(void)
{
    // TODO track status
    return 0;
}
