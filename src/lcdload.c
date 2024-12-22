// Reconstruido por Erick Vasquez Garcia 16/05/2019 [GEC]
// Update 20/10/2019 [GEC]

#include "psxcd.h"
#include "psxspu.h"
#include "wessapi.h"
#include "lcdload.h"
#include "wessarc.h"
#include "mkfile.h"

int lcd_open;	//L800758F4
patches_header *lcd_ppat_data_patches;//L800758F8
patchmaps_header *lcd_ppat_data_patchmaps;//L800758FC
patchinfo_header *lcd_ppat_data_patchinfo;//L80075900
char *lcd_ppat_data_track;//L80075904
patch_group_data *lcd_ppat_info;//L80075908;
unsigned long lcd_sample_pos;//L8007590C
unsigned int lcd_sectorbuf_pos;//L80075910
unsigned int lcd_totaltogo;//L80075914

extern int lcd_cd_status; //L80075920

extern int  lcd_sync_intr;//L80075924
extern char lcd_sync_result[8];//0x80075928

int wess_dig_lcd_loader_init(void *input_pm_stat)//80048C54
{
    pmasterstat *pm_stat;
    patch_group_data *pat_info = NULL;
	char *ppat_data;
	int k;

	pm_stat = input_pm_stat;

	lcd_open = 0;
	if (!pm_stat)
		return 0;

	for (k = 0; k < pm_stat->pmod_info->mod_hdr.patch_types_infile; k++)
	{
		pat_info = (pm_stat->ppat_info + k);

		if (pat_info->pat_grp_hdr.patch_id == SNDHW_TAG_DRIVER_ID)
			break;
	}

	lcd_ppat_info = pat_info;

	if (lcd_ppat_info != 0)
	{
		ppat_data = lcd_ppat_info->ppat_data;
		lcd_open = 1;

		lcd_ppat_data_patches = (patches_header*)ppat_data;

		//printf("patches %d\n",lcd_ppat_info->pat_grp_hdr.patches);
		ppat_data += (lcd_ppat_info->pat_grp_hdr.patches * sizeof(patches_header));
		lcd_ppat_data_patchmaps = (patchmaps_header*)ppat_data;

		//printf("patchmaps %d\n",lcd_ppat_info->pat_grp_hdr.patchmaps);
		ppat_data += (lcd_ppat_info->pat_grp_hdr.patchmaps * sizeof(patchmaps_header));
		lcd_ppat_data_patchinfo = (patchinfo_header*)ppat_data;

		//printf("patchinfo %d\n",lcd_ppat_info->pat_grp_hdr.patchinfo);
		ppat_data += (lcd_ppat_info->pat_grp_hdr.patchinfo * sizeof(patchinfo_header));
		lcd_ppat_data_track = ppat_data;
		return 1;
	}

	return 0;
}

void wess_dig_set_sample_position(int samplenum, char *samplepos)//80048D3C
{
    patchinfo_header *patchinfo;

	if (lcd_ppat_data_patchinfo)
	{
		patchinfo = lcd_ppat_data_patchinfo + samplenum;
		patchinfo->sample_pos = (unsigned long)samplepos;
	}
}


int wess_dig_lcd_data_read(unsigned char *buffer,void *destptr, SampleBlock *sampblk, int override)//80048DDC
{
#if 0
    patchinfo_header *patchinfo;
	unsigned int samplenum, totaltogo, readbytes, totaltogo_tmp;
	unsigned long spuptr;

	spuptr = 0;
	readbytes = 0;
	totaltogo = CHUNKSIZE;

    while(totaltogo != 0)
    {
        //InitNextSampleBlock
        if (lcd_totaltogo == 0)
        {
            if (lcd_sectorbuf_pos > 0)
            {
                samplenum = (short) *(lcd_sectorbuf + (lcd_sectorbuf_pos << 1));
                patchinfo = lcd_ppat_data_patchinfo + samplenum;

                if (!(patchinfo->sample_pos) || (override != 0))
                {
                    patchinfo->sample_pos = lcd_sample_pos;
                    if (sampblk != 0)
                    {
                        sampblk->sampindx[sampblk->numsamps] = samplenum;
                        sampblk->samppos[sampblk->numsamps] = patchinfo->sample_pos >> 3;
                        sampblk->numsamps += 1;
                        //printf("save to sample [%d] [%d]\n", patchinfo->sample_pos, patchinfo->sample_pos >> 3);
                    }
                }
            }

            if (lcd_sectorbuf_code <= lcd_sectorbuf_pos)
            {
                return readbytes;
            }

            lcd_sectorbuf_pos++;
            samplenum = (short) *(lcd_sectorbuf + (lcd_sectorbuf_pos << 1));
            patchinfo = lcd_ppat_data_patchinfo + samplenum;

            lcd_totaltogo = patchinfo->sample_size;
            lcd_sample_pos = (uint8*)destptr - (uint8*)lcd_buf + spuptr;

            //if (((end_of_sram - (unsigned long)destptr) + spuptr) < patchinfo->sample_size)
            //{
            //    lcd_totaltogo = 0;
            //    return readbytes;
            //}
            if (totaltogo == 0) {
                return readbytes;
            }
        }

        totaltogo_tmp = totaltogo;

        //Read Data
        if (lcd_totaltogo < totaltogo)
        {
            samplenum = (short) *(lcd_sectorbuf + (lcd_sectorbuf_pos << 1));
            patchinfo = lcd_ppat_data_patchinfo + samplenum;

            if (!(patchinfo->sample_pos) || (override != 0))
            {
                memcpy((uint8*)destptr + spuptr, (uint8*)buffer + spuptr, lcd_totaltogo);
                readbytes += lcd_totaltogo;
            }
            totaltogo = totaltogo_tmp - lcd_totaltogo;
            spuptr += lcd_totaltogo;
            lcd_totaltogo = 0;
        }
        else
        {
            samplenum = (short) *(lcd_sectorbuf + (lcd_sectorbuf_pos << 1));
            patchinfo = lcd_ppat_data_patchinfo + samplenum;

            if (!(patchinfo->sample_pos) || (override != 0))
            {
                memcpy((uint8*)destptr + spuptr, (uint8*)buffer + spuptr, totaltogo_tmp);
                readbytes += totaltogo_tmp;
            }

            spuptr += totaltogo_tmp;
            lcd_totaltogo -= totaltogo_tmp;
            totaltogo = 0;
        }
    }

	return (readbytes);
#endif
    return 0;
}
